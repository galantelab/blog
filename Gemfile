source "https://rubygems.org"

# Jekyll puro, e não a gem github-pages: ela força o modo seguro (safe), que
# não roda os plugins da pasta _plugins/. O site é gerado pelo nosso próprio
# workflow (.github/workflows/jekyll.yml), e não pelo GitHub Pages, por isso a
# lista de plugins permitidos do GitHub não se aplica. As versões são as que a
# github-pages 228 fixava, para o site sair igual.
gem "jekyll", "3.9.3"
gem "kramdown", "2.3.2"
gem "kramdown-parser-gfm", "1.1.0"
gem "liquid", "4.0.4"
gem "rouge", "3.26.0"
gem "jekyll-sass-converter", "1.5.2"

group :jekyll_plugins do
  gem "jekyll-feed", "0.15.1"
  gem "jekyll-sitemap", "1.4.0"
  gem "jekyll-paginate-v2", "3.0.0"
  gem "jekyll-seo-tag", "2.8.0"
end

# Windows and JRuby does not include zoneinfo files, so bundle the tzinfo-data gem
# and associated library.
platforms :mingw, :x64_mingw, :mswin, :jruby do
  gem "tzinfo", ">= 1", "< 3"
  gem "tzinfo-data"
end

# Performance-booster for watching directories on Windows
gem "wdm", "~> 0.1.1", :platforms => [:mingw, :x64_mingw, :mswin]

# Lock `http_parser.rb` gem to `v0.6.x` on JRuby builds since newer versions of the gem
# do not have a Java counterpart.
gem "http_parser.rb", "~> 0.6.0", :platforms => [:jruby]

# To use retry middleware with Faraday v2.0+
gem "faraday-retry"

# Fix 'cannot load such file -- webrick (LoadError)'
gem "webrick"

# Fix 'cannot load such file -- json (LoadError)'
gem "json"

# Fix 'rubygems version >= 3.3.22'
gem "ffi", "< 1.17.0"

# Bibliography
gem "jekyll-scholar", group: :jekyll_plugins

# Fix 'syntax error, unexpected ')' _.__send__(:empty?, ...)'
gem "forwardable", "1.3.1"

# A versão do open-uri que vem com o Ruby 2.7, sem dependências. As mais novas
# puxam a gem uri 1.x, que conflita com a uri embutida no Ruby 2.7
# ("You have already activated uri 0.10.0").
gem "open-uri", "0.1.0"
