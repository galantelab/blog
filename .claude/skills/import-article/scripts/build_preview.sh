#!/bin/bash
# Gera o site numa cópia do repositório, sem tocar na pasta do blog.
# Uso, na pasta do blog:
#   bash .claude/skills/import-article/scripts/build_preview.sh [pasta de saída]
# O site fica em <pasta de saída> (padrão: uma pasta temporária nova); use uma
# pasta só para isso, porque o Jekyll apaga o que já houver nela.
# Inclui posts com data futura (--future), que o GitHub só publica nessa data.
# Para ver: python3 -m http.server 8765 --bind 127.0.0.1 -d <pasta de saída>
#   e abra http://127.0.0.1:8765/<endereço>/
set -euo pipefail
repo=$(git rev-parse --show-toplevel)
out=${1:-$(mktemp -d)}
work=$(mktemp -d)
mkdir -p "$out"
cd "$repo"
# arquivos do git (rastreados e novos, sem os ignorados)
git ls-files -co --exclude-standard -z | xargs -0 cp --parents -t "$work"
# Ruby 2.7 com o seu usuário, como o docker-compose.yml; as gems ficam em
# .bundle/gems no blog e são reaproveitadas pelo servidor local.
# PAGES_REPO_NWO: sem ele o jekyll-github-metadata não acha o repositório
mkdir -p "$repo/.bundle/gems"
docker run --rm -u "$(id -u):$(id -g)" -e HOME=/tmp -e GEM_HOME=/gems \
  -e PATH=/gems/bin:/usr/local/bin:/usr/bin:/bin -e PAGES_REPO_NWO=galantelab/blog \
  -v "$repo/.bundle/gems":/gems -v "$work":/src -v "$out":/o -w /src ruby:2.7 \
  sh -c 'bundle install --quiet && bundle exec jekyll build --future -d /o'
rm -rf "$work"
echo "site: $out"
