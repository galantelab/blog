# Dados estruturados (JSON-LD) que o jekyll-seo-tag põe em cada página e que o
# Google lê:
# - a editora (publisher) é o blog (title em _config.yml); o jekyll-seo-tag
#   punha ali o nome do autor do artigo;
# - o autor ganha o endereço da página dele no blog (url) e os perfis de
#   _data/authors.yml (ORCID, Lattes, Google Acadêmico) em sameAs.
Jekyll::SeoTag::JSONLDDrop.prepend(Module.new do
  def publisher
    output = super
    output["name"] = page_drop.site_title if output
    output
  end

  def author
    hash = super
    id = page_drop.send(:page)["author"]
    return hash unless hash && id.is_a?(String)

    site = page_drop.send(:context).registers[:site]
    data = site.data.dig("authors", id) || {}
    # Da página 2 em diante, a paginação cria cópias da página do autor (autogen)
    author_page = site.pages.find { |p| p.data["author_id"] == id && !p.data["autogen"] }
    hash["url"] = page_drop.send(:filters).absolute_url(author_page.url.sub(%r!index\.html\z!, "")) if author_page
    profiles = data.values_at("orcid", "lattes", "scholar").compact
    hash["sameAs"] = profiles unless profiles.empty?
    hash
  end
end)
