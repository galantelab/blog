# Verifica o cabeçalho de todos os posts antes de publicar:
# - temas (categories:) contra _data/topics.yml;
# - estudo do grupo (paper:): cada chave precisa existir em _bibliography/references.bib;
#   a entrada precisa do nome completo da revista (journal_full), que a caixa
#   do topo do artigo e a página Nossa pesquisa mostram. A tag nossa-pesquisa
#   vem sozinha do paper: (_plugins/auto_tags.rb); escrita à mão, é um erro;
# - imagens: a capa (image:) e as figuras (img="...") precisam existir e ficar na
#   pasta do artigo, assets/images/posts/<nome do arquivo sem a data>/.
# Roda no GitHub Actions; se houver erro, o site não é publicado.
# Para rodar no seu computador, na pasta do blog:
#   docker run --rm -v "$PWD":/app -w /app ruby:2.7.2 ruby .github/scripts/check_posts.rb
require "yaml"
require "date"

topics = YAML.safe_load(File.read("_data/topics.yml")).map { |t| t["name"] }
by_lower = topics.map { |t| [t.downcase, t] }.to_h
bib = File.read("_bibliography/references.bib", encoding: "utf-8")
bib_keys = bib.scan(/^@\w+\{([^,\s]+),/).flatten
# chave => texto da entrada, para ver os campos dos estudos do grupo
bib_entries = bib.split(/^(?=@)/).map { |e| [e[/\A@\w+\{([^,\s]+),/, 1], e] }.to_h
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
  slug = File.basename(path, ".md").sub(/\A\d{4}-\d{2}-\d{2}-/, "")
  folder = "assets/images/posts/#{slug}/"
  image = data["image"].to_s
  if image.empty?
    errors << "#{path}: sem capa em image:"
  elsif !image.start_with?(folder)
    errors << "#{path}: a capa (image:) deve ficar em #{folder}"
  elsif !File.file?(image)
    errors << "#{path}: a capa #{image} não existe"
  end
  text.scan(/img="([^"]+)"/).flatten.each do |img|
    file = "assets/images/#{img}"
    if !file.start_with?(folder)
      errors << "#{path}: a figura img=\"#{img}\" deve ficar em #{folder}"
    elsif !File.file?(file)
      errors << "#{path}: a figura #{file} não existe"
    end
  end
  # Tags automáticas (_plugins/auto_tags.rb): nunca escritas à mão
  Array(data["tags"]).each do |tag|
    if tag == "nossa-pesquisa" || tag.to_s.start_with?("autor-")
      errors << "#{path}: remova a tag #{tag}: ela vem sozinha do #{tag == "nossa-pesquisa" ? "paper:" : "author:"}"
    end
  end
  Array(data["paper"]).each do |key|
    next errors << "#{path}: paper \"#{key}\" não está em _bibliography/references.bib" unless bib_keys.include?(key.to_s)
    errors << "#{path}: o estudo \"#{key}\" precisa de journal_full (nome completo da revista) em _bibliography/references.bib" unless bib_entries[key.to_s].to_s =~ /^\s*journal_full\s*=/
  end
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
  puts "Posts: tudo certo (#{Dir.glob('_posts/*.md').size} posts, #{topics.size} temas aprovados)."
else
  puts "Posts com problema:"
  errors.each { |e| puts "  - #{e}" }
  exit 1
end
