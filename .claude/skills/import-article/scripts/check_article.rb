# Verifica um post novo antes da revisão do editor. Complementa
# .github/scripts/check_posts.rb (que roda em todos os posts antes de publicar)
# com regras que valem para artigos novos: capa, figuras, licenças, autor,
# descrição, endereço, citações e vocabulário.
#
# Na pasta do blog:
#   docker run --rm -v "$PWD":/app -w /app ruby:3.4 \
#     ruby .claude/skills/import-article/scripts/check_article.rb _posts/AAAA-MM-DD-endereco.md
#
# Saída: linhas "ERRO:" (impedem a publicação) e "AVISO:" (pedem atenção).
# Termina com código 1 se houver erro.
require "yaml"
require "date"

path = ARGV[0] or abort "uso: check_article.rb _posts/AAAA-MM-DD-endereco.md"
text = File.read(path, encoding: "utf-8")
front_raw = text[/\A---\s*\n(.*?)\n---/m, 1] or abort "#{path}: cabeçalho não encontrado"
data = YAML.safe_load(front_raw, permitted_classes: [Date, Time]) || {}
body = text.sub(/\A---\s*\n.*?\n---\s*\n/m, "")
errors = []
warnings = []

# Tamanho de PNG, JPEG ou GIF sem bibliotecas externas
# Peso das imagens: até 1460 px de largura num JPG (o dobro da coluna de
# texto) e até uns 400 KB em qualquer formato. optimize_image.py, na mesma
# pasta, deixa a imagem dentro da regra.
def heavy_image(file, size, label, warnings)
  kb = File.size(file) / 1024
  fix = "rode python3 -I .claude/skills/import-article/scripts/optimize_image.py #{file}"
  warnings << "#{label}: #{kb} KB; o ideal é até 300 KB (#{fix})" if kb > 400
  if size && size[0] > 1460 && file =~ /\.jpe?g\z/i
    warnings << "#{label}: #{size[0]} px de largura; acima de 1460 px não se vê diferença (#{fix})"
  end
end

def image_size(file)
  File.open(file, "rb") do |f|
    head = f.read(26) || ""
    if head.start_with?("\x89PNG".b)
      return head[16, 8].unpack("NN")
    elsif head.start_with?("\xFF\xD8".b)
      f.seek(2)
      loop do
        b = f.read(1)
        b = f.read(1) while b && b != "\xFF".b
        b = f.read(1) while b == "\xFF".b
        return nil unless b
        marker = b.ord
        next if marker == 0xD8 || marker == 0x01 || (0xD0..0xD7).cover?(marker)
        len = f.read(2).unpack1("n")
        if (0xC0..0xCF).cover?(marker) && ![0xC4, 0xC8, 0xCC].include?(marker)
          f.read(1)
          h, w = f.read(4).unpack("nn")
          return [w, h]
        end
        f.seek(len - 2, IO::SEEK_CUR)
      end
    elsif head.start_with?("GIF8")
      return head[6, 4].unpack("vv")
    end
  end
  nil
end

slug = File.basename(path, ".md").sub(/\A\d{4}-\d{2}-\d{2}-/, "")
folder = "assets/images/posts/#{slug}/"

# Endereço
words = slug.split("-")
errors << "endereço \"#{slug}\": use só minúsculas, números e hífens, sem acentos" unless slug =~ /\A[a-z0-9]+(-[a-z0-9]+)*\z/
warnings << "endereço \"#{slug}\" tem #{words.size} palavras; o ideal é de 2 a 5" unless (2..5).cover?(words.size)

# Título e descrição
title = data["title"].to_s
errors << "sem título (title:)" if title.strip.empty?
desc = data["description"].to_s.strip
if desc.empty?
  errors << "sem descrição (description:)"
else
  n = desc.length
  warnings << "descrição com #{n} caracteres; o ideal é de 140 a 170" unless (140..170).cover?(n)
  warnings << "a descrição não termina com ponto final" unless desc.end_with?(".")
  if front_raw !~ /^description:\s*>-\s*$/
    warnings << "escreva a descrição como bloco (description: >-), como nos outros posts"
  end
end

# Autor
authors = YAML.safe_load(File.read("_data/authors.yml", encoding: "utf-8")) || {}
Array(data["author"]).each do |a|
  next if authors.key?(a.to_s)
  near = authors.keys.select { |k| k.include?(a.to_s) || a.to_s.include?(k) }
  errors << "autor \"#{a}\" não está em _data/authors.yml" +
            (near.empty? ? " (autor novo precisa de perfil)" : " (quis dizer #{near.join(', ')}?)")
end
errors << "sem autor (author:)" if Array(data["author"]).empty?

# Capa
image = data["image"].to_s
if !image.empty? && File.file?(image)
  size = image_size(image)
  if size
    w, h = size
    ratio = w.to_f / h
    if ratio < 1.3
      errors << "capa #{w}×#{h}: quadrada ou vertical; precisa ser horizontal (cerca de 1,91:1)"
    elsif [w, h] != [1460, 766]
      warnings << "capa #{w}×#{h} (proporção #{ratio.round(2)}:1); todas as capas do blog têm 1460×766 (1,91:1): ajuste antes de publicar"
    end
  end
  heavy_image(image, size, "capa", warnings)
end
credit = %w[image_own image_ai image_source].any? { |k| data.key?(k) }
errors << "capa sem crédito (image_own, image_ai ou image_source)" unless credit
if data["image_source"] && !data["image_license"] && !data["image_own"]
  warnings << "capa de terceiros (image_source) sem licença (image_license)"
end

# Ferramentas de IA: pelo nome do produto
bad_ai = { "dall-e" => "ChatGPT", "dall·e" => "ChatGPT", "dalle" => "ChatGPT",
           "nano banana" => "Gemini", "imagen" => "Gemini", "bard" => "Gemini" }
ai_names = Array(data["image_ai"]).map(&:to_s) + body.scan(/ai="([^"]*)"/).flatten.flat_map { |s| s.split(",") }
ai_names.map(&:strip).each do |name|
  hit = bad_ai[name.downcase]
  warnings << "ferramenta de IA \"#{name}\": use o nome do produto (#{hit})" if hit
end

# Licenças: nada de NC ou ND
licences = [data["image_license"].to_s] + body.scan(/license="([^"]*)"/).flatten
licences.each do |lic|
  next if lic.empty?
  errors << "licença \"#{lic}\": NC e ND impedem a republicação livre; troque a imagem" if lic =~ /\b(NC|ND)\b/
end

# Figuras
figs = body.scan(/\{%\s*include\s+figure\.html(.*?)%\}/m).flatten
figs.each_with_index do |args, i|
  label = (args[/\bn="(\d+)"/, 1] || (i + 1).to_s)
  img = args[/img="([^"]+)"/, 1].to_s
  file = "assets/images/#{img}"
  if img.empty?
    errors << "figura #{label}: sem img="
  elsif !file.start_with?(folder)
    errors << "figura #{label}: a imagem deve ficar em #{folder}"
  elsif !File.file?(file)
    errors << "figura #{label}: #{file} não existe"
  else
    expected = "fig-#{label}"
    warnings << "figura #{label}: o arquivo deveria se chamar #{expected}.png ou .jpg" unless File.basename(file, ".*") == expected
    size = image_size(file)
    warnings << "figura #{label}: só #{size[0]} px de largura; peça o original ao autor" if size && size[0] < 800
    heavy_image(file, size, "figura #{label}", warnings)
  end
  warnings << "figura #{label}: sem texto alternativo (alt=)" if args !~ /\balt=/
  sourced = args =~ /\b(cite|source|own|ai)=/
  warnings << "figura #{label}: sem fonte (cite, source, own ou ai)" unless sourced
  if args =~ /\bsource=/ && args !~ /\b(license|own|ai)=/ && args !~ /source="Arquivo pessoal"/
    warnings << "figura #{label}: fonte de terceiros sem licença (license=)"
  end
  if args =~ /\bcite=/ && args !~ /\b(license|based_on|own|ai)=/
    warnings << "figura #{label}: figura de um estudo sem licença; confira a licença do estudo (Crossref)"
  end
end
nums = figs.map { |a| a[/\bn="(\d+)"/, 1] }.compact.map(&:to_i)
warnings << "figuras fora de ordem ou com número faltando: #{nums.join(', ')}" unless nums == (1..nums.size).to_a

# Citações e estudo do grupo
bib = File.read("_bibliography/references.bib", encoding: "utf-8")
keys = bib.scan(/^@\w+\{([^,\s]+),/).flatten
cited = body.scan(/\{%\s*cite\s+([^%]+?)\s*%\}/).flatten.flat_map(&:split) +
        body.scan(/\bcite="([^"]+)"/).flatten
cited.uniq.reject { |k| k.start_with?("-") }.each do |k|
  errors << "citação \"#{k}\" não está em _bibliography/references.bib" unless keys.include?(k)
end
entries = bib.split(/^(?=@)/).map { |e| [e[/\A@\w+\{([^,\s]+),/, 1], e] }.to_h
# Tags automáticas (_plugins/auto_tags.rb): nunca escritas à mão
Array(data["tags"]).each do |tag|
  next unless tag == "nossa-pesquisa" || tag.to_s.start_with?("autor-")
  errors << "remova a tag #{tag}: ela vem sozinha do #{tag == "nossa-pesquisa" ? "paper:" : "author:"}"
end
Array(data["paper"]).each do |k|
  next errors << "paper \"#{k}\" não está em _bibliography/references.bib" unless keys.include?(k.to_s)
  errors << "o estudo \"#{k}\" precisa de journal_full (nome completo da revista) em _bibliography/references.bib" unless entries[k.to_s].to_s =~ /^\s*journal_full\s*=/
  # A caixa do estudo mostra o primeiro nome por extenso ("por Ester S. Brust"):
  # avisa se os autores que ela mostra (o primeiro; os dois, se forem só dois)
  # estão só com iniciais ("Brust, E. S.")
  authors = entries[k.to_s].to_s[/^\s*author\s*=\s*["{](.*?)["}],?\s*\n\s*(?:\w+\s*=|\})/m, 1].to_s.gsub(/\s+/, " ").split(" and ")
  shown = authors.size == 2 ? authors : authors.first(1)
  shown.each do |name|
    given = name.split(",", 2)[1].to_s.strip
    next if given.empty?
    if given.split(/[\s.]+/).reject(&:empty?).all? { |w| w.gsub(/[{}\\'"`~^]/, "").size <= 1 }
      warnings << "o estudo \"#{k}\" tem \"#{name.strip}\" só com iniciais: a caixa do estudo mostra o primeiro nome por extenso; use o nome do Crossref (ex.: \"Brust, Ester Saraiva\")"
    end
  end
end
dups = bib.scan(/doi\s*=\s*["{]([^"}]+)["}]/i).flatten.map(&:downcase).tally.select { |_, n| n > 1 }.keys
warnings << "DOI repetido em references.bib: #{dups.join(', ')}" unless dups.empty?
if body =~ /\(([A-ZÀ-Ý]{2,}[^()]*\d{4})\)/ && body !~ /\{%\s*cite/
  warnings << "o texto parece ter citações escritas à mão; use {% cite chave %}"
end
body.scan(/\(([A-ZÀ-Ý][A-ZÀ-Ý' -]{2,}(?: et al\.)?,? \d{4}[a-z]?)\)/).flatten.uniq.each do |c|
  warnings << "citação escrita à mão: (#{c}); use {% cite chave %}"
end

# Restos do Google Docs e do formato antigo
leftovers = {
  /\\-/ => "hífen escapado (\\-)",
  /!\[\]\[image\d+\]|\[image\d+\]/ => "marcador de imagem do Google Docs ([imageN])",
  %r{google\.com/url\?q=} => "link com redirecionamento do Google",
  /\*\*\s+\*\*|\*\* \*\*/ => "negrito quebrado palavra por palavra",
  /\bBOX\b|\b[Bb]ox \d/ => "\"Box\" numerado: o box não tem número; use box_start.html com title",
  /class="alert/ => "caixa com alert do Bootstrap: use o box (box_start.html)",
  /docs\.google\.com/ => "link para um documento do Google Docs"
}
leftovers.each do |re, what|
  lines = body.each_line.with_index(1).select { |l, _| l =~ re }.map(&:last)
  warnings << "#{what} (linha#{lines.size > 1 ? 's' : ''} #{lines.first(5).join(', ')} do texto)" unless lines.empty?
end

# Travessão: hífen com espaço dos dois lados (ou no fim da linha) usado no
# lugar de " — ". Hífen colado a palavras ("faz-se"), marcadores de lista e
# o que está dentro de {% %}, {{ }} e `código` não contam.
dash_lines = body.each_line.with_index(1).select do |l, _|
  l.gsub(/\{%.*?%\}|\{\{.*?\}\}|`[^`]*`/, "") =~ /(?<=\S) -( (?=\S)|$)/
end.map(&:last)
unless dash_lines.empty?
  warnings << "hífen usado como travessão; use \" — \" (linha#{dash_lines.size > 1 ? 's' : ''} #{dash_lines.first(5).join(', ')} do texto)"
end

# Título e subtítulos separam duas partes com dois-pontos, não com travessão
warnings << "título com travessão; use dois-pontos para separar as partes" if title =~ /\s(?:—|–|-)\s/
heading_lines = body.each_line.with_index(1).select { |l, _| l =~ /\A#+ .*\s(?:—|–|-)\s/ }.map(&:last)
unless heading_lines.empty?
  warnings << "subtítulo com travessão; use dois-pontos (linha#{heading_lines.size > 1 ? 's' : ''} #{heading_lines.first(5).join(', ')} do texto)"
end

# Vocabulário: "artigo" é o texto do blog; trabalho publicado é "estudo"
body.each_line.with_index(1) do |line, i|
  next unless line =~ /\bartigos?\b[^.]{0,60}\b(publicad[oa]s?|revista|periódico|journal|DOI)\b/i ||
              line =~ /\b(publicou|publicaram|revista|periódico)\b[^.]{0,40}\bartigos?\b/i
  warnings << "linha #{i} do texto: \"artigo\" parece se referir a um trabalho publicado; no blog, use \"estudo\""
end

# Quadros e tabelas: número, link e fechamento
tables = body.scan(/table_start\.html([^%]*)%\}/).flatten.map do |args|
  kind = args[/\bkind="(quadro|tabela)"/, 1] || "tabela"
  n = args[/\bn="(\d+)"/, 1]
  "#{kind}#{n}" if n
end.compact
body.scan(/\]\(#((?:quadro|tabela)\d+)\)/).flatten.uniq.each do |id|
  errors << "link para ##{id}, mas não há #{id.sub(/\d+/, ' \\0').capitalize}" unless tables.include?(id)
end
errors << "#{body.scan(/table_start\.html/).size} table_start.html e #{body.scan(/table_end\.html/).size} table_end.html: cada quadro ou tabela precisa abrir e fechar" if body.scan(/table_start\.html/).size != body.scan(/table_end\.html/).size
warnings << "tabela em HTML (<table>): use table_start.html com uma tabela em Markdown" if body =~ /<table/

# Box: sem número e sem link (o texto não aponta para ele)
errors << "box_start.html com n=: o box não tem número; deixe só o title" if body =~ /box_start\.html[^%]*\bn="/
warnings << "link para um box (#box...): o box não tem endereço; tire o link" if body =~ /\]\(#box/
body.scan(/box_start\.html.*?box_end\.html/m).each do |box|
  warnings << "título (#...) dentro de um box: o box não tem subtítulos; use uma linha em negrito" if box =~ /^#+ /
end
opened = body.scan(/box_start\.html/).size
closed = body.scan(/box_end\.html/).size
errors << "#{opened} box_start.html e #{closed} box_end.html: cada box precisa abrir e fechar" if opened != closed

errors.each { |e| puts "ERRO: #{e}" }
warnings.each { |w| puts "AVISO: #{w}" }
puts "#{path}: #{errors.size} erro(s), #{warnings.size} aviso(s)"
exit(errors.empty? ? 0 : 1)
