# Tags automáticas dos posts, para as listas paginadas (jekyll-paginate-v2).
#
# Depois de ler os posts e antes de gerar as páginas, cada post ganha:
#   autor-<id>       o id do autor (author: no cabeçalho), para a página do
#                    autor (pages/autores/<id>.md, pagination: tag: autor-<id>)
#   nossa-pesquisa   se o post tem paper: (explica um estudo do grupo), para a
#                    página Nossa pesquisa
# Os autores não escrevem essas tags: elas saem do author: e do paper:. As tags
# não aparecem para o leitor; só dizem à paginação quais posts listar.
# As páginas automáticas por tag (autopages: tags, em _config.yml) ficam
# desligadas, senão cada tag ganharia uma página.

Jekyll::Hooks.register :site, :post_read do |site|
  site.posts.docs.each do |post|
    tags = Array(post.data["tags"]).dup
    author = post.data["author"]
    tags << "autor-#{author}" if author && !author.to_s.strip.empty?
    tags << "nossa-pesquisa" if post.data["paper"]
    post.data["tags"] = tags.uniq
  end
end
