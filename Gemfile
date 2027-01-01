source "https://rubygems.org"

# Jekyll puro, e não a gem github-pages: ela força o modo seguro (safe), que
# não roda os plugins da pasta _plugins/. O site é gerado pelo nosso próprio
# workflow (.github/workflows/jekyll.yml), e não pelo GitHub Pages, por isso a
# lista de plugins permitidos do GitHub não se aplica.
#
# Ruby 3.4 (no workflow e no docker-compose.yml). O Jekyll 4 compila o Sass
# com o Dart Sass, que avisa (cerca de 270 vezes) sobre recursos antigos usados
# pelo Bootstrap 4.0 em _sass/bootstrap/ (divisão com /, @import, darken()...).
# Os avisos não mudam o CSS; somem em boa parte com o Bootstrap 5.3.
gem "jekyll", "~> 4.4.1"

# O Liquid 4 precisa da bigdecimal, que deixou de vir com o Ruby a partir do 3.4
gem "bigdecimal"

group :jekyll_plugins do
  gem "jekyll-feed", "~> 0.18.0"
  gem "jekyll-sitemap", "~> 1.4.0"
  # Sem versão nova desde 2020; o Jekyll 4 precisa do ajuste em
  # _plugins/pagination_path.rb
  gem "jekyll-paginate-v2", "3.0.0"
  # Fixa em 2.8.0: a 2.9 monta a imagem de compartilhamento (og:image) a partir
  # do endereço do post, porque o image: dos posts não começa com /
  gem "jekyll-seo-tag", "2.8.0"
  # Referências no estilo ABNT (_bibliography/references.bib)
  gem "jekyll-scholar", "~> 7.3.0"
end
