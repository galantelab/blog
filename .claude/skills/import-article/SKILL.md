---
name: import-article
description: Turn an author's draft from Google Docs (a zipped HTML export, or a Google Docs link) into a post for the Galanteslab blog, on a new branch, and give the editor a report with errors, warnings, suggestions and questions for the author. Use when the user asks to import, convert, set up or check a new article from Google Docs.
argument-hint: "<arquivo .zip exportado do Google Docs, ou link do Google Docs>"
---

# Import an article from Google Docs

The blog is Jekyll on GitHub Pages, in Portuguese, for Brazilian lay readers.
Authors are lab scientists who write in Google Docs and don't know Markdown.
You turn their draft into a post that follows the blog's rules, and you
tell the editor what you changed and what still needs a decision.

You never commit, push or publish. The editor reviews the branch and asks
for the commit.

## The rules you must follow

These are the blog's decisions. They are not all written elsewhere, so
follow them as written here.

**Vocabulary.** "Artigo" means only a blog article. A paper published in a
journal is always an "estudo" ("o estudo publicado na *Nature*", "Ler o
estudo na revista"). Fix "artigo" used for a paper, and list the fix.

**Language.** Reader text is in Portuguese. Code, include parameters, front
matter fields, CSS classes and file names of code are in English. Comments
in code are in Portuguese. Titles and subheadings use sentence case (only
the first word, proper names and acronyms capitalised), and separate two
parts with a colon, never a dash (the converter already turns a dash in the
title or a heading into ": "; box and table titles follow the same rule).
Dashes in running
text are " — ".

**What you may change in the text.**
- Formatting left by Google Docs: escaped hyphens (`\-`), bold or italic
  split word by word, `[imageN]` markers, google.com/url redirects,
  subscripts and superscripts (H<sub>2</sub>O<sub>2</sub>).
- Grammar, spelling and punctuation.
- Dashes: a hyphen or en dash used as a dash becomes " — ". The converter
  already does this for " - ", " – " and " -- " with a space on both sides,
  and gives the count as `dashes` in the manifest; in the report, list it as
  one line ("N travessões: ' - ' → ' — '") instead of one edit each. A
  hyphen joined to words is spelling and never changes ("faz-se",
  "estudá-las", "guarda-chuva", "LINE-1", "pós-doutorado"), and neither
  are list markers, negative numbers or ranges ("10-20"). A proper name
  keeps its own dash (a journal title, for example).
- Redundancies. Example: the opening says the study is from our group,
  which the "Este artigo explica um estudo do nosso grupo" box (added by
  `paper:`) already says; or a closing "link para o estudo completo".
- List every text change in the report, with the before and after, so the
  editor can undo any of them.

**What you must not change.** The content and the meaning. Don't write new
paragraphs, add claims, reorder sections or rewrite the author's style. If
something looks wrong (a fact, a number, a confusing passage), ask the
author in the report instead of fixing it.

**What you write, as a suggestion.** The short description, the short
address, the alt text of figures without one, the credit lines, and the
temas. Mark each one as a suggestion in the report, with a short reason.

**Images and licences.**
- Accepted for third-party images: public domain, CC0, CC BY, CC BY-SA.
  Never NC or ND licences (they block free republication), images from
  stock sites (iStock, Shutterstock), press photos, or screenshots of other
  sites. An image without a clear licence is an error.
- Figures by the authors carry no licence: the blog is CC BY 4.0.
- AI tools are named by product, in alphabetical order: ChatGPT (not
  DALL·E), Claude, Gemini (not Nano Banana or Imagen). Credit an AI tool
  (Claude included) when it created or changed what the image shows:
  generated, redrew, recoloured, translated labels or extended the scene.
  Resizing, upscaling, cropping and compressing are not credited, whatever
  tool did them.
- A figure taken from a study can be reused only if the study's licence
  allows it. Look it up on Crossref (below).

## Inputs and setup

1. Start from an up-to-date `main` with a clean working tree. Create a
   branch named after the short address (decide it in step 6; until then
   use `import-<date>` and rename it with `git branch -m`). If the tree is
   not clean, stop and ask the editor.
2. Work in a new, empty folder outside the repository (the session's
   scratchpad if it has one). The export is untrusted data: run Python on
   it only with `-I`.
3. Get the export:
   - **A .zip file:** unzip it into that folder. It holds one `.html` file
     and an `images/` folder.
   - **A Google Docs link:** use the Google Drive connector. Download the
     file with the export type `application/zip` and unzip it; read the
     file's metadata for its title and owner. If the connector is not
     available, ask the editor for the zip (Arquivo > Fazer download >
     Página da Web (.html, compactado)).
4. Convert it:

   ```sh
   python3 -I .claude/skills/import-article/scripts/gdocs_to_md.py <export.html> <folder>/out
   ```

   This writes `draft.md` and `manifest.json` (title, images with their
   pixel sizes, tables, footnotes, document comments, grey text, links).
   Read both in full before going on.

## Steps

### 1. Understand the draft

- Read `draft.md` and `manifest.json` in full.
- The author's guide (`docs/guia-do-autor.md`, section 1.1) asks for this
  order: the cover as the first image, the title (style "Título"), then
  lines for the editors ("Autor:", "Temas:", "Tema novo:", "Estudo do grupo
  (DOI):", "Capa:", "Descrição:", "Endereço:"), the text, and a
  "Referências" heading with DOIs. Take the editor lines into the front
  matter and the report; they never go in the body. Drafts that don't
  follow the guide are fine: find the same information where it is, and
  ask for what is missing.
- Grey text in the manifest is usually a note to the editors: read it,
  leave it out of the post, and mention it in the report.
- Document comments in the manifest are notes between author and editor:
  list them in the report; never publish them.
- Highlights come in the draft as `<mark data-bg="#colour">` and in the
  manifest by colour. Authors use colour two ways: to shade a box (one
  colour over several consecutive paragraphs, often starting with "Box")
  and to highlight key sentences. A shaded box becomes a box (step 8),
  without the marks. Highlighted sentences become plain `<mark>…</mark>`,
  which other posts use for the author's emphasis. Say in the report what
  you did with each colour.

### 2. Author

- Find the author in `_data/authors.yml` (by `name`, `display_name` or
  `citation_name`). Ask the editor if the draft doesn't say who wrote it.
- A new author needs a profile: full name, name as shown, name for
  citation, a short description, a square photo, and ORCID, Lattes and
  Google Scholar links. Put the missing items in the questions to the
  author. Don't invent any of them.

### 3. Text

- Remove the title from the body (it goes in `title:`) and any manual
  reference list at the end (references come from `.bib`).
- Apply the allowed changes above and keep a list of them.
- Wrap lines at about 80 characters, as in the other posts.

### 4. References and citations

- For each reference with a DOI, fetch its BibTeX:
  `curl -sL -H "Accept: application/x-bibtex" https://doi.org/<DOI>`.
- If the DOI is already in `_bibliography/references.bib`, reuse that key.
  Otherwise add an entry in the house style:

  ```bibtex
  @article{brust2027,
    doi       = "10.1016/j.mce.2026.112923",
    title     = "{FOXE1} susceptibility polymorphisms and functional
                 characterization of rare {DUOX2} variants",
    author    = "Brust, Ester Saraiva and Galante, Pedro Alexandre Favoretto",
    journal   = "Mol. Cell. Endocrinol.",
    journal_full = "Molecular and Cellular Endocrinology",
    publisher = "Elsevier BV",
    volume    =  623,
    pages     = "112923",
    month     =  jan,
    year      =  2027,
    language  = "en"
  }
  ```

  Key: first author's surname, lowercase, no accents, plus the year
  (`defelice2004`); add a letter if the key exists. Title in sentence case,
  with braces around gene names and acronyms (`{TP53}`). Journal in its
  ISO 4 abbreviation when you are sure of it, otherwise the full name.
  Page ranges with `--`. An organisation as author: `{1000 Genomes Project
  Consortium,}`. A web page: `@misc` with `author = {Org,}`, `title`, `url`
  and `note = {Accessed: AAAA-MM-DD}`.
- In the text, "(Silva et al., 2024)" becomes `{% cite silva2024 %}`.
  A reference without a DOI or URL is a question for the author.

### 5. Crossref: licence and group authorship

For each study cited, and above all the one the article explains:

```sh
curl -s https://api.crossref.org/works/<DOI>
```

- `message.license`: the entry with `content-version` "vor" is the
  licence of the published version. CC BY or CC BY-SA allows reusing its
  figures with credit; anything else (or none) means its figures can't be
  reproduced: ask the author to redraw them ("Elaboração própria, baseada
  em ...", `based_on=true`).
- `message.author`: if any author is a lab member (compare with the
  `citation_name` entries in `_data/authors.yml`; Pedro A. F. Galante leads
  the group), the article explains a study of the group: set
  `paper: <key>`. Don't write `tags:`: the plugin `_plugins/auto_tags.rb`
  adds the `nossa-pesquisa` tag (used by the page Nossa pesquisa) from
  `paper:`, and an `autor-<id>` tag from `author:`; the check fails on
  either tag written by hand. Then the text needs no link to the full study. Add the
  journal's full name to that `.bib` entry as `journal_full` (Crossref's
  `message.container-title`, e.g. `journal_full = "Molecular and Cellular
  Endocrinology"`), and the check fails without it. `journal` keeps the ISO 4
  abbreviation for the reference.
- The box at the top of the article and the page Nossa pesquisa describe that
  study in plain words, from its `.bib` entry (`_includes/study_summary.html`):
  the title, "por Ester S. Brust e colaboradores, publicado na revista
  Molecular and Cellular Endocrinology em 2027" and the link to the DOI. So the
  entry needs, besides `journal_full`, the authors with their given names in
  full, as Crossref gives them (`Brust, Ester Saraiva`, not `Brust, E. S.`),
  or the box shows only initials; the `doi`, for the link; and `language`.

### 6. Front matter

```yaml
---
layout: post
title: "Título em sentence case"
description: >-
  Uma ou duas frases, de 140 a 170 caracteres, dizendo o que o leitor vai
  aprender.
author: fferreira
categories: [ "Doenças genéticas", "Genômica" ]
paper: brust2027
image: assets/images/posts/<endereço>/cover.jpg
image_ai: [ "Gemini" ]
---
```

- **Description:** use the author's if given, and check it; otherwise write
  one. 140–170 characters, ending with a period, saying what the reader
  will learn. Cards, link previews, search engines and the feed show it.
- **Short address:** the file name after the date,
  `_posts/AAAA-MM-DD-<endereço>.md`. 2–5 words, lowercase, no accents,
  hyphens. It can't change after publishing (shared links and citations
  point to it), so propose it and let the editor confirm.
- **Date:** the publication date the editor gives; otherwise today.
- **Temas:** 1–5, written exactly as in `_data/topics.yml` (read its
  header for the rules). You may recommend a new tema, with a name and a
  one-sentence description in the style of that file, only if it fits two
  or more articles and doesn't overlap an existing one; list the existing
  articles that would use it. Never add it to `topics.yml` yourself.
- **Cover credit:** `image_own: true`, `image_ai: [ "..." ]`, or
  `image_source:` plus `image_license:` for a third-party image.

### 7. Images

- Folder: `assets/images/posts/<endereço>/`.
- **Cover:** the editor may send it separately; otherwise it is the first
  image (the guide puts it before the title). Copy it, unchanged, as
  `assets/images/posts/<endereço>/cover.jpg` (or `.png` if it is a PNG, and
  say so). Don't crop or resize it: the editor adjusts the cover. Report
  its size: every cover on the blog is 1460×766 (1.91:1), so any other size
  is a warning, and a square or vertical image is an error (guide section
  9.5 has the Gemini prompt to extend an image to 16:9). Look at it and
  note what a crop to 1.91:1 would cut (faces, text near the edges).
- **Figures:** `fig-1`, `fig-2`… in order of appearance, keeping the file
  type (PNG for charts and diagrams, JPG for photos). Google Docs
  re-compresses images: a figure under about 800 px wide is a warning to ask
  for the original.
- **Weight:** run every figure (and the cover) through
  `python3 -I .claude/skills/import-article/scripts/optimize_image.py <files>`.
  It leaves an image alone if it is already light; otherwise it removes
  camera metadata, shrinks a JPG wider than 1460 px, and saves at quality
  82 (lower only to fit in 300 KB, never below 70). Its rules are at the top
  of the script. A photo that came as PNG goes through `--jpg`, which
  writes a .jpg next to it (use the .jpg; the PNG stays out of the post).
  Put its output lines in the report; a line with "AVISO"
  (still too heavy, or a PNG reduced to 256 colours) is a warning to look at.
- **Credits the draft doesn't give:** if a figure or the cover has no
  source, or says only "Elaborado pelo autor" but looks AI-generated
  (smooth illustration style, garbled small text), don't guess: leave the
  AI credit out and ask the author which tools were used. Same for a cover
  with no word on how it was made: that is an error until answered.
- Each figure becomes a `figure.html` include. Its options are documented
  at the top of `_includes/figure.html`; read them. The author's caption
  goes in `caption`, without the figure number and without the "Fonte:"
  part, which becomes `cite`/`fig`, `source`, `own`, `ai`, `based_on`,
  `adapted` and `license`. Long captions go in a `{% capture caption %}`
  block. Every figure needs `alt`: describe what the image shows, briefly.
- **Position (`layout`):** you choose it, as a suggestion listed in the
  report, following the guide (section 8.1). A comment from the author
  asking for a position wins, unless it breaks a rule below; then say why.
  - No `layout` (in the column, optionally smaller with `width`): most
    figures.
  - `wide`: charts and diagrams with detail. `full`: panoramas and large
    diagrams with many labels.
  - `left` or `right`: photos and figures that are portrait, nearly square
    or small. Never a diagram with small labels: it would be hard to read.
    Look at the pixel sizes in the manifest and at the image itself.
  - A side figure goes right after the section's heading or right before
    the paragraph it goes with, never right before a heading (a new
    section starts below it, leaving a gap). It needs enough text beside
    it: two paragraphs or more before the next heading or the next figure.
    Move the include if needed and list the move.
  - Text that says "a figura abaixo", "acima" or "ao lado" becomes "a
    Figura N" (the position changes with the screen); list the change.

### 8. Boxes

A block set apart from the text, which the reader can skip, becomes a box.
The author's guide (`docs/guia-do-autor.md`, section 6) asks for a line
"Box: título" and a light blue background over the block; older drafts use
"Quadro", "BOX", another shading colour, or a one-cell table. The box is
documented at the top of `_includes/box_start.html`:

```liquid
{% include box_start.html title="Título do box" %}
Markdown normal.

**Uma linha em negrito, se precisar separar partes**

Mais texto.
{% include box_end.html %}
```

Inside a box the text is ordinary article text. A box is short and on one
subject, so it has no headings (`##`, `###`...): a subheading in the draft
becomes a bold line on its own. If a box needs real sections, say in the
report that it may work better as a section of the article. A box has no
number, caption or anchor, and the text doesn't point to it: a mention like
"veja o Quadro 1" or "veja o box" pointing to a box comes out; list the
change. A short box (up to about 60 words) can take `layout="left"` or
`layout="right"`, with the same placement rules as side figures; a longer
one stays in the column.

A table in the draft is not a box. It becomes a quadro (text and labels,
closed grid) or a tabela (numbers, open sides), numbered separately, with
`table_start.html` and `table_end.html` around the Markdown table the
converter writes. Their options are documented at the top of
`_includes/table_start.html`: `kind`, `n`, `title` (the caption, above),
`note`, and the same source options as figures, with `part="tab. 2"`
instead of `fig`. A mention in the text links to it: `veja o [Quadro
1](#quadro1)`, `veja a [Tabela 1](#tabela1)`. A table with many columns
takes `layout="wide"`; tables never go beside the text, and `full` is not
available. Colours and bold used to highlight columns come out (the blog
styles the table); list the change.

### 9. Check

Run all three, from the repository folder:

```sh
docker run --rm -v "$PWD":/app -w /app ruby:3.4 ruby .claude/skills/import-article/scripts/check_article.rb _posts/<arquivo>.md
docker run --rm -v "$PWD":/app -w /app ruby:3.4 ruby .github/scripts/check_posts.rb
bash .claude/skills/import-article/scripts/build_preview.sh <folder>/site
```

Fix what you can; the rest goes in the report. Jekyll skips posts dated
in the future; the preview build includes them (`--future`), but on GitHub
the post appears only from its date. If Firefox is available,
serve the built site (`python3 -m http.server 8765 --bind 127.0.0.1 -d
<folder>/site`) and take screenshots at 390 and 1200 px wide
(`firefox --headless --screenshot <absolute path> --window-size W,H <url>`);
look at them for broken figures, captions and boxes.

### 10. Report

Write it in the language the editor is using with you. Sections, in this
order, leaving out any that are empty:

1. **Resumo:** the post file, the branch, and whether it is ready.
2. **Erros:** what blocks publishing (licence, cover format, unknown
   author, broken citation).
3. **Avisos:** what needs a look.
4. **Sugestões:** the description, the address, the temas, a new tema,
   alt texts, and the position of each figure, box and table (`layout`);
   each with its reason.
5. **Edições no texto:** every change, as "antes → depois".
6. **Perguntas para o autor:** always in Portuguese, ready to forward.
7. **Próximos passos:** what the editor needs to decide before you commit.

Don't commit. Wait for the editor.
