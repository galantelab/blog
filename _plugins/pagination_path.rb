# As páginas da paginação (jekyll-paginate-v2) se chamam todas index.html, sem
# pasta. O Jekyll 4 guarda o template Liquid já lido pelo caminho da página,
# então a Nossa pesquisa saía com o conteúdo da página inicial. Aqui cada
# página da paginação fica com o caminho da página de origem.
Jekyll::PaginateV2::Generator::PaginationPage.prepend(Module.new do
  def initialize(page_to_copy, *args)
    super
    @relative_path = page_to_copy.relative_path
  end
end)
