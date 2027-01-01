#!/usr/bin/env python3
"""Deixa figuras e capas do blog leves, sem perder qualidade à toa.

Uso:
    python3 -I optimize_image.py [--dry-run] [--jpg] <imagem> [<imagem> ...]

Regra (a mesma do guia do autor e do check_article.rb):
1. Imagem que já está dentro da regra (até 1460 px de largura, até 300 KB e
   sem metadados) fica como está: cada novo salvamento de um JPG perde um
   pouco de qualidade. Metadados, aqui, são os dados da câmera e do editor
   (EXIF, XMP, IPTC), que podem trazer até o local, por GPS, onde a foto foi
   tirada; um perfil de cor sRGB ou um comentário como "Created with GIMP"
   não contam.
2. Se não: põe a foto em pé (pela etiqueta de rotação da câmera), passa as
   cores para o padrão sRGB e tira todos os metadados.
3. Mais larga que 1460 px (o dobro da coluna de texto, de 730 px): reduz
   para 1460 px. Nunca aumenta.
4. JPG: salva com qualidade 82, progressivo. Só se passar de 300 KB desce
   para 78, 74 e 70, até caber. Abaixo de 70 aparecem as marcas da
   compressão: se nem 70 basta, fica em 70 e avisa. Foto em preto e branco é
   salva em tons de cinza, que pesa menos.
5. PNG (desenhos e esquemas): salva com a compressão máxima, sem perda. Só
   se passar de 300 KB tenta reduzir a 256 cores, e avisa: menos cores podem
   marcar degradês. Num PNG só o peso conta: reduzir um desenho de cores
   chapadas costuma deixá-lo mais pesado (a redução cria tons
   intermediários), então um PNG largo mas leve fica como está.
   Em qualquer formato, se o resultado ficaria mais pesado que o original e
   não havia metadados a tirar, o original fica.
6. Escreve por cima do arquivo (o git guarda o original das imagens já
   commitadas) e mostra antes e depois de cada uma.

Com --dry-run, só mostra o que faria, sem gravar nada.
Com --jpg, uma foto que veio em PNG vira JPG (com as regras acima), num
arquivo .jpg ao lado; o PNG fica, para você apagar depois de conferir. Uma
imagem com transparência não vira JPG, que não tem transparência.
"""
import io
import os
import sys

from PIL import Image, ImageChops, ImageOps

MAX_WIDTH = 1460
MAX_BYTES = 300 * 1024
JPG_QUALITIES = (82, 78, 74, 70)
# Chaves de im.info que não são metadados de verdade
HARMLESS = {"dpi", "jfif", "jfif_version", "jfif_unit", "jfif_density", "comment",
            "progressive", "progression", "adobe", "adobe_transform",
            "gamma", "transparency", "aspect", "interlace", "srgb"}


def is_srgb(icc):
    try:
        from PIL import ImageCms
        return "srgb" in ImageCms.getProfileDescription(ImageCms.ImageCmsProfile(io.BytesIO(icc))).lower()
    except Exception:
        return False


def metadata_keys(im):
    keys = [k for k in im.info if k not in HARMLESS]
    if "icc_profile" in keys and is_srgb(im.info["icc_profile"]):
        keys.remove("icc_profile")
    return sorted(keys)


def to_srgb(im):
    """Converte para sRGB se a imagem trouxer outro perfil de cor."""
    icc = im.info.get("icc_profile")
    if not icc:
        return im
    try:
        from PIL import ImageCms
        src = ImageCms.ImageCmsProfile(io.BytesIO(icc))
        mode = "RGBA" if "A" in im.getbands() else "RGB"
        return ImageCms.profileToProfile(im, src, ImageCms.createProfile("sRGB"), outputMode=mode)
    except Exception:
        return im


def is_grey(im):
    """RGB em que os três canais são (quase) iguais: foto em preto e branco."""
    if im.mode != "RGB":
        return im.mode in ("L", "LA")
    r, g, b = im.split()
    return max(ImageChops.difference(r, g).getextrema()[1],
               ImageChops.difference(g, b).getextrema()[1]) <= 8


def encode_jpg(im, quality):
    buf = io.BytesIO()
    im.save(buf, "JPEG", quality=quality, optimize=True, progressive=True)
    return buf.getvalue()


def encode_png(im):
    buf = io.BytesIO()
    im.save(buf, "PNG", optimize=True)
    return buf.getvalue()


def process(path, dry_run, to_jpg=False):
    before = os.path.getsize(path)
    out = path
    with Image.open(path) as opened:
        fmt = opened.format
        opened.load()
        im = opened
        meta = metadata_keys(im)
        w, h = im.size
        label = f"{path}: {w}×{h}, {before // 1024} KB"
        if fmt not in ("JPEG", "PNG"):
            return f"{label}: formato {fmt}; use JPG (fotos) ou PNG (desenhos)", True
        if to_jpg and fmt == "PNG":
            if "A" in im.getbands() and im.getchannel("A").getextrema()[0] < 255:
                return f"{label}: AVISO: tem transparência; não vira JPG", True
            fmt, out = "JPEG", os.path.splitext(path)[0] + ".jpg"
        wide = w > MAX_WIDTH and fmt == "JPEG"
        if out == path and not wide and before <= MAX_BYTES and not meta:
            return f"{label}: já está dentro da regra, sem mudança", False

        im = ImageOps.exif_transpose(im)
        im = to_srgb(im)
        notes = []
        if meta:
            notes.append("sem metadados (" + ", ".join(meta) + ")")
        if im.width > MAX_WIDTH and (fmt == "JPEG" or before > MAX_BYTES):
            im = im.resize((MAX_WIDTH, round(im.height * MAX_WIDTH / im.width)), Image.LANCZOS)
            notes.append(f"reduzida para {im.width}×{im.height}")

    warn = False
    if fmt == "JPEG":
        if im.mode not in ("RGB", "L"):
            im = im.convert("RGB")
        if is_grey(im) and im.mode != "L":
            im = im.convert("L")
            notes.append("tons de cinza")
        for q in JPG_QUALITIES:
            data = encode_jpg(im, q)
            if len(data) <= MAX_BYTES:
                break
        notes.append(f"qualidade {q}")
        if len(data) > MAX_BYTES:
            notes.append("AVISO: passa de 300 KB mesmo com qualidade 70; recorte ou aceite")
            warn = True
    else:
        data = encode_png(im)
        if len(data) > MAX_BYTES:
            fewer = im.convert("RGBA").quantize(256, method=Image.Quantize.FASTOCTREE) \
                if "A" in im.getbands() else im.convert("RGB").quantize(256)
            smaller = encode_png(fewer)
            if len(smaller) < len(data):
                data = smaller
                notes.append("AVISO: reduzida a 256 cores; compare com a original (degradês)")
                warn = True
        if len(data) > MAX_BYTES:
            notes.append("AVISO: passa de 300 KB; veja se não é uma foto (então JPG)")
            warn = True

    if out == path and len(data) >= before and not meta:
        return f"{label}: mantida (o resultado ficaria mais pesado: {len(data) // 1024} KB)", False
    if not dry_run:
        tmp = out + ".tmp"
        with open(tmp, "wb") as f:
            f.write(data)
        os.replace(tmp, out)
    verb = "ficaria" if dry_run else "ficou"
    where = f" em {out}" if out != path else ""
    return f"{label} → {verb} com {len(data) // 1024} KB{where}: " + "; ".join(notes), warn


def main():
    args = sys.argv[1:]
    dry_run = "--dry-run" in args
    to_jpg = "--jpg" in args
    files = [a for a in args if a not in ("--dry-run", "--jpg")]
    if not files:
        sys.exit(__doc__)
    warned = False
    for path in files:
        line, warn = process(path, dry_run, to_jpg)
        print(line)
        warned = warned or warn
    sys.exit(1 if warned else 0)


if __name__ == "__main__":
    main()
