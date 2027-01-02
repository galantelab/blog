# Guia do autor do blog Galanteslab

Este guia reúne tudo o que você precisa para escrever um artigo para o blog:
do título à capa, das figuras às referências. Você escreve no **Google Docs**,
como faria com qualquer texto; não precisa saber Markdown nem mexer no código
do site. Os editores convertem o seu documento em uma página do blog com uma
ferramenta própria, que também confere licenças, figuras e referências. Para
que a conversão saia certa, siga as recomendações da
[seção 1.1](#11-como-preparar-o-documento).

## Sumário

1. [Como funciona](#1-como-funciona)
2. [Antes de escrever](#2-antes-de-escrever)
3. [Título, descrição e endereço](#3-título-descrição-e-endereço)
4. [Temas](#4-temas)
5. [Artigo sobre um estudo do grupo](#5-artigo-sobre-um-estudo-do-grupo)
6. [O texto](#6-o-texto)
7. [Citações e referências](#7-citações-e-referências)
8. [Figuras, quadros e tabelas](#8-figuras-quadros-e-tabelas)
9. [Capa](#9-capa)
10. [Seu perfil de autor](#10-seu-perfil-de-autor)
11. [Checklist antes de enviar](#11-checklist-antes-de-enviar)
12. [Apêndice: para quem publica](#12-apêndice-para-quem-publica)

## 1. Como funciona

1. Escreva o artigo no Google Docs, seguindo a
   [seção 1.1](#11-como-preparar-o-documento).
2. Coloque a capa no topo do documento e cada figura, quadro ou tabela no
   lugar onde ele entra no texto, com a legenda (veja as seções 8 e 9).
3. Compartilhe o documento com os editores (acesso de edição ou de
   comentário) e envie também os **arquivos originais** da capa e das
   figuras: o Google Docs reduz a qualidade das imagens que ficam dentro do
   documento.
4. Os editores convertem o documento. A conversão corrige a formatação, erros
   de gramática e de digitação e repetições (por exemplo, dizer no começo que o
   estudo é do grupo, o que a caixa do estudo já informa). Ela não reescreve o
   seu texto: toda mudança fica listada, e dúvidas sobre o conteúdo voltam para
   você como perguntas.
5. Você revisa a página antes da publicação.

O blog é uma publicação eletrônica de divulgação científica em fluxo contínuo:
cada artigo sai assim que fica pronto, sem datas fixas.

### 1.1 Como preparar o documento

O documento segue esta ordem:

1. **A capa**, como primeira imagem.
2. **O título**, na primeira linha de texto, com o estilo "Título".
3. **As informações para os editores**, logo abaixo do título, uma por linha,
   começando pelo nome do campo:

   ```text
   Autor: Filipe F. dos Santos
   Temas: Doenças genéticas, Genômica, Bioinformática
   Tema novo (opcional): Tireoide — Desenvolvimento e doenças da glândula tireoide.
   Estudo do grupo (DOI): 10.1016/j.mce.2026.112923
   Capa: feita com o Gemini
   Descrição (opcional): Uma ou duas frases, de 140 a 170 caracteres.
   Endereço (opcional): genes-do-hipotireoidismo-congenito
   ```

   Essas linhas não aparecem no blog: elas viram o cabeçalho da página.
4. **O texto**, com as figuras e os boxes nos seus lugares.
5. **As referências**, sob um título "Referências", com o DOI de cada uma.

Para a conversão sair certa:

- **Use os estilos do Google Docs** (menu Formatar > Estilos de parágrafo):
  "Título" para o título, "Título 2" para as seções, "Título 3" para as
  subseções. Não faça subtítulos só aumentando ou negritando a letra.
- **Use as listas do Google Docs** (marcadores ou numeração), em vez de
  digitar "-" ou "1." no começo da linha.
- **Figuras:** insira a imagem no texto (Inserir > Imagem), com a legenda logo
  abaixo, começando por "Figura 1:". Não use caixas de texto, desenhos
  (Inserir > Desenho) nem imagens lado a lado; se precisar de várias imagens
  juntas, monte uma só. Os editores escolhem onde a figura aparece (na
  coluna, mais larga ou ao lado do texto); se você tiver uma preferência,
  diga num comentário (seção 8.1).
- **Quadros e tabelas:** use as tabelas do Google Docs, não uma imagem de
  tabela, com a legenda acima, começando por "Tabela 1:" ou "Quadro 1:", e a
  fonte abaixo (seção 8.2).
- **Cores:** só duas têm significado. Realce **amarelo** marca uma frase
  importante; realce **azul-claro** marca um box (seção 6). Não use outras
  cores de texto ou de fundo.
- **Comentários** do Google Docs são bem-vindos para conversar com os
  editores: eles não vão para o blog.
- **Não use** colunas, notas de rodapé, quebras de página nem fontes
  diferentes: o blog tem um visual único, e elas se perdem na conversão.

### 1.2 Um exemplo completo

Para ver tudo junto, aqui está o documento de um artigo de brincadeira: o
artigo, o estudo e o gene não existem, e o ET de Varginha e o ET Bilu são
personagens do folclore brasileiro. Ele aparece como no Google Docs; as notas
em vermelho explicam o que foi feito e não fazem parte do documento.

<style>
.gdoc { border: 1px solid #dadce0; box-shadow: 0 1px 4px rgba(0,0,0,.15); background: #fff; padding: 22pt 30pt; margin: 8pt 0; font: 10.5pt/1.45 Arial, 'Liberation Sans', sans-serif; color: #000; break-inside: auto; }
.gdoc p { margin: 0 0 7pt; }
h3[id="12-um-exemplo-completo"] { break-before: page; }
.gdoc .gd-title { font-size: 22pt; line-height: 1.2; margin: 6pt 0 4pt; }
.gdoc .gd-h2 { font-size: 15pt; margin: 14pt 0 6pt; }
.gdoc .gd-meta { margin: 0; }
.gdoc .gd-img { border: 1.5px dashed #9aa0a6; background: #f1f3f4; color: #5f6368; text-align: center; padding: 18pt 0; margin: 8pt 0 4pt; }
.gdoc .gd-img.cover { padding: 38pt 0; }
.gdoc .gd-yellow { background: #fff2cc; }
.gdoc .gd-blue { background: #c9daf8; padding: 6pt 8pt; margin: 8pt 0; }
.gdoc .gd-blue p { margin: 0 0 4pt; }
.gdoc .gd-table { border-collapse: collapse; margin: 4pt 0 6pt; }
.gdoc .gd-table th, .gdoc .gd-table td { border: 1px solid #9aa0a6; padding: 2pt 6pt; text-align: left; font-weight: normal; }
.gdoc .gd-note { font: italic 8.5pt/1.3 'Noto Sans', sans-serif; color: #b3261e; margin: -2pt 0 8pt; }
</style>
<div class="gdoc">
<div class="gd-img cover">[imagem da capa: ilustração horizontal, em 16:9]</div>
<p class="gd-title">Gene XXX presente no DNA do ET de Varginha é detectado no genoma do ET Bilu</p>
<p class="gd-note">↑ estilo "Título"</p>
<p class="gd-meta">Autor: Thiago L. A. Miller</p>
<p class="gd-meta">Temas: Genômica, Bioinformática, Evolução</p>
<p class="gd-meta">Estudo do grupo (DOI): 10.0000/exemplo.2026.001</p>
<p class="gd-meta">Capa: feita com o Gemini</p>
<p class="gd-meta">Descrição (opcional): Uma análise de genomas extraterrestres encontrou o mesmo gene em dois visitantes famosos do Brasil e sugere que eles descendem de um ancestral comum.</p>
<p>Endereço (opcional): gene-xxx-dos-ets</p>
<p class="gd-note">↑ linhas para os editores, em texto normal</p>
<p class="gd-h2">Busque conhecimento</p>
<p class="gd-note">↑ estilo "Título 2"</p>
<p>Em 1996, moradores de Varginha (MG) contaram ter visto uma criatura de pele marrom e olhos vermelhos. Anos depois, o ET Bilu ficou famoso ao pedir que a humanidade "busque conhecimento". Nosso grupo, em parceria com a NASA, sequenciou amostras atribuídas aos dois (Bilu et al., 2026). <span class="gd-yellow">Os dois genomas têm o mesmo gene, que chamamos de <i>XXX</i>.</span></p>
<p class="gd-note">↑ realce amarelo: uma frase importante</p>
<div class="gd-img">[imagem da Figura 1]</div>
<p>Figura 1: Árvore evolutiva com o ET de Varginha e o ET Bilu no mesmo ramo, longe dos humanos. Fonte: elaboração própria.</p>
<div class="gd-blue">
<p>Box: O que é um gene ortólogo?</p>
<p>Genes ortólogos são versões de um mesmo gene em espécies diferentes, herdadas de um ancestral comum.</p>
</div>
<p class="gd-note">↑ realce azul-claro em todo o box, do título ao fim</p>
<p>Tabela 1: Genomas dos dois ETs.</p>
<table class="gd-table"><tr><th>Genoma</th><th>Tamanho (bilhões de pares de bases)</th><th>Genes</th></tr><tr><td>ET de Varginha</td><td>2,8</td><td>19.400</td></tr><tr><td>ET Bilu</td><td>2,9</td><td>19.850</td></tr></table>
<p>Fonte: Bilu et al. (2026, tab. 1).</p>
<p class="gd-note">↑ tabela do Google Docs: legenda acima, fonte abaixo</p>
<p class="gd-h2">Referências</p>
<p>Bilu, E. T. et al. Shared XXX gene in two extraterrestrial genomes. Journal of Imaginary Genomics, 2026. DOI: 10.0000/exemplo.2026.001</p>
</div>

Na conversão:

- **A capa** vira a imagem do topo e dos cartões, com o crédito "Gemini".
- **O título** vira o título da página.
- **As linhas para os editores** viram o cabeçalho da página e somem do
  texto: "Autor" liga o artigo ao seu perfil; os temas aparecem no topo e
  escolhem os "Artigos relacionados"; a descrição vai para os cartões e as
  prévias de links; o endereço vira
  `blog.galanteslab.com.br/gene-xxx-dos-ets/`.
- **O DOI do estudo do grupo** acrescenta a caixa "Este artigo explica um
  estudo do nosso grupo". Por isso a conversão pode sugerir encurtar "Nosso
  grupo, em parceria com a NASA, sequenciou...", que repete o que a caixa
  já diz.
- **(Bilu et al., 2026)** vira uma citação com link para a referência
  completa, no padrão da ABNT, gerada a partir do DOI.
- **A frase em amarelo** aparece realçada; **o bloco em azul-claro** vira um
  box, com o título em negrito; **a Figura 1** ganha a legenda e o crédito
  "Elaboração própria"; os editores escolhem a posição dela pelas regras da
  seção 8.1 (uma árvore com rótulos fica na coluna ou mais larga).
- **A Tabela 1** traz números, por isso é uma tabela e não um quadro (seção
  8.2): fica só com os traços de cima, do cabeçalho e de baixo, com a
  legenda acima e a fonte abaixo.

## 2. Antes de escrever

- **Para quem:** estudantes, professores, pacientes e qualquer pessoa curiosa.
  Escreva para alguém inteligente que não é da área.
- **Tom:** claro e direto. Explique os termos técnicos na primeira vez que
  aparecerem, de preferência com um exemplo ou uma comparação.
- **Vocabulário do blog:** "artigo" é sempre o texto do blog; um trabalho
  científico publicado em revista é um **"estudo"** (por exemplo, "o estudo
  publicado na *Nature*").
- **Maiúsculas:** títulos e subtítulos só com a primeira letra maiúscula,
  além de nomes próprios e siglas ("O genoma completo de uma ave canora").
- **Licença:** todo o conteúdo do blog, incluindo as figuras feitas pelos
  autores, é publicado sob a licença
  [Creative Commons Atribuição 4.0 (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/deed.pt_BR).
  Qualquer pessoa pode republicar o artigo, desde que dê o crédito.

## 3. Título, descrição e endereço

**Título:** curto e concreto, dizendo do que o artigo trata. Pode ser uma
pergunta. Para separar duas partes, use dois-pontos, e não travessão ("Chumbo,
cérebro e evolução: como a exposição…"). No Google Docs, escreva-o na
primeira linha de texto, com o estilo "Título".

A descrição e o endereço curto são opcionais: se você não enviar, os editores
sugerem os dois e você aprova.

**Descrição:** 1 ou 2 frases, com cerca de 140 a 170 caracteres, dizendo o que
o leitor vai aprender. Ela aparece nos cartões do blog, nas prévias de links
(WhatsApp, redes sociais), nos buscadores e no feed. Exemplo:

> Publicamos o primeiro genoma completo, de ponta a ponta, de uma ave canora,
> o diamante-mandarim, revelando milhares de genes antes invisíveis e novas
> retrocópias.

**Endereço curto:** o nome do artigo no endereço da página. São de 2 a 5
palavras, em minúsculas, sem acentos e separadas por hífens. Exemplo:
`genoma-de-uma-ave-canora`, que vira
`blog.galanteslab.com.br/genoma-de-uma-ave-canora/`. **Ele não muda depois
de publicado**, porque links compartilhados e citações apontam para ele.

## 4. Temas

Escolha de **1 a 5 temas** da lista aprovada, escritos exatamente como nela.
Os temas organizam o blog e escolhem os "Artigos relacionados" no fim de
cada artigo. A lista oficial, com a descrição de cada tema, está na página
[Temas](https://blog.galanteslab.com.br/temas/) do blog. Em dezembro
de 2026 ela tinha:

Câncer · Elementos transponíveis · LINE-1 · Retrovírus endógenos · Retrocópia ·
Evolução · Genômica · Bioinformática · Medicina de precisão · Doenças
genéticas · Splicing alternativo · Neurociência · Inteligência artificial ·
História da ciência · Mulheres na ciência · Divulgação científica · Carreira

**Sugerir um tema novo:** se nenhum tema serve, sugira um nas informações
para os editores (seção 1.1), com o nome e uma descrição de uma frase. Um tema novo entra na lista quando servir
para pelo menos 2 artigos (ou houver outro previsto) e não se sobrepuser a um
tema existente. Evite temas amplos demais ("Ciência", "DNA") e nomes de um só
gene: eles ficam no texto e na busca.

## 5. Artigo sobre um estudo do grupo

Se o artigo explica um estudo publicado pelo nosso grupo, informe o **DOI**
desse estudo nas informações para os editores (seção 1.1). O artigo ganha então a caixa "Este artigo explica um
estudo do nosso grupo", com o link para a revista, e passa a aparecer na
página [Nossa pesquisa](https://blog.galanteslab.com.br/nossa-pesquisa/).
Não é preciso colocar no texto um link para o estudo completo.

## 6. O texto

- **Abertura:** comece pelo que interessa ao leitor: uma pergunta, um fato
  surpreendente, uma situação do dia a dia.
- **Subtítulos:** divida o texto em seções com subtítulos curtos. Eles viram
  o índice do artigo. No Google Docs, use os estilos "Título 2" para as seções
  e "Título 3" para as subseções, em vez de só aumentar ou negritar a letra.
  Como no título, use dois-pontos para separar duas partes, e não travessão.
- **Parágrafos curtos:** de 3 a 5 frases.
- **Travessão:** use o travessão (—) com um espaço de cada lado ("o chumbo —
  um metal tóxico — afeta o cérebro"). Se escrever um hífen com espaços
  ("o chumbo - um metal tóxico - afeta"), tudo bem: o editor troca. O hífen
  das palavras ("faz-se", "estudá-las", "guarda-chuva") não muda.
- **Destaques:** use *itálico* para nomes científicos (*Homo sapiens*) e
  termos estrangeiros, e **negrito** com moderação, para ideias-chave. Para
  marcar uma frase importante como se fosse com marca-texto, use o realce
  **amarelo** do Google Docs: ela aparece realçada no blog.
- **Box:** uma explicação à parte, que o leitor pode pular sem perder o
  fio do texto (por exemplo, "O que são organoides cerebrais?"). No Google
  Docs, comece com uma linha "Box: título do box" e realce o bloco inteiro em
  **azul-claro**. Coloque-o logo depois do trecho que ele complementa. O box
  é curto e trata de um só assunto: se precisar separar partes, use uma linha
  em negrito; se precisar de seções com subtítulos, o assunto merece uma
  seção do artigo. O box não tem número, e o texto não precisa apontar para
  ele. No blog, ele aparece em uma caixa cinza, com o título em negrito. Um
  box curto (até umas 60 palavras) pode ficar ao lado do texto, no
  computador (seção 8.1). Box, quadro e tabela são coisas diferentes: veja a
  seção 8.2.
- **Links:** escreva o link sobre as palavras que o descrevem ("veja a
  [página do projeto](https://...)"), não "clique aqui".
- **Tamanho:** a maioria dos artigos do blog leva de 3 a 10 minutos de
  leitura (cerca de 600 a 2.000 palavras). Textos mais longos são possíveis,
  desde que bem divididos em seções.

## 7. Citações e referências

**No texto**, cite assim: (Sobrenome, ano) para um autor, (Sobrenome e
Sobrenome, ano) para dois e (Sobrenome et al., ano) para três ou mais.

**No fim do documento**, liste as referências com o **DOI** de cada uma.
Quem publica gera a referência completa, no padrão da ABNT, a partir do DOI.
Para obras sem DOI (livros, sites), informe autor, título, ano, editora ou
endereço.

Prefira estudos revisados por pares e fontes originais. Toda afirmação
importante deve ter uma referência.

## 8. Figuras, quadros e tabelas

Coloque cada figura no documento, no lugar onde ela entra, com a legenda
logo abaixo, começando por "Figura 1:", "Figura 2:"... Na última frase da
legenda, escreva a fonte ("Fonte: ..."). Cada figura precisa de cinco
informações:

1. **Arquivo:** o original, na maior resolução que você tiver (PNG para
   gráficos e esquemas; JPG para fotos e ilustrações). Numere as figuras na
   ordem em que aparecem no texto.
2. **Legenda:** o que a figura mostra, em 1 a 3 frases.
3. **Texto alternativo:** a descrição da imagem para quem não pode vê-la (por
   exemplo, quem usa leitor de tela). Diga o que ela mostra, não o que
   significa.
4. **Fonte:** de onde vem a figura (veja abaixo).
5. **Licença:** para figuras de terceiros.

**De onde a figura pode vir:**

- **Feita por você:** "Elaboração própria". Ela será publicada sob CC BY 4.0,
  como o resto do blog.
- **Feita com ajuda de inteligência artificial:** informe todas as
  ferramentas, pelo nome do produto (ChatGPT, Claude, Gemini; não "DALL·E" ou
  "Nano Banana"). Elas aparecem em ordem alfabética: "Elaboração própria com
  auxílio de inteligência artificial (ChatGPT, Gemini)".
- **Baseada na figura de um estudo:** informe o estudo e o número da figura,
  e se você a adaptou ou a redesenhou.
- **De terceiros:** só com licença que permita a republicação. Prefira
  domínio público, CC0 ou CC BY; CC BY-SA também serve. **Evite** licenças NC
  (não comercial) e ND (sem derivações): elas impedem a republicação livre. O
  Wikimedia Commons é uma boa fonte: informe o autor, o link da página do
  arquivo e a licença que aparece lá.
- **Nunca use:** imagens encontradas em buscadores sem licença clara, fotos
  de bancos pagos (iStock, Shutterstock), fotos de imprensa ou capturas de
  tela de sites de terceiros.

### 8.1 Onde a figura aparece

No computador, o artigo tem uma coluna de texto com espaço livre dos dois
lados, e a figura pode ocupar esse espaço, como numa revista. Há cinco
posições:

![Cinco esquemas de página: figura centralizada na coluna de texto; figura mais larga que o texto; figura da largura da página; figura à esquerda com o texto à direita; figura à direita com o texto à esquerda](imagens/posicoes-das-figuras.svg)

- **Na coluna** (o padrão): centralizada, na largura do texto ou menor. Serve
  para a maioria das figuras.
- **Larga:** mais larga que o texto. Para gráficos e esquemas com detalhes.
- **Página inteira:** da largura da página. Para imagens panorâmicas e
  esquemas grandes, com muitos rótulos.
- **Ao lado, à esquerda ou à direita:** a figura fica ao lado, e o texto
  corre em volta. Para fotos e figuras em formato retrato, quase quadradas
  ou pequenas. Ela ocupa a coluna lateral e cerca de um quarto do texto, e
  esse tamanho é sempre o mesmo, para o blog ter um visual único.

A regra prática: **figura em pé, quase quadrada ou pequena vai ao lado;
figura deitada, gráfico ou esquema com rótulos pequenos vai na coluna, larga
ou em página inteira.** Um esquema com rótulos pequenos não vai ao lado:
ficaria difícil de ler.

Para a figura ao lado:

- Coloque-a logo depois do subtítulo da seção ou logo antes do parágrafo que
  ela acompanha, nunca logo antes de um subtítulo: uma seção nova sempre
  começa abaixo da figura.
- Deixe texto suficiente para correr ao lado dela, de preferência dois
  parágrafos ou mais.

No texto, escreva "veja a Figura 1", e não "a figura abaixo" ou "ao lado": a
posição muda com o tamanho da tela. No celular e em telas menores, todas as
figuras ficam na coluna de texto, uma abaixo da outra.

Os editores escolhem a posição de cada figura seguindo estas regras. Se você
tiver uma preferência, diga num comentário do Google Docs, junto da figura.
Exemplos no blog:
[página inteira](https://blog.galanteslab.com.br/genes-do-hipotireoidismo-congenito/#fig3)
e [larga](https://blog.galanteslab.com.br/genes-do-hipotireoidismo-congenito/#fig1)
no artigo sobre hipotireoidismo congênito; ao lado, nos artigos sobre
[retrocópias e microRNAs](https://blog.galanteslab.com.br/retrocopias-e-micrornas/#fig1)
e sobre [intercâmbio acadêmico](https://blog.galanteslab.com.br/intercambio-academico/#fig3).

### 8.2 Quadros, tabelas e boxes

O blog segue a ABNT e separa três tipos de conteúdo à parte do texto, como
mostra o quadro a seguir (ele mesmo um quadro):

| | Tabela | Quadro | Box |
|---|---|---|---|
| O que traz | Números: dados, resultados, contagens | Textos e rótulos: comparações, etapas, definições | Uma explicação que o leitor pode pular sem perder o fio |
| Aparência | Só os traços de cima, do cabeçalho e de baixo | Linhas em todos os lados | Caixa cinza, com um título em negrito |
| Número, legenda e fonte | Sim: "Tabela 1", legenda acima, fonte abaixo | Sim: "Quadro 1", legenda acima, fonte abaixo | Não: só um título, opcional |
| No Google Docs | Tabela do Google Docs | Tabela do Google Docs | Linha "Box: título" e realce azul-claro (seção 6) |
| Posição | Na coluna ou larga | Na coluna ou largo | Na coluna ou ao lado, se for curto |

Tabelas e quadros têm numeração própria (Tabela 1, Tabela 2...; Quadro 1,
Quadro 2...), separada da das figuras. Escreva a legenda acima, começando por
"Tabela 1:" ou "Quadro 1:", e a fonte abaixo ("Fonte: ..."), como nas
figuras; uma nota ("Nota: ...") pode vir depois da fonte. No texto, cite-os:
"veja a Tabela 1". Não use cores nem negrito para destacar colunas: o blog dá
o visual.

Um quadro ou uma tabela com muitas colunas pode ficar **largo**, mais largo
que o texto, no computador; no celular, ele rola para o lado. Quadros e
tabelas nunca ficam ao lado do texto. Exemplo no blog: o
[Quadro 1 do artigo sobre intercâmbio acadêmico](https://blog.galanteslab.com.br/intercambio-academico/#quadro1).

## 9. Capa

Todo artigo tem uma imagem de capa. Ela aparece no topo do artigo, nos
cartões da página inicial, no fim dos outros artigos e nas prévias de links.

### 9.1 O formato em resumo

- **Tamanho final:** 1460 × 766 px (proporção de cerca de 1,91 : 1, um
  retângulo bem horizontal). O blog mostra a capa com até 730 px de largura;
  o dobro a deixa nítida em telas de alta densidade e nas prévias de links.
  Se a imagem for menor, os editores a ampliam.
- **Formato aceito na geração:** 16:9 (por exemplo, 1344 × 756, 1792 × 1024
  ou 1920 × 1080). Ele é ajustado com um corte leve em cima e embaixo.
- **Arquivo:** JPG para ilustrações e fotos; PNG para imagens com muito texto
  ou cores chapadas.
- **O que enviar:** sempre o arquivo original, na maior resolução que você
  tiver, nunca uma versão já reduzida, recortada ou com bordas.

### 9.2 Composição: pense na zona segura

A capa sempre passa por algum ajuste de corte. Para que nada importante se
perca, mantenha o essencial no centro da imagem e deixe as bordas com fundo,
céu, textura ou cenário que possa ser sacrificado.

![Zona segura da capa: um retângulo de 1460 × 766 px com a margem externa, que pode ser cortada, e a zona segura no centro, para rostos, título e elemento principal](imagens/zona-segura.svg)

Deixe cerca de 8% de folga nas laterais e 10% em cima e embaixo.

- **Rostos e cabeças** não devem encostar na borda superior.
- **Título ou texto** dentro da imagem: centralizado e longe das bordas.
- **Personagens nas laterais** devem aparecer inteiros, não cortados ao meio.
- **Fundo contínuo** (céu, paisagem, parede, textura) é o melhor amigo de uma
  capa: ele absorve cortes sem prejuízo.

### 9.3 O que evitar

- **Imagens quadradas ou verticais** (formato de post de Instagram ou de
  celular): obrigam a preencher as laterais com faixas ou desfoque, e o
  resultado fica pobre.
- **Bordas, molduras ou faixas desfocadas** já aplicadas na imagem.
- **Excesso de texto.** Se houver texto, revise ortografia e acentos (ã, ç,
  é…): IAs costumam errar letras.
- **Logotipos e nomes de marcas ou revistas** (Nature, Science, Cell etc.): a
  IA os reproduz deformados, e há questões de direito de uso.
- **Fotos de terceiros** sem licença de uso. Prefira imagens próprias, de
  bancos gratuitos ou geradas por IA.
- **Detalhes minúsculos:** na listagem do blog a capa aparece pequena, e eles
  somem.

### 9.4 Como pedir a imagem a uma IA (Gemini, ChatGPT)

**Defina a proporção antes de tudo.** No Gemini (Nano Banana), peça
explicitamente "proporção 16:9" ou "aspect ratio 16:9"; se vier quadrada,
repita o pedido em uma nova conversa. No ChatGPT (DALL·E), peça o formato
paisagem, horizontal (1792 × 1024).

**Escreva o prompt em inglês** quando possível: os modelos costumam seguir
melhor. Se a imagem tiver texto em português, escreva o texto exato entre
aspas e mencione os acentos.

**Estruture o prompt nesta ordem:**

- **Formato e estilo:** "Wide 16:9 illustration in a flat mid-century poster
  style…"
- **Assunto principal:** quem ou o quê, fazendo o quê.
- **Cenário e fundo:** o que ocupa as laterais.
- **Paleta e clima:** cores, luz, atmosfera.
- **Composição:** a frase da zona segura (abaixo).
- **Restrições:** "No text, no logos", ou o texto exato desejado.

**Frase da zona segura:** inclua sempre no final do prompt.

```text
Keep the main subject centered, with all important elements in the
central horizontal band. Leave background space near the top, bottom
and side edges so the image can be cropped slightly. No borders.
```

**Modelo de prompt** (copie e adapte):

```text
Wide 16:9 [STYLE: e.g. comic book / watercolor / manga / surrealist painting]
illustration. [MAIN SUBJECT: who/what, doing what]. In the background,
[SETTING that extends to the left and right edges]. Color palette:
[COLORS], [MOOD] atmosphere. Keep the main subject centered, with all
important elements in the central horizontal band. Leave background
space near the top, bottom and side edges so the image can be cropped
slightly. No borders. [No text, no logos. | Text exactly: "..."]
```

### 9.5 Já tem uma imagem fora do formato?

Se a imagem for quadrada, vertical ou tiver bordas, não descarte: o Gemini
consegue **estendê-la**. Envie a imagem e peça:

```text
Extend this image outward to a wide 16:9 landscape, continuing the scene
on the left and right in exactly the same style, colors and lighting.
Keep the existing content unchanged. Preserve all text exactly as it is.
```

Para corrigir cores (por exemplo, tons alaranjados ou amarelados demais),
peça: "Color-correct this image, remove the orange/yellow cast, keep
everything else the same".

### 9.6 Exemplo de capa bem resolvida

![Capa do artigo "A navalha e o labirinto": uma torre com um relógio e engrenagens à esquerda e um rosto fragmentado à direita, sobre um deserto com o céu ao fundo](../assets/images/posts/a-navalha-e-o-labirinto/cover.jpg)

Imagem gerada em 16:9 e ajustada para 1460 × 766 sem perder nada importante:
elementos principais no centro, fundo contínuo nas bordas.

### 9.7 Crédito da capa

Coloque a capa no topo do documento, antes do título, e envie também o arquivo
original. Informe como ela foi feita na linha "Capa:" das informações para
os editores (seção 1.1): por você, com ajuda de IA (diga quais ferramentas)
ou de terceiros (autor, link e licença). Sem essa
informação, a capa não pode ser publicada. Os editores fazem o ajuste final
para 1460 × 766.

O crédito de IA vale para a ferramenta que criou ou mudou o que a imagem
mostra: gerou, redesenhou, recoloriu, traduziu os rótulos ou estendeu a cena.
Ampliar, reduzir, recortar ou comprimir a imagem não entra no crédito, mesmo
quando feito com IA, porque a imagem continua a mesma.

### 9.8 Checklist da capa

- [ ] Formato horizontal (16:9 ou mais largo), sem bordas nem faixas.
- [ ] Elemento principal e rostos dentro da zona segura.
- [ ] Mãos, rostos e objetos sem deformações (revise com zoom).
- [ ] Texto, se houver, revisado: ortografia e acentos.
- [ ] Sem logotipos ou nomes de revistas ou marcas deformados.
- [ ] Cores naturais, sem dominante alaranjada ou esverdeada.
- [ ] Arquivo original, na maior resolução disponível.
- [ ] Crédito informado (própria, IA com as ferramentas, ou terceiros com a
  licença).

## 10. Seu perfil de autor

No primeiro artigo, envie também:

- **Nome completo** e o nome como deve aparecer no blog (por exemplo,
  "Pedro A. F. Galante").
- **Nome para citação** (por exemplo, "Galante, Pedro A. F.").
- **Descrição:** quem você é e por que o leitor pode confiar no que você
  escreve: formação, cargo, instituição e área de pesquisa, em poucas frases.
- **Foto:** de rosto, quadrada ou fácil de recortar em quadrado, com boa
  resolução.
- **Links:** ORCID, Currículo Lattes e Google Acadêmico, se tiver.

## 11. Checklist antes de enviar

- [ ] Capa como primeira imagem; título na linha seguinte, com o estilo
  "Título".
- [ ] Informações para os editores abaixo do título: autor, temas (de 1 a 5),
  DOI do estudo do grupo (se houver) e como a capa foi feita.
- [ ] Subtítulos com os estilos "Título 2" e "Título 3"; termos técnicos
  explicados.
- [ ] Toda citação no texto está na lista de referências, com DOI.
- [ ] Cada figura no lugar certo, com legenda, fonte e, se for de terceiros,
  licença; no texto, "a Figura 1", e não "a figura abaixo".
- [ ] Quadros e tabelas como tabelas do Google Docs, com legenda acima e
  fonte abaixo; boxes com a linha "Box: título" e o realce azul-claro.
- [ ] Capa no topo do documento, no formato certo, com o crédito.
- [ ] Arquivos originais da capa e das figuras enviados.
- [ ] Documento compartilhado com os editores.
- [ ] Perfil de autor (só no primeiro artigo).

## 12. Apêndice: para quem publica

Esta parte é para os editores, que convertem o documento em uma página do
blog.

**Com o Claude Code** (o caminho normal), na pasta do blog:

```text
/import-article <link do Google Docs ou arquivo .zip exportado>
```

A ferramenta (`.claude/skills/import-article/`) cria um ramo com o post,
copia as imagens para `assets/images/posts/<endereço>/`, gera as referências
a partir dos DOIs, confere licenças e autoria no Crossref, monta as figuras e
os boxes e entrega um relatório: erros, avisos, sugestões (descrição,
endereço, temas), cada mudança no texto (antes e depois) e perguntas para o
autor, prontas para encaminhar. Ela não faz commit nem publica: o editor
revisa e decide. As regras que ela segue estão em `SKILL.md`, na mesma pasta.

O .zip vem do Google Docs em Arquivo > Fazer download > Página da Web (.html,
compactado). Substitua as imagens pelos originais que o autor enviou e
ajuste a capa para 1460 × 766: recorte na proporção 1,91 : 1 e, se ficar
menor, amplie com o Real-ESRGAN (modelo padrão, `RealESRGAN_x4plus`; o
modelo para anime alisa texturas) antes do script abaixo.

**À mão**, se precisar:

- **Arquivo do post:** `_posts/AAAA-MM-DD-<endereço>.md`, com a data de
  publicação e o endereço curto.
- **Cabeçalho:**

  ```yaml
  ---
  layout: post
  title: "O genoma completo de uma ave canora"
  description: >-
    Publicamos o primeiro genoma completo, de ponta a ponta, de uma ave
    canora, o diamante-mandarim, revelando milhares de genes antes
    invisíveis e novas retrocópias.
  author: lcoliveira
  categories: [ "Genômica", "Retrocópia", "Evolução" ]
  paper: formenti2026
  image: assets/images/posts/genoma-de-uma-ave-canora/cover.jpg
  image_ai: [ "Claude" ]
  ---
  ```

  `author` é o identificador em `_data/authors.yml`; `categories`, os temas
  de `_data/topics.yml`; `paper`, a chave do estudo do grupo em
  `_bibliography/references.bib`, que põe o artigo na página Nossa pesquisa
  (a tag `nossa-pesquisa`, que a paginação usa, vem sozinha do `paper:`, pelo
  plugin `_plugins/auto_tags.rb`; não escreva tags à mão). Crédito da capa: `image_own: true`,
  `image_ai: [ ... ]` ou `image_source` com `image_license`.
- **Estudo do grupo no .bib:** além da revista abreviada (`journal`), a
  entrada leva `journal_full`, o nome completo da revista (o `container-title`
  do Crossref). A caixa do topo do artigo e a página Nossa pesquisa mostram o
  estudo em palavras simples a partir do .bib: título, "por Ester S. Brust e
  colaboradores, publicado na revista … em 2027" e o link do DOI. Por isso os
  autores vão com o primeiro nome por extenso, como o Crossref os dá
  (`Brust, Ester Saraiva`, e não `Brust, E. S.`).
- **Imagens:** a capa como `cover.jpg` (1460 × 766) e as figuras como
  `fig-1.png`, `fig-2.png`… na ordem do texto, todas em
  `assets/images/posts/<endereço>/`. Passe todas por
  `python3 -I .claude/skills/import-article/scripts/optimize_image.py <arquivos>`:
  ele tira os dados da câmera, reduz JPG mais largo que 1460 px e deixa cada
  imagem com até uns 300 KB (as regras estão no começo do script).
- **Figuras:** `{% include figure.html %}`, com as opções explicadas no
  começo de `_includes/figure.html`. A posição é a opção `layout`: `wide`
  (larga), `full` (página inteira), `left` ou `right` (ao lado); sem ela, a
  figura fica na coluna (com `width` para ficar menor).
- **Box:** `{% include box_start.html title="..." %}` … `{% include
  box_end.html %}`, explicados no começo de `_includes/box_start.html`. Um
  box curto aceita `layout="left"` ou `layout="right"`.
- **Quadros e tabelas:** `{% include table_start.html kind="tabela" n="1"
  title="..." %}`, a tabela em Markdown e `{% include table_end.html %}`,
  explicados no começo de `_includes/table_start.html`. Aceitam
  `layout="wide"`.
- **Citações:** `{% cite chave %}`, com a entrada em
  `_bibliography/references.bib` (gerada do DOI com `curl -LH "Accept:
  application/x-bibtex" https://doi.org/<DOI>`).
- **Perguntas dos leitores:** em `_data/questions.yml` (instruções no começo
  do arquivo).
- **Correção depois de publicar:** se ela muda algo que importa ao leitor
  (uma citação, um número, uma figura, um fato), acrescente ao cabeçalho
  `last_modified_at: AAAA-MM-DD`, com a data da correção. O artigo passa a
  mostrar "(atualizado em …)" ao lado da data, e o feed, o sitemap e os dados
  para buscadores avisam da mudança. Erros de digitação não pedem a data. O
  endereço e a data de publicação nunca mudam.

**Antes de publicar**, rode as duas verificações:

```sh
docker run --rm -v "$PWD":/app -w /app ruby:3.4 ruby .claude/skills/import-article/scripts/check_article.rb _posts/<arquivo>.md
docker run --rm -v "$PWD":/app -w /app ruby:3.4 ruby .github/scripts/check_posts.rb
```

A primeira confere o artigo novo (capa, créditos, licenças, descrição,
citações, vocabulário); a segunda roda também no GitHub antes de cada
publicação e confere temas, a capa e as figuras de todos os posts, se cada
`paper` tem o `journal_full` no .bib e se nenhum post escreve à mão as tags
automáticas (`nossa-pesquisa`, `autor-<id>`).
