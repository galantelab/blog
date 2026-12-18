---
layout: post
title: "O genoma completo de uma ave canora"
author: lcoliveira
categories: [ "Ave Canora", "Taeniopygia guttata", "Centrômeros", "Sequenciamento" ]
image: assets/images/21.jpg
---

Depois de falarmos aqui no blog sobre elementos transponíveis, retrocópias e
tantos outros mistérios escondidos no DNA, chegou a hora de contar uma novidade
da qual participei diretamente: publicamos (laboratório do Dr. Pedro Galante)
em parceria com o laboratório do Dr. Erich Jarvis (Rockefeller University) o
**primeiro genoma verdadeiramente completo de uma ave canora**: o
diamante-mandarim (*Taeniopygia guttata*) {% cite formenti2026 %}.

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-1.png" alt="Fig1">
  <figcaption>
    Elaboração própria por IA para o blog Galantelab, representando o diamante-mandarim (Taeniopygia guttata).
  </figcaption>
</figure>

Pelo nosso grupo, participaram desse projeto eu (Lorraine Christine), nosso
orientador [Dr. Pedro A. F. Galante](https://www.cell.com/cell/fulltext/S0092-8674\(26\)00816-0#),
o [Dr.  Rafael L. V.  Mercuri](https://www.cell.com/cell/fulltext/S0092-8674\(26\)00816-0#) e a
ex-aluna do grupo, [Dra. Helena B. da Conceição](https://www.cell.com/cell/fulltext/S0092-8674\(26\)00816-0#).
Nosso grupo trabalha no Centro de Oncologia Molecular do Hospital Sírio-Libanês, em
São Paulo, e o artigo reúne dezenas de outros pesquisadores ao redor do mundo,
de instituições como a Rockefeller University (nos EUA), além de outras
universidades e centros de pesquisa nos EUA e Europa.

Pode parecer só “mais um genoma sequenciado”, mas essa história tem um detalhe
e tanto: pela primeira vez, conseguimos “ler o DNA” de uma ave do início ao fim
de cada cromossomo, sem nenhuma lacuna, e ainda distinguindo separadamente o
que veio do pai e o que veio da mãe desta ave. Vou tentar te explicar por que
isso é mais difícil do que parece, e o que encontramos de surpreendente no
caminho.

## Por que o diamante-mandarim?

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-2.jpg" alt="Fig2">
</figure>

Se você nunca ouviu falar dele, o **diamante-mandarim** é aquele passarinho
pequeno e cheio de gorjeios. Ele é um dos
[organismos-modelo](https://pt.wikipedia.org/wiki/Organismo-modelo) mais
importantes da neurociência, porque, assim como nós, aprende a “falar” ouvindo
e imitando outros indivíduos, no caso, os filhotes machos aprendem o canto
escutando o pai. Por isso, ele é peça-chave para entender como o cérebro
aprende a linguagem, e já rendeu décadas de pesquisa sobre aprendizado vocal.
Se você quiser ouvir como é esse canto, vale a pena assistir a [este vídeo
curto](https://www.youtube.com/shorts/ULFvgBHNaaE), dá pra entender na hora por
que esse passarinho é tão estudado.

O primeiro rascunho do genoma dessa espécie saiu em 2010 ([link para o
artigo](https://www.nature.com/articles/nature08819)), e desde então ele foi
sendo remendado e melhorado algumas vezes. Mas sempre sobravam buracos: pedaços
do DNA que a tecnologia simplesmente não conseguia ler.

## De onde vem esse nome?

O nome científico, *Taeniopygia guttata*, vem do grego e do latim.
*Taeniopygia* combina *tainia* (“fita” ou “banda”) com *pygios*, derivado de
*pyge* (“uriópigio”, a região da cauda), numa referência à faixa de penas
pretas e brancas na base da cauda do animal. Já *guttata* vem do latim
*guttatus* (“manchado”), de *gutta* (“gota”), em alusão às pintinhas brancas
espalhadas pela plumagem.

Em inglês, o nome popular “zebra finch” (“tentilhão-zebra”) vem das listras
pretas e brancas no peito e na cauda do macho, que lembram as listras de uma
zebra.

Já em português, “diamante” é o prefixo usado para batizar várias espécies
pequenas e coloridas da família *Estrildidae* (o diamante-de-gould, o
diamante-de-bicheno, o diamante-escarlate...). O “mandarim” provavelmente faz
alusão à mancha alaranjada nas bochechas do macho, com a mesma cor viva da
fruta mandarim/tangerina, o nome parece ter chegado ao português como tradução
direta do francês “diamant mandarin”, usado havia muito tempo pelos ornitólogos
para essa espécie.

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-3.jpg" alt="Fig3">
</figure>

## O Vertebrate Genomes Project (VGP)

Esse trabalho não nasceu isolado. Ele é parte de um esforço muito maior chamado
[**Vertebrate Genomes Project
(VGP)**](https://vertebrategenomesproject.org/)**,** um consórcio internacional
que reúne centenas de pesquisadores com uma meta ambiciosa: produzir genomas de
referência de altíssima qualidade para todas as espécies de vertebrados
existentes, algo em torno de 70 mil espécies entre peixes, anfíbios, répteis,
aves e mamíferos.

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-4.png" alt="Fig4">
  <figcaption>
    Print do próprio site do VGP, ilustrando o escopo do projeto.
  </figcaption>
</figure>

A ideia por trás do VGP é simples de entender, mas gigantesca de executar:
genomas de referência ruins ou incompletos limitam tudo o que se pode descobrir
a partir deles, seja sobre evolução, conservação de espécies ameaçadas ou
biologia básica. Por isso, o consórcio desenvolve e testa, espécie por espécie,
os melhores protocolos de sequenciamento, montagem e curadoria de genomas. O
diamante-mandarim, como um dos organismos-modelo mais estudados em
neurociência, virou uma espécie “bandeira” (flagship) dentro desse projeto.
Esse novo genoma T2T foi, inclusive, publicado como parte de um pacote de dez
artigos lançados simultaneamente nas revistas **Cell e Cell Genomics**, todos
derivados do trabalho do VGP.

## Por que sequenciar um genoma de ave é tão complicado?

Aves têm os menores genomas entre os amniotas (o grupo que inclui répteis, aves
e mamíferos), mas isso não significa que sejam simples de montar (pelo
contrário). O genoma das aves é dividido em poucos cromossomos grandes (os
macrocromossomos) e uma quantidade enorme de cromossomos minúsculos, os
microcromossomos, incluindo um subgrupo ainda menor apelidado de
“cromossomos-ponto” (dot chromosomes), tão pequenos que mal aparecem ao
microscópio.

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-5.png" alt="Fig5">
  <figcaption>
    Elaboração própria, comparando os três tipos de cromossomos do diamante-mandarim.
  </figcaption>
</figure>

Esses cromossomos pequenos são ricos em genes, ricos em GC (guanina e citosina)
e cheios de sequências repetitivas, uma combinação que historicamente quebra a
cabeça de qualquer tecnologia de sequenciamento. É como tentar montar um
quebra-cabeça em que várias peças são quase idênticas entre si e a imagem final
tem cantos que se repetem sem parar.

Foi só combinando várias tecnologias de sequenciamento de última geração, como:
leituras longas de alta precisão, leituras ultralongas, informação de contato
cromossômico (Hi-C) e o DNA dos pais do indivíduo sequenciado, que conseguiram,
finalmente, fechar quase todos esses buracos.

## O que encontramos

O resultado é um genoma “telômero a telômero” (T2T): um jeito de dizer que
conseguimos montar cada cromossomo de ponta a ponta, sem interrupções. E, como
o material genético analisado veio de uma fêmea (que carrega os dois
cromossomos sexuais, Z e W), conseguimos resolver também o cromossomo W, que é
extremamente repetitivo e historicamente o mais difícil de montar em qualquer
ave. Você pode acompanhar as figuras do próprio paper, [clicando
aqui](https://www.cell.com/cell/fulltext/S0092-8674\(26\)00816-0).

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-6.png" alt="Fig6">
  <figcaption>
    Elaboração própria, comparando esquematicamente o genoma anterior (com lacunas) e o novo genoma T2T (completo).
  </figcaption>
</figure>

Alguns destaques:

* **Mais de 2.700 genes que estavam invisíveis** para os genomas anteriores
vieram à tona, muitos deles escondidos justamente nesses trechos repetitivos
que ninguém conseguia montar. Um exemplo emblemático é o gene *SYN1*,
importante para a comunicação entre neurônios, que por anos os cientistas
acreditavam estar ausente no diamante-mandarim. e que, na verdade, estava lá o
tempo todo, só que perdido em uma região do genoma que nenhuma versão anterior
havia conseguido montar.

* Conseguimos, pela primeira vez, **caracterizar em detalhe os centrômeros**
dessa espécie, a região do cromossomo que funciona como um “ponto de aperto”
usado pela célula para puxar os cromossomos durante a divisão celular.
Encontramos uma sequência repetitiva específica associada a essa função e até
uma possível versão aviária de uma proteína até então considerada exclusiva de
mamíferos, sugerindo que esse sistema pode ser bem mais antigo e mais difundido
entre os vertebrados do que se pensava.

* Descrevemos um padrão de organização que se repete em todos os
cromossomos-ponto do diamante-mandarim, uma espécie de “receita” estrutural que
vai do telômero ao centrômero, passa por regiões de heterocromatina e
eucromatina e termina em outro telômero, sempre na mesma ordem.

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-7.png" alt="Fig7">
  <figcaption>
    Elaboração própria, representando o satélite centromérico Tgut716A e o complexo do cinetocoro.
  </figcaption>
</figure>

<figure style="text-align: center;">
  <img src="{{ site.baseurl }}/assets/images/21-8.png" alt="Fig8">
  <figcaption>
    Elaboração própria, representando o modelo TCHEST de organização dos cromossomos-ponto.
  </figcaption>
</figure>

## E as retrocópias?

Como quem lê o blog já sabe, esse é um assunto que a gente adora por aqui:
retrocópias são “cópias” de genes que se formam quando o RNA mensageiro de um
gene é copiado de volta para DNA e reinserido em outro lugar do genoma, um
processo mediado pela maquinaria de elementos transponíveis. Com um genoma
completo, sem lacunas, conseguimos enxergar retrocópias que estavam escondidas
nas regiões repetitivas que os genomas anteriores não alcançavam.

Encontramos, por exemplo, um gene que sofreu uma expansão notável: ele aparece
em 24 cópias espalhadas pelo novo genoma, com um enriquecimento significativo
nos cromossomos sexuais, um padrão que sugere um papel na regulação da
transcrição. Outros genes, como DNAJC15, TRERF1 e SP1, também geraram várias
retrocópias novas. Encontramos ainda 50 retrocópias que se inseriram
literalmente dentro de outros genes já existentes, por exemplo, cópias dos
genes de actina (ACTB, ACTA1, ACTC1 e ACTG1) geraram pseudogenes processados
hospedados dentro de outros genes de actina.

Essa parte da análise foi feita com o
[**RCPedia**](https://www.rcpediadb.org/), uma ferramenta desenvolvida pelo
nosso próprio grupo [(Conceição, Mercuri e Galante,
2024\)](https://pmc.ncbi.nlm.nih.gov/articles/PMC11387616/) para catalogar e
explorar retrocópias em diferentes espécie, mais um motivo de orgulho de ver um
pouquinho do trabalho de casa do laboratório ajudando a decifrar esse genoma
tão importante.

## Por que isso importa

Além de ser uma conquista técnica (esse é apenas o segundo genoma completo de
um animal que aprende a vocalizar por imitação, o primeiro foi o genoma
humano), esse novo mapa genético abre portas concretas para a pesquisa. Com
todos os cromossomos completos e bem anotados, fica muito mais fácil investigar
perguntas que antes esbarravam em lacunas do genoma: quais genes diferenciam um
cérebro capaz de aprender a cantar de um que não é? Por que fêmeas de
diamante-mandarim perdem, ainda jovens, a capacidade de aprender o canto que os
machos mantêm? Que papel os cromossomos sexuais Z e W desempenham nisso?

Como destacou um dos autores seniores do estudo, este é apenas o segundo genoma
completo já produzido de um animal com aprendizado vocal — o primeiro foi o
genoma humano —, o que torna esse recurso especialmente valioso para
investigar, em nível molecular, o que torna possível aprender a se comunicar
por imitação, algo que compartilhamos com pouquíssimas outras espécies no
planeta.

## Um pouco além da ciência “dura”

Gosto de pensar nesse tipo de trabalho como uma versão moderna daquilo que a
Barbara McClintock fazia observando, planta por planta, os grãos de milho no
campo de Cold Spring Harbor: olhar com atenção para os detalhes que os outros
não conseguiam ou não tinham como ver. A diferença é que, hoje, nossos
“microscópios” são sequenciadores de última geração e algoritmos de
bioinformática, mas o espírito de tentar enxergar o que estava sempre lá,
apenas escondido, continua o mesmo.

Ainda temos muito para explorar nesse genoma: da estrutura do “cromossomo
germinativo restrito”, exclusivo de aves canoras, até comparações com outras
espécies de pássaros para entender há quanto tempo essa organização
cromossômica existe. Mas o primeiro grande passo, ter, finalmente, um mapa
completo, já foi dado. E é gratificante poder dizer que contribuímos com isso.
