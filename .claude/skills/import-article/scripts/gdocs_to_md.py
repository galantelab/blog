#!/usr/bin/env python3
"""Convert a Google Docs HTML export into a Markdown draft for the blog.

Usage:
    python3 -I gdocs_to_md.py <export.html> <out_dir>

Writes <out_dir>/draft.md and <out_dir>/manifest.json. Uses only the
standard library. The draft is a starting point: the skill still turns
figures into figure.html includes, citations into {% cite %}, boxes into
box_start.html, and writes the front matter.

What it does:
- reads bold, italic, superscript, subscript and highlight from both the
  CSS classes (older exports) and inline styles (newer exports);
- merges runs that share a style, so "**a** **b**" becomes "**a b**";
- unwraps google.com/url redirects in links;
- turns the first heading into the title and shifts the other headings so
  the top level becomes "##";
- keeps lists (with nesting), tables, footnotes and images (as
  ![alt](images/imageN.png) on a line of their own);
- collects document comments and grey text (template instructions) in the
  manifest instead of the draft;
- turns a hyphen or en dash used as a dash (" - ", " – ", " -- ", with a
  space on both sides) into the blog's " — ". A hyphen joined to words
  ("faz-se", "LINE-1"), list markers and number ranges are left alone. In
  the title and headings a dash becomes ": " instead. The count goes in the
  manifest ("dashes"), for the report.
"""
import html
import json
import os
import re
import struct
import sys
import textwrap
import urllib.parse
from html.parser import HTMLParser

VOID = {"br", "img", "hr", "meta", "link", "input", "col", "wbr"}
WIDTH = 80


# --- a small DOM -------------------------------------------------------------

class Node:
    def __init__(self, tag, attrs=None, parent=None):
        self.tag = tag
        self.attrs = dict(attrs or [])
        self.parent = parent
        self.children = []

    def text(self):
        out = []
        for c in self.children:
            out.append(c if isinstance(c, str) else c.text())
        return "".join(out)


class Builder(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.root = Node("root")
        self.cur = self.root
        self.css = ""
        self._in_style = False

    def handle_starttag(self, tag, attrs):
        if tag == "style":
            self._in_style = True
            return
        node = Node(tag, attrs, self.cur)
        self.cur.children.append(node)
        if tag not in VOID:
            self.cur = node

    def handle_endtag(self, tag):
        if tag == "style":
            self._in_style = False
            return
        n = self.cur
        while n is not self.root and n.tag != tag:
            n = n.parent
        if n is not self.root:
            self.cur = n.parent

    def handle_data(self, data):
        if self._in_style:
            self.css += data
        else:
            self.cur.children.append(data)


# --- styles --------------------------------------------------------------------

def parse_decls(text):
    out = {}
    for part in text.split(";"):
        if ":" in part:
            k, v = part.split(":", 1)
            out[k.strip().lower()] = v.strip().lower()
    return out


def class_rules(css):
    rules = {}
    for sel, body in re.findall(r"([^{}]+)\{([^{}]*)\}", css):
        for s in sel.split(","):
            s = s.strip()
            m = re.fullmatch(r"\.([\w-]+)", s)
            if m:
                rules.setdefault(m.group(1), {}).update(parse_decls(body))
            m = re.fullmatch(r"p\.([\w-]+)|\.([\w-]+)", s)
    return rules


def style_of(node, rules):
    st = {}
    for c in node.attrs.get("class", "").split():
        st.update(rules.get(c, {}))
    st.update(parse_decls(node.attrs.get("style", "")))
    return st


def is_bold(st):
    w = st.get("font-weight", "")
    return w == "bold" or (w.isdigit() and int(w) >= 600)


GREY = re.compile(r"#(7{6}|8{6}|9{6}|a{6}|6{6}|5{6}|b{6})\b")


def is_grey(st):
    return bool(GREY.match(st.get("color", "")))


def is_highlight(st):
    bg = st.get("background-color", "")
    return bool(bg) and bg not in ("#ffffff", "#fff", "transparent", "white", "inherit")


# --- images ----------------------------------------------------------------------

def image_size(path):
    try:
        with open(path, "rb") as f:
            head = f.read(26)
            if head[:8] == b"\x89PNG\r\n\x1a\n":
                return struct.unpack(">II", head[16:24])
            if head[:2] == b"\xff\xd8":
                f.seek(2)
                while True:
                    b = f.read(1)
                    while b and b != b"\xff":
                        b = f.read(1)
                    while b == b"\xff":
                        b = f.read(1)
                    if not b:
                        return None
                    marker = b[0]
                    if marker in (0xD8, 0x01) or 0xD0 <= marker <= 0xD7:
                        continue
                    seg_len = struct.unpack(">H", f.read(2))[0]
                    if 0xC0 <= marker <= 0xCF and marker not in (0xC4, 0xC8, 0xCC):
                        f.read(1)
                        h, w = struct.unpack(">HH", f.read(4))
                        return w, h
                    f.seek(seg_len - 2, 1)
            if head[:6] in (b"GIF87a", b"GIF89a"):
                return struct.unpack("<HH", head[6:10])
    except (OSError, struct.error):
        return None
    return None


# --- conversion ------------------------------------------------------------------

class Converter:
    def __init__(self, root, rules, base_dir):
        self.root = root
        self.rules = rules
        self.base_dir = base_dir
        self.images = []
        self.comments = []
        self.footnotes = []
        self.grey = []
        self.highlights = {}
        self.links = []
        self.tables = []
        self.warnings = []

    # inline runs: list of (text, attrs) where attrs is a frozenset of
    # "b", "i", "sup", "sub", "mark", ("link", url), "grey"
    def runs(self, node, attrs=frozenset()):
        out = []
        for c in node.children:
            if isinstance(c, str):
                if c:
                    out.append([c, attrs])
                continue
            tag = c.tag
            if tag == "br":
                out.append(["\n", attrs])
                continue
            if tag == "img":
                out.append([self.image(c), frozenset({"raw"})])
                continue
            st = style_of(c, self.rules)
            a = set(attrs)
            if tag in ("b", "strong") or is_bold(st):
                a.add("b")
            elif "font-weight" in st:
                a.discard("b")
            if tag in ("i", "em") or st.get("font-style") == "italic":
                a.add("i")
            elif st.get("font-style") == "normal":
                a.discard("i")
            va = st.get("vertical-align", "")
            if tag == "sup" or va == "super":
                a.add("sup")
            if tag == "sub" or va == "sub":
                a.add("sub")
            if tag == "span" and is_highlight(st):
                a = {x for x in a if not (isinstance(x, tuple) and x[0] == "mark")}
                a.add(("mark", st.get("background-color")))
            if is_grey(st):
                a.add("grey")
            if tag == "a":
                href = c.attrs.get("href", "")
                if href.startswith("#cmnt"):
                    continue  # comment marker [a]
                if href.startswith("#ftnt"):
                    out.append([f"[^{c.text().strip('[]')}]", frozenset({"raw"})])
                    continue
                url = unwrap(href)
                if url and not url.startswith("#"):
                    a = {x for x in a if not (isinstance(x, tuple))}
                    a.add(("link", url))
                    self.links.append(url)
            out.extend(self.runs(c, frozenset(a)))
        return out

    def image(self, node):
        src = node.attrs.get("src", "")
        alt = node.attrs.get("alt", "") or node.attrs.get("title", "")
        size = image_size(os.path.join(self.base_dir, src)) if src else None
        n = len(self.images) + 1
        self.images.append({
            "n": n, "src": src, "alt": alt,
            "width_px": size[0] if size else None,
            "height_px": size[1] if size else None,
            "display": parse_decls(node.attrs.get("style", "")).get("width", ""),
        })
        return f"\n\n![{alt}]({src})\n\n"

    def render_runs(self, runs):
        # drop grey text (template instructions), recording it
        kept = []
        grey_buf = []
        for t, a in runs:
            if "grey" in a and "raw" not in a:
                grey_buf.append(t)
                continue
            if grey_buf:
                self.grey.append("".join(grey_buf).strip())
                grey_buf = []
            kept.append([t, a - {"grey"}])
        if grey_buf:
            self.grey.append("".join(grey_buf).strip())
        # whitespace-only runs take the style of the run before them, so
        # word-by-word bold merges into one span
        for k in range(1, len(kept)):
            if kept[k][0].strip() == "" and "raw" not in kept[k][1] and "raw" not in kept[k - 1][1]:
                if k + 1 < len(kept) and kept[k + 1][1] == kept[k - 1][1]:
                    kept[k][1] = kept[k - 1][1]
        # open and close markers only when the style changes, so nested
        # styles come out as "**bold with *italic* inside**"
        out = []
        stack = []

        def close_to(depth):
            while len(stack) > depth:
                m = stack.pop()
                text = "".join(out)
                body = text.rstrip()
                tail = text[len(body):]
                out.clear()
                out.append(body + closer(m) + tail)

        for t, a in kept:
            if "raw" in a:
                close_to(0)
                out.append(t)
                continue
            core = escape(t)
            if not core.strip():
                out.append(core)
                continue
            want = sorted((x for x in a if x != "grey"), key=order_key)
            p = 0
            while p < len(stack) and p < len(want) and stack[p] == want[p]:
                p += 1
            close_to(p)
            lead = core[: len(core) - len(core.lstrip())]
            out.append(lead)
            for m in want[p:]:
                out.append(opener(m))
                stack.append(m)
                if isinstance(m, tuple) and m[0] == "mark":
                    self.highlights.setdefault(m[1], []).append(core.strip()[:60])
            out.append(core.lstrip())
        close_to(0)
        text = "".join(out)
        text = text.replace("\u00a0", " ")
        text = re.sub(r"[ \t]+", " ", text)
        text = re.sub(r" *\n *", "\n", text)
        return text.strip(" ")

    def inline(self, node, heading=False):
        runs = self.runs(node)
        if heading:
            # headings are bold by style already
            runs = [[t, a - {"b"}] for t, a in runs]
        return self.render_runs(runs)

    def blocks(self, node, out):
        for c in node.children:
            if isinstance(c, str):
                if c.strip():
                    out.append(("p", escape(c.strip())))
                continue
            tag = c.tag
            cls = c.attrs.get("class", "")
            if re.fullmatch(r"h[1-6]", tag):
                out.append(("h", int(tag[1]), self.inline(c, heading=True)))
            elif tag == "p":
                if "title" in cls.split():
                    out.append(("h", 0, self.inline(c, heading=True)))
                elif "subtitle" in cls.split():
                    out.append(("p", "*" + self.inline(c) + "*"))
                else:
                    t = self.inline(c)
                    if t.strip():
                        out.append(("p", t))
            elif tag in ("ul", "ol"):
                m = re.search(r"lst-kix_[\w]+-(\d+)", cls)
                level = int(m.group(1)) if m else 0
                start = c.attrs.get("start")
                items = []
                for li in c.children:
                    if isinstance(li, Node) and li.tag == "li":
                        items.append(self.inline(li))
                out.append(("list", tag, level, items, start))
            elif tag == "table":
                rows = []
                for tr in iter_tags(c, "tr"):
                    row = []
                    for td in tr.children:
                        if isinstance(td, Node) and td.tag in ("td", "th"):
                            parts = []
                            sub = []
                            self.blocks(td, sub)
                            for b in sub:
                                if b[0] in ("p", "h"):
                                    parts.append(b[-1])
                                elif b[0] == "list":
                                    parts.extend("- " + i for i in b[3])
                            row.append("<br>".join(p for p in parts if p))
                    rows.append(row)
                self.tables.append(rows)
                out.append(("table", rows))
            elif tag == "hr":
                out.append(("hr",))
            elif tag == "div":
                # footnotes and comments sit in divs at the end
                a = next(iter_tags(c, "a"), None)
                href = a.attrs.get("href", "") if a else ""
                if href.startswith("#cmnt_ref"):
                    self.comments.append(re.sub(r"^\[\w+\]", "", c.text()).strip())
                elif href.startswith("#ftnt_ref"):
                    num = a.text().strip("[]")
                    body = self.inline(c)
                    body = re.sub(r"^\\?\[?\^?" + re.escape(num) + r"\\?\]?\s*", "", body)
                    body = re.sub(r"^\[\^" + re.escape(num) + r"\]\s*", "", body)
                    self.footnotes.append((num, body.strip()))
                else:
                    self.blocks(c, out)
            else:
                self.blocks(c, out)


ORDER = ["link", "mark", "b", "i", "sup", "sub"]


def order_key(m):
    return ORDER.index(m[0] if isinstance(m, tuple) else m)


def opener(m):
    if isinstance(m, tuple):
        return "[" if m[0] == "link" else f'<mark data-bg="{m[1]}">'
    return {"b": "**", "i": "*", "sup": "<sup>", "sub": "<sub>"}[m]


def closer(m):
    if isinstance(m, tuple):
        return f"]({m[1]})" if m[0] == "link" else "</mark>"
    return {"b": "**", "i": "*", "sup": "</sup>", "sub": "</sub>"}[m]


def iter_tags(node, tag):
    for c in node.children:
        if isinstance(c, Node):
            if c.tag == tag:
                yield c
            yield from iter_tags(c, tag)


def unwrap(href):
    if not href:
        return ""
    p = urllib.parse.urlparse(href)
    if p.netloc.endswith("google.com") and p.path == "/url":
        q = urllib.parse.parse_qs(p.query).get("q")
        if q:
            return q[0]
    return href


def escape(t):
    t = t.replace("\\", "\\\\").replace("*", "\\*")
    t = t.replace("[", "\\[").replace("]", "\\]")
    t = t.replace("<", "&lt;")
    return t


def wrap(text, first="", rest=""):
    lines = []
    for para in text.split("\n"):
        w = textwrap.wrap(para, WIDTH, initial_indent=first if not lines else rest,
                          subsequent_indent=rest, break_long_words=False,
                          break_on_hyphens=False)
        lines.extend(w or [first.rstrip()])
    return "\n".join(lines)


def to_markdown(blocks, conv):
    title = None
    # the title: a first heading, or a first paragraph that is all bold
    first = next((k for k, b in enumerate(blocks)
                  if not (b[0] == "p" and b[1].strip().startswith("!["))), None)
    if first is not None:
        b0 = blocks[first]
        if b0[0] == "h":
            title = b0[2]
            blocks = blocks[:first] + blocks[first + 1:]
        elif b0[0] == "p":
            t = b0[1].strip()
            if t.startswith("**") and t.endswith("**") and "**" not in t[2:-2]:
                title = t[2:-2].replace("\n", " ")
                blocks = blocks[:first] + blocks[first + 1:]
    rest_levels = [b[1] for b in blocks if b[0] == "h"]
    shift = (min(rest_levels) - 2) if rest_levels else 0
    out = []
    for b in blocks:
        kind = b[0]
        if kind == "h":
            level = max(2, min(6, b[1] - shift))
            out.append("#" * level + " " + b[2].replace("\n", " "))
        elif kind == "p":
            t = b[1]
            if t.startswith("\n\n![") or t.startswith("!["):
                out.append(t.strip())
            else:
                parts = [p.strip() for p in re.split(r"\n\n", t) if p.strip()]
                for p in parts:
                    out.append(p if p.startswith("![") else wrap(p))
        elif kind == "list":
            _, tag, level, items, start = b
            indent = "   " * level if tag == "ol" else "  " * level
            lines = []
            for k, item in enumerate(items):
                marker = f"{int(start) + k if (start and k == 0) else 1}. " if tag == "ol" else "- "
                lines.append(wrap(item.replace("\n", " "), indent + marker,
                                  indent + " " * len(marker)))
            if out and out[-1].startswith(("- ", "1. ", "  ", "   ")) and level > 0:
                out[-1] += "\n" + "\n".join(lines)
            else:
                out.append("\n".join(lines))
        elif kind == "table":
            rows = b[1]
            if not rows:
                continue
            n = max(len(r) for r in rows)
            rows = [r + [""] * (n - len(r)) for r in rows]
            md = ["| " + " | ".join(c.replace("|", "\\|").replace("\n", " ") for c in rows[0]) + " |",
                  "|" + "---|" * n]
            for r in rows[1:]:
                md.append("| " + " | ".join(c.replace("|", "\\|").replace("\n", " ") for c in r) + " |")
            out.append("\n".join(md))
        elif kind == "hr":
            out.append("---")
    if conv.footnotes:
        out.append("\n".join(f"[^{n}]: {t}" for n, t in conv.footnotes))
    text = "\n\n".join(x for x in out if x.strip())
    text = re.sub(r"\n{3,}", "\n\n", text)
    return title, text + "\n"


def main():
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    src, out_dir = sys.argv[1], sys.argv[2]
    os.makedirs(out_dir, exist_ok=True)
    b = Builder()
    with open(src, encoding="utf-8") as f:
        b.feed(f.read())
    rules = class_rules(b.css)
    conv = Converter(b.root, rules, os.path.dirname(os.path.abspath(src)))
    body = next(iter_tags(b.root, "body"), b.root)
    blocks = []
    conv.blocks(body, blocks)
    title, md = to_markdown(blocks, conv)
    # Em títulos e subtítulos, dois-pontos no lugar do travessão
    heading_dash = r"\s+(?:--|-|–|—)\s+"
    md, dashes = re.subn(r"(?m)^(#{1,6} .*?)" + heading_dash + r"(?=\S)", r"\1: ", md)
    # Travessão: só hífen ou meia-risca com espaço dos dois lados (ou no fim da
    # linha, onde o wrap quebrou depois dele); hífen colado a palavras fica
    md, more = re.subn(r"(?<=\S) (?:--|-|–) (?=\S)", " — ", md)
    dashes += more
    md, more = re.subn(r"(?<=\S) (?:--|-|–)\n(?=\S)", " —\n", md)
    dashes += more
    if title:
        title, more = re.subn(heading_dash, ": ", title)
        dashes += more
    if "{{" in md or "{%" in md:
        conv.warnings.append("O texto tem {{ ou {%: o Jekyll trata isso como Liquid.")
    with open(os.path.join(out_dir, "draft.md"), "w", encoding="utf-8") as f:
        f.write(md)
    manifest = {
        "source": os.path.abspath(src),
        "title": html.unescape(title) if title else None,
        "images": conv.images,
        "tables": conv.tables,
        "footnotes": [{"n": n, "text": t} for n, t in conv.footnotes],
        "comments": conv.comments,
        "grey_text": [g for g in conv.grey if g],
        "highlights": {c: {"count": len(v), "samples": v[:5]} for c, v in conv.highlights.items()},
        "links": sorted(set(conv.links)),
        "dashes": dashes,
        "warnings": conv.warnings,
    }
    with open(os.path.join(out_dir, "manifest.json"), "w", encoding="utf-8") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=2)
    print(f"draft: {os.path.join(out_dir, 'draft.md')}")
    print(f"manifest: {os.path.join(out_dir, 'manifest.json')}")
    print(f"title: {manifest['title']}")
    print(f"images: {len(conv.images)}, tables: {len(conv.tables)}, footnotes: {len(conv.footnotes)}, "
          f"comments: {len(conv.comments)}, grey text: {len(manifest['grey_text'])}, "
          f"highlights: {sum(len(v) for v in conv.highlights.values())} in {len(conv.highlights)} colour(s), "
          f"dashes fixed: {dashes}")


if __name__ == "__main__":
    main()
