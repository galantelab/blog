# Verifica os temas (categories:) de todos os posts contra _data/topics.yml.
# Roda no GitHub Actions antes de publicar; se houver erro, o site não é publicado.
# Para rodar no seu computador, na pasta do blog:
#   docker run --rm -v "$PWD":/app -w /app ruby:2.7.2 ruby .github/scripts/check_topics.rb
require "yaml"
require "date"

topics = YAML.safe_load(File.read("_data/topics.yml")).map { |t| t["name"] }
by_lower = topics.map { |t| [t.downcase, t] }.to_h
errors = []

Dir.glob("_posts/*.md").sort.each do |path|
  text = File.read(path, encoding: "utf-8")
  front = text[/\A---\s*\n(.*?)\n---/m, 1]
  next errors << "#{path}: cabeçalho (front matter) não encontrado" unless front
  data = YAML.safe_load(front, permitted_classes: [Date, Time]) || {}
  cats = Array(data["categories"] || data["category"])
  errors << "#{path}: nenhum tema em categories:" if cats.empty?
  errors << "#{path}: #{cats.size} temas; o máximo é 5" if cats.size > 5
  errors << "#{path}: tema repetido" if cats.uniq.size != cats.size
  cats.each do |c|
    next if topics.include?(c)
    hint = by_lower[c.to_s.downcase]
    errors << "#{path}: \"#{c}\" não está em _data/topics.yml" +
              (hint ? " (quis dizer \"#{hint}\"?)" : "")
  end
end

home = YAML.safe_load(File.read("_data/home.yml"))
Array(home["topics"]).each do |c|
  errors << "_data/home.yml: \"#{c}\" não está em _data/topics.yml" unless topics.include?(c)
end

if errors.empty?
  puts "Temas: tudo certo (#{Dir.glob('_posts/*.md').size} posts, #{topics.size} temas aprovados)."
else
  puts "Temas com problema:"
  errors.each { |e| puts "  - #{e}" }
  exit 1
end
