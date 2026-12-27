#!/bin/bash
# Gera o site numa cópia do repositório, sem tocar na pasta do blog.
# Uso, na pasta do blog:
#   bash .claude/skills/import-article/scripts/build_preview.sh [pasta de saída]
# O site fica em <pasta de saída>/blog (padrão: uma pasta temporária nova).
# Inclui posts com data futura (--future), que o GitHub só publica nessa data.
# Para ver: python3 -m http.server 8765 --bind 127.0.0.1 -d <pasta de saída>
#   e abra http://127.0.0.1:8765/blog/<endereço>/
set -euo pipefail
repo=$(git rev-parse --show-toplevel)
out=${1:-$(mktemp -d)}
work=$(mktemp -d)
mkdir -p "$out"
cd "$repo"
# arquivos do git (rastreados e novos, sem os ignorados) e o Gemfile.lock, que é ignorado
git ls-files -co --exclude-standard -z | xargs -0 cp --parents -t "$work"
cp Gemfile.lock "$work/"
# PAGES_REPO_NWO: sem ele o jekyll-github-metadata não acha o repositório
docker run --rm -e PAGES_REPO_NWO=galantelab/blog -v "$work":/src -v "$out":/o -w /src \
  blog-server:latest bundle exec jekyll build --future -d /o/blog
# o contêiner grava como root; devolve os arquivos ao usuário
docker run --rm -v "$work":/src -v "$out":/o blog-server:latest chown -R "$(id -u):$(id -g)" /src /o
rm -rf "$work"
echo "site: $out/blog"
