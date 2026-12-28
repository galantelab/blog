---
layout: post
title: "Além de um único gene: como variantes em FOXE1 e DUOX2 ajudam a explicar o hipotireoidismo congênito"
description: >-
  Variantes comuns em FOXE1 e raras em DUOX2 somam seus efeitos e ajudam a
  explicar por que a tireoide se forma de modo incompleto no hipotireoidismo
  congênito.
author: fferreira
categories: [ "Doenças genéticas", "Genômica", "Bioinformática", "Medicina de precisão" ]
paper: brust2027
tags: [ "nossa-pesquisa" ]
image: assets/images/posts/genes-do-hipotireoidismo-congenito/cover.jpg
image_ai: [ "Gemini" ]
---

Quando pensamos em doenças genéticas presentes desde o nascimento, costumamos
imaginar uma mutação única e rara capaz de explicar todo o quadro clínico. Mas
o que acontece quando uma condição relativamente frequente na triagem neonatal
— como o hipotireoidismo congênito — escapa dessa lógica simples na imensa
maioria dos pacientes? Um estudo recém-publicado na revista *Molecular and
Cellular Endocrinology* {% cite brust2027 %}, **no qual nosso grupo participou
ativamente e contribuiu com análises de bioinformática e genômica**, ajuda a
desvendar esse quebra-cabeça. <mark>Ao investigar o exoma de pacientes brasileiros
com disgenesia tireoidiana, o trabalho revela que a combinação de variações
genéticas frequentes na população (polimorfismos) e variantes raras sustenta
um modelo poligênico para a má-formação da glândula tireoide.</mark>

## Resumo

- A disgenesia tireoidiana (DT) responde por 80% a 85% dos casos de
  hipotireoidismo congênito, mas apenas 2% a 5% dos pacientes têm uma causa
  genética monogênica clássica confirmada.
- Analisando 71 pacientes brasileiros com DT e grupos controle (incluindo o
  banco genômico brasileiro ABraOM e o projeto "1000 Genomes"), o estudo
  investigou tanto variantes raras quanto polimorfismos comuns na população.
- Polimorfismos no gene *FOXE1* — especialmente o alelo A de rs1867277, o
  alelo C de rs7849497 e o alelo 14Ala de rs71369530 — mostraram associação
  significativa com o risco de disgenesia tireoidiana na coorte brasileira.
- Quando herdados em conjunto (rs1867277 + rs71369530), esses polimorfismos
  amplificam substancialmente a suscetibilidade à doença, aumentando o risco
  em cerca de sete vezes no modelo recessivo combinado.
- O sequenciamento do exoma também identificou cinco variantes raras em
  heterozigose no gene *DUOX2* — tradicionalmente associado apenas à produção
  hormonal, e não à formação anatômica da tireoide —, todas presentes em
  pacientes que também carregavam polimorfismos de risco em *FOXE1*.
- Ensaios funcionais e modelagem estrutural 3D mostraram que, embora apenas
  uma variante (p.F966SfsX29) reduza a produção de peróxido de hidrogênio
  (H<sub>2</sub>O<sub>2</sub>), várias delas alteram marcadores de transição
  epitélio-mesênquima (EMT) e desestabilizam a interação com a proteína
  parceira DUOXA2.
- Os resultados reforçam um modelo poligênico e multifatorial para a
  disgenesia tireoidiana, em que diferentes alterações genéticas somam efeitos
  durante o desenvolvimento embrionário da glândula.

## O enigma genético do hipotireoidismo congênito

<mark>O hipotireoidismo congênito (HC) é uma das causas evitáveis mais importantes de
deficiência intelectual na infância, sendo rastreado logo nos primeiros dias
de vida pelo</mark>
[Teste do Pezinho](https://www.gov.br/saude/pt-br/composicao/saes/triagem-neonatal)
{% cite brasil_triagem %}. Em cerca de 80% a 85% dos casos, o problema decorre
da disgenesia tireoidiana (DT) — um defeito na formação ou na migração
embrionária da tireoide.

{% capture caption %}
O Teste do Pezinho e a detecção precoce do hipotireoidismo congênito.
Infográfico sobre a importância da triagem neonatal, recomendada idealmente
entre 48 horas e o 5º dia de vida do recém-nascido. A partir de uma coleta
rápida e simples de gotas de sangue no calcanhar, a análise laboratorial dos
níveis de TSH permite identificar alterações na função da tireoide — muitas
vezes causadas pela disgenesia tireoidiana (ausência ou redução da glândula)
— antes mesmo do surgimento de sintomas clínicos. Gratuito pelo SUS e
obrigatório por lei, o exame viabiliza o início imediato do tratamento
hormonal, garantindo o desenvolvimento físico e neurológico adequado da
criança.
{% endcapture %}
{% include figure.html n="1" img="posts/genes-do-hipotireoidismo-congenito/fig-1.jpg"
   alt="Infográfico do Teste do Pezinho: quando fazer, o que o teste detecta, as etapas de coleta, análise e tratamento, e o aviso de que é gratuito no SUS"
   caption=caption cite="brasil_triagem" based_on=true ai="Gemini" %}

Na prática clínica, a disgenesia tireoidiana se manifesta principalmente de
três formas:

1. **Ectopia (40% a 60% dos casos):** a glândula se forma fora de sua posição
   anatômica normal no pescoço, devido à falha na migração celular durante o
   desenvolvimento embrionário.
2. **Atireose ou agenesia (30% a 40%):** ausência total de tecido tireoidiano
   identificável.
3. **Hipoplasia (cerca de 5%):** a glândula está no local correto, mas é
   reduzida.

Embora saibamos há décadas que genes como *NKX2-1*, *PAX8*, *TSHR* e *FOXE1*
participam da formação da tireoide {% cite defelice2004 %}, **mutações
patogênicas clássicas explicam apenas 2% a 5% dos casos**. Esse grande vácuo
diagnóstico levanta uma questão central: em vez de um único "gene culpado",
ideia vinda da genética clássica (um gene, uma doença), a disgenesia
tireoidiana poderia resultar da soma de múltiplos fatores genéticos mais
sutis?

## Sequenciando exomas na população brasileira

Para testar essa hipótese, o estudo avaliou 71 pacientes brasileiros
diagnosticados com disgenesia tireoidiana (com exames hormonais,
ultrassonografia e cintilografia) e 128 indivíduos controle (sem doença
tireoidiana) que passaram por genotipagem. Em 35 pacientes, realizou-se o
**sequenciamento completo do exoma (WES)** — técnica que lê as regiões
codificadoras e as regiões regulatórias adjacentes aos genes
{% cite rabbani2014 %} — seguido de validação e genotipagem por sequenciamento
de Sanger no restante da coorte e nos controles.

As frequências genéticas encontradas nos pacientes brasileiros também foram
comparadas com grandes bancos de referência: o **ABraOM** (*Online Archive of
Brazilian Mutations*, que reflete a diversidade e a miscigenação genética da
população brasileira) {% cite naslavsky2017 %} e o projeto internacional
**1000 Genomes** {% cite genomes2015 %}.

{% capture caption %}
Distribuição das principais variantes identificadas no exoma de 35 pacientes
com disgenesia tireoidiana. Mapa genômico dos pacientes submetidos ao
sequenciamento completo do exoma (WES), divididos por diagnóstico clínico:
agenesia (pacientes 1-10), hipoplasia (pacientes 11-23) e ectopia (pacientes
24-35). Cada coluna representa um indivíduo (F: feminino; M: masculino), cada
linha corresponde a um gene analisado e o número N na base indica o total de
variantes identificadas por paciente. Quadrados em cinza indicam uma variante
no gene, enquanto quadrados em laranja indicam duas variantes. Destacam-se a
alta recorrência de polimorfismos em *FOXE1* e a presença de variantes raras
em *DUOX2*, sempre coocorrentes com *FOXE1*, reforçando a hipótese de herança
poligênica.
{% endcapture %}
{% include figure.html n="2" img="posts/genes-do-hipotireoidismo-congenito/fig-2.jpg"
   alt="Tabela colorida com 35 pacientes nas colunas e cerca de 50 genes nas linhas; a linha de FOXE1 aparece quase toda em laranja"
   caption=caption cite="brust2027" fig="1" license="CC BY 4.0" width="80%" %}

<mark>O panorama mostrou algo revelador: não havia uma única mutação rara
recorrente explicando todos os casos.</mark> Em contrapartida, dois atores
moleculares chamaram a atenção pela frequência e pela possível cooperação
biológica: **polimorfismos comuns em *FOXE1*** e **variantes raras em
*DUOX2***.

## Genes que ajudam a contar essa história: *FOXE1* e *DUOX2*

Para entender como variantes aparentemente discretas podem perturbar a
formação da tireoide, é preciso olhar para o papel biológico de cada um desses
dois genes durante a embriogênese.

### *FOXE1*: o arquiteto da formação e migração da tireoide

O gene *FOXE1* codifica um fator de transcrição indispensável tanto para a
diferenciação e migração das células que darão origem à tireoide no embrião
quanto para a manutenção da glândula na vida adulta (regulando promotores de
genes essenciais como *TG*, *TPO*, *SLC5A5* e o próprio *DUOX2*).

Embora nenhuma mutação rara deletéria tenha sido encontrada na região
codificadora de *FOXE1* nos pacientes analisados, três polimorfismos
frequentes mostraram associação relevante com a disgenesia tireoidiana:

- **rs1867277 (alelo A):** localizado na região promotora do gene, esse
  polimorfismo altera o recrutamento de fatores de transcrição (USF1/USF2) e
  aumenta a atividade do promotor de *FOXE1*. Na coorte brasileira, o alelo A
  conferiu um risco de **2 a 4 vezes maior** de desenvolver disgenesia
  tireoidiana em comparação aos controles locais, ao ABraOM e ao 1000 Genomes.
- **rs7849497 (alelo C):** também situado na região regulatória promotora,
  associou-se a um aumento de aproximadamente **três a quatro vezes no
  risco** sob o modelo de herança recessiva quando comparado aos controles
  brasileiros e ao ABraOM.
- **rs71369530 (alelo 14Ala):** altera o tamanho de uma sequência repetitiva
  de alaninas (polialanina) na proteína FOXE1. Enquanto a versão mais longa
  (16Ala) costuma ter efeito protetor no desenvolvimento tireoidiano, a versão
  mais curta (14Ala) foi associada a cerca de **duas vezes mais risco** de DT
  do que no banco ABraOM.

O achado mais marcante surgiu quando os pesquisadores analisaram o **efeito
combinado** de rs1867277 e rs71369530: indivíduos que carregavam ambos os
polimorfismos de suscetibilidade apresentaram risco ainda maior, chegando a
cerca de sete vezes mais chance de disgenesia tireoidiana quando ambos
estavam presentes em padrão recessivo (isto é, quando a variante de risco
aparece nas duas cópias do gene herdadas — uma do pai e outra da mãe).

### *DUOX2*: muito além da fábrica de hormônios

Tradicionalmente, o gene *DUOX2* é conhecido pela disormonogênese — quando a
tireoide está anatomicamente formada no lugar certo, mas não consegue produzir
hormônios adequadamente. Isso ocorre porque a enzima DUOX2, junto com sua
parceira DUOXA2 na membrana apical dos tireócitos, gera peróxido de
hidrogênio (H<sub>2</sub>O<sub>2</sub>), molécula indispensável para
incorporar iodo na síntese de T3 e T4.

No entanto, o exoma identificou cinco variantes raras em heterozigose (ou
seja, presentes em apenas uma das duas cópias do gene) no gene *DUOX2*
(p.F966SfsX29, p.R516H, p.T423I, p.A1123T e p.N1170T) em quatro pacientes com
disgenesia tireoidiana (incluindo casos de hipoplasia, agenesia e ectopia). E
um detalhe chamou a atenção: **todos os pacientes portadores dessas variantes
raras em *DUOX2* também carregavam polimorfismos de risco em *FOXE1*.**

## Testando hipóteses no laboratório e no computador

Como variantes em um gene ligado à produção de hormônios poderiam afetar o
desenvolvimento anatômico da glândula? Para responder a essa pergunta, o grupo
combinou experimentos funcionais em células humanas (HEK293A) com modelagem
estrutural tridimensional de proteínas (para entender o pano de fundo, veja o
[Quadro 1](#quadro1)).

{% include box_start.html n="1" title="O que é transição epitélio-mesênquima (EMT) e o que ela tem a ver com a tireoide?" %}
Durante o desenvolvimento embrionário, órgãos não surgem prontos no lugar
final: suas células precisam se desprender, migrar e depois se reorganizar em
tecidos estruturados. Esse processo depende de dois movimentos celulares
opostos e coordenados:

- **Transição epitélio-mesênquima (EMT):** células epiteliais — que
  normalmente ficam firmemente presas umas às outras por proteínas de adesão
  como a **E-caderina** — perdem essa adesão, ganham proteínas estruturais
  ligadas à motilidade, como a **vimentina**, e passam a migrar.
- **Transição mesênquima-epitelial (MET):** ao chegarem ao destino anatômico
  correto (como a região anterior do pescoço, no caso da tireoide), essas
  células fazem o caminho inverso, recuperando a adesão e a arquitetura
  epitelial.

**Por que isso importa no estudo?**

Se variantes genéticas perturbam o equilíbrio entre adesão celular
(E-caderina) e motilidade (vimentina) no momento errado do desenvolvimento
embrionário, as células precursoras da tireoide podem migrar de forma
incompleta (ectopia) ou não se organizar adequadamente (hipoplasia/agenesia).
{% include box_end.html %}

Os experimentos e análises computacionais revelaram três camadas importantes
de impacto das variantes de *DUOX2*:

1. **A produção de H<sub>2</sub>O<sub>2</sub> não conta toda a história:**
   apenas a variante truncada p.F966SfsX29 (que perde 554 aminoácidos e
   domínios funcionais essenciais) reduziu significativamente a geração de
   peróxido de hidrogênio. As outras quatro variantes mantiveram atividade
   enzimática semelhante à proteína normal, <mark>mostrando que o teste bioquímico
   clássico de H<sub>2</sub>O<sub>2</sub> não captura todos os efeitos
   biológicos dessas alterações.</mark>
2. **Desregulação de marcadores de adesão e migração celular (EMT):** embora
   a formação de esferoides 3D em laboratório não tenha apresentado alteração
   morfológica visível em sete dias, quatro das cinco variantes (p.R516H,
   p.F966SfsX29, p.A1123T e p.N1170T) reduziram significativamente a expressão
   de **E-caderina**, enquanto a variante p.N1170T aumentou a expressão de
   **vimentina**. Isso sugere que variantes em *DUOX2* podem interferir na
   adesão e no comportamento migratório celular durante a embriogênese.
3. **Desestabilização da interface DUOX2-DUOXA2 em 3D:** a modelagem
   tridimensional por homologia — técnica computacional que prevê o formato
   de uma proteína usando estruturas já conhecidas de proteínas semelhantes
   como molde — mostrou que, além da grande deformação estrutural causada por
   p.F966SfsX29, **todas as cinco variantes alteram o posicionamento espacial
   e reduzem as pontes de hidrogênio na interface de ligação entre DUOX2 e
   DUOXA2**, complexo fundamental para que a proteína saia do retículo
   endoplasmático e chegue corretamente à membrana celular.

{% capture caption %}
Modelagem tridimensional e interação entre DUOX2 (normal e variantes) e
DUOXA2. Comparação estrutural *in silico* das cinco variantes raras de DUOX2
identificadas nos pacientes com disgenesia tireoidiana. (A) Na estrutura
isolada da proteína, apenas a variante truncada p.F966SfsX29 apresenta grande
alteração estrutural em relação ao modelo normal (DUOX2-WT). (B) Na análise
do complexo proteico, todas as variantes provocam mudanças relevantes no
posicionamento espacial e nos padrões de interação com sua parceira DUOXA2 em
comparação ao modelo DUOX2-WT/DUOXA2 — sendo que, no caso de p.F966SfsX29,
foi necessária reorientação espacial para visualização adequada.
{% endcapture %}
{% include figure.html n="3" img="posts/genes-do-hipotireoidismo-congenito/fig-3.jpg"
   alt="Modelos 3D coloridos da proteína DUOX2 normal e das cinco variantes, sozinhas (A) e ligadas à proteína DUOXA2, em laranja (B)"
   caption=caption cite="brust2027" fig="5" license="CC BY 4.0" %}

## Um modelo poligênico para entender doenças complexas

<mark>Um dos méritos deste trabalho é mostrar por que a genética do desenvolvimento
raramente cabe em caixinhas rígidas.</mark> Primeiro, ao comparar pacientes
brasileiros com o banco ABraOM e com controles locais, o estudo evidencia como
a **ancestralidade miscigenada da população brasileira** influencia a
frequência de variantes de risco — reforçando a importância de bancos
genômicos nacionais na medicina de precisão.

Segundo, ao conectar polimorfismos regulatórios em *FOXE1* (também um
repressor transcricional de *DUOX2*) com variantes raras em *DUOX2* que afetam
a adesão celular e a interação com DUOXA2, os resultados dão suporte concreto
a um **modelo poligênico**: variantes que, isoladamente, poderiam causar
apenas efeitos leves ou passar despercebidas passam a comprometer a formação
da tireoide quando coexistem no mesmo indivíduo, possivelmente moduladas
ainda por fatores epigenéticos e ambientais pré-natais.

## Conclusão

A busca pelas bases genéticas da disgenesia tireoidiana mostra que, **quando
uma única mutação rara não explica a maioria dos casos, a resposta pode estar
na arquitetura combinada do nosso genoma**. Ao integrar sequenciamento de
exoma, genética populacional brasileira, ensaios celulares e modelagem
estrutural de proteínas, este estudo mostra que polimorfismos em *FOXE1* e
variantes raras em *DUOX2* atuam como peças complementares na suscetibilidade
ao hipotireoidismo congênito, <mark>abrindo novos caminhos para compreender o
desenvolvimento embrionário da tireoide e aprimorar o aconselhamento genético
no futuro.</mark>
