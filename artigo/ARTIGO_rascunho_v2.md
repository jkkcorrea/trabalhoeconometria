# Salário médio real formal e estrutura produtiva nos municípios da Região Metropolitana de Curitiba, 2012 a 2021

**Autores:** João Kleber Kleis Correa (GRR 20231134); Lucas Gabriel da Silva Fernandes (GRR 20231143); Guilherme Vieira Martins (GRR 20231093); Vitor José da Silva Oliveira (GRR 20245416); Marcos Felipe Lopes Rodrigues (GRR 20242677)

**Rascunho v3 (29/11/2026).** Marcações: [revisar] = interpretação ou texto para o pesquisador confirmar; [a inserir] = referência ou seção ainda não produzida; Números vêm de `envio_professor/documentacao/` e `resultados_econometricos/`.

**Versão para apreciação dos colegas.** Orientações de leitura e de retorno em `REVISAO_PELOS_COLEGAS.md`. Os números vêm do código e não devem ser alterados sem conferência; as marcações indicam o que falta e quem decide. Esta nota e as marcações saem da versão final.

## Resumo

Este trabalho estima a associação entre o salário médio real formal e a estrutura produtiva dos 29 municípios da Região Metropolitana de Curitiba entre 2012 e 2021, com 290 observações em painel empilhado. Usam-se mínimos quadrados ordinários com erros-padrão de White (HC1). A escolaridade (proporção de vínculos com ensino superior completo) e a participação industrial no valor adicionado associam-se positivamente ao salário, e a distância a Curitiba, negativamente, todas significativas a 5% no modelo principal (a distância deixa de ser significativa quando se controla o porte do município). A diversificação setorial do emprego, medida pelo Gini da distribuição dos vínculos entre as divisões da CNAE, associa-se a salários maiores (coeficiente de −0,655, p < 0,001), mas esse resultado deixa de valer quando se controla o porte do município. A Selic real tem associação positiva pequena, de cerca de 0,66% por ponto percentual. Os diagnósticos rejeitam a forma funcional linear, a normalidade dos resíduos e a homocedasticidade; incluir o porte do município reduz a rejeição da forma funcional, mas não a elimina, e a autocorrelação positiva dentro dos municípios é em grande parte diferença persistente entre eles. Os resultados são associações, não efeitos causais.

**Palavras-chave:** Salário real. Região Metropolitana de Curitiba. Estrutura produtiva. Gini setorial. Mínimos quadrados ordinários.

## Abstract

This paper estimates the association between the average formal real wage and the productive structure of the 29 municipalities of the Metropolitan Region of Curitiba (Brazil) from 2012 to 2021, using 290 observations in a stacked panel. Ordinary least squares with White (HC1) standard errors is used. Educational attainment (share of formal jobs with complete higher education) and the industrial share of value added are positively associated with wages, and distance to Curitiba is negatively associated, all significant at 5% in the main model (distance is no longer significant when municipality size is controlled for). Sectoral diversification of employment, measured by the Gini coefficient of jobs across the 87 CNAE divisions, is associated with higher wages (coefficient of -0.655, p < 0.001), but this result does not hold when municipality size is controlled for. The real Selic rate has a small positive association, of about 0.66% per percentage point. The diagnostics reject linear functional form, normality of residuals and homoskedasticity; controlling for municipality size reduces the rejection of functional form without eliminating it, and the positive autocorrelation within municipalities largely reflects persistent differences between them. The results are associations, not causal effects. [revisar: tradução a conferir pelo pesquisador.]

**Keywords:** Real wage. Metropolitan Region of Curitiba. Productive structure. Sectoral Gini. Ordinary least squares.

## 1 INTRODUÇÃO

Os salários formais variam de forma acentuada entre municípios de uma mesma região metropolitana. Na Região Metropolitana de Curitiba (RMC), essa diferença coexiste com um processo de expansão de atividades industriais e de serviços ao longo da última década. A pergunta deste trabalho é se a estrutura produtiva de cada município, descrita por sua escolaridade, sua participação industrial, sua diversificação setorial e sua localização, está associada ao salário médio real dos vínculos formais.

Na RMC, o salário médio real formal dos municípios variou de R$ 1.792,70 a R$ 4.501,12 entre 2012 e 2021 (TABELA 2). A região passou por duas fases de industrialização. A primeira, a partir dos anos 1970, organizou-se em torno da Cidade Industrial de Curitiba e do eixo formado por Curitiba, Araucária e Campo Largo; a segunda, nos anos 1990, trouxe as montadoras de veículos leves e seus fornecedores, sobretudo para São José dos Pinhais, e transformou o núcleo metropolitano em uma cidade-região (BITTENCOURT, 2003). Os municípios da região continuam muito dependentes da dinâmica econômica de Curitiba, e a desigualdade intrarregional nos setores industrial e terciário permaneceu elevada entre 2005 e 2015 (LIMA; BIDARRA, 2019).

Cinco variáveis entram no modelo, cada uma com respaldo na literatura da seção 2. A escolaridade (X2) entra porque a teoria do capital humano associa mais estudo a maior produtividade, e porque graduados no mercado local podem elevar os salários de todos (BECKER, 1964; MORETTI, 2004). A indústria (X3) entra porque os diferenciais de salário entre ramos de atividade são persistentes e ligados ao valor adicionado (ARBACHE; DE NEGRI, 2004). A concentração setorial (X4) entra porque a variedade de atividades pode favorecer o desempenho local (GLAESER et al., 1992). A Selic real (X5) entra como variável macroeconômica comum a todos os municípios, com efeito de sinal ambíguo (BANCO CENTRAL DO BRASIL, 1999; SOLON; BARSKY; PARKER, 1994). A distância a Curitiba (X6) entra porque o acesso ao mercado e a proximidade do centro se associam a salários mais altos (KRUGMAN, 1991; FALLY; PAILLACAR; TERRA, 2010).

O objetivo é estimar a associação entre o salário médio real formal dos municípios da RMC e cinco características do município: escolaridade, estrutura industrial, diversificação setorial do emprego, Selic real e distância a Curitiba, no período de 2012 a 2021. O trabalho testa a hipótese nula de que o salário não depende dessas características, contra a hipótese de que ao menos uma delas está associada ao salário. Para cada variável, os sinais esperados são: positivo para escolaridade e industrialização; negativo para o Gini setorial, isto é, positivo para a diversificação; exploratório para a Selic; e negativo para a distância a Curitiba.

O trabalho usa dados oficiais de quatro fontes e um modelo de mínimos quadrados ordinários, com inferência robusta à heterocedasticidade. Os resultados são descritivos e associativos. A seção 3 descreve os dados e as variáveis, a seção 4 apresenta o modelo e os métodos, a seção 5 traz os resultados e a sua discussão à luz da literatura, e a seção 6 conclui.

[revisar: contribuição do trabalho em relação à literatura, a ser inserida.]

## 2 REFERENCIAL TEÓRICO

Esta seção organiza a literatura em torno das cinco variáveis do modelo e da região estudada. Para cada bloco, apresenta-se a explicação teórica, a evidência empírica disponível, especialmente para o Brasil, e o sinal esperado que dela decorre. O QUADRO 1, ao final, resume os estudos e indica onde cada um é retomado na discussão dos resultados.

[a confirmar na fonte antes da entrega: Becker (1964), Mincer (1974), Glaeser et al. (1992), Solon, Barsky e Parker (1994), Krugman (1991), Fally, Paillacar e Terra (2010), Combes, Duranton e Gobillon (2008), Galinari et al. (2007), Dalberto e Staduto (2013), Banco Central do Brasil (1999), o detalhe dos municípios da RMC em Lima e Bidarra (2019). As demais referências deste bloco foram conferidas.]

### 2.1 Escolaridade e salário (H1)

A teoria do capital humano trata a educação como um investimento: o trabalhador renuncia a renda presente para adquirir habilidades que elevam a sua produtividade e, por consequência, o seu salário futuro (BECKER, 1964). Mincer (1974) deu a essa ideia uma forma empírica, a equação que relaciona o logaritmo do salário aos anos de estudo e à experiência, na qual o coeficiente da escolaridade aproxima o retorno percentual de um ano adicional de estudo. A forma logarítmica da variável dependente adotada neste trabalho segue essa tradição. Para o Brasil, Barbosa Filho e Pessôa (2008) calcularam a taxa interna de retorno da educação e concluíram que os retornos continuam muito elevados, o que indica que o investimento em escolaridade ainda é bem remunerado no mercado de trabalho brasileiro.

Neste trabalho, a escolaridade é medida no nível do município, pela proporção de vínculos com ensino superior. Moretti (2004) estudou exatamente esse tipo de medida para cidades dos Estados Unidos e encontrou que um aumento de um ponto percentual na participação de graduados eleva os salários de todos os grupos de escolaridade, de 0,4% para os próprios graduados a 1,9% para os que não concluíram o ensino médio, o que ele interpreta como evidência de transbordamentos do capital humano no mercado local. O mesmo autor alerta que parte da correlação entre a participação de graduados e os salários pode refletir a seleção de trabalhadores mais hábeis para as cidades com mais graduados. Combes, Duranton e Gobillon (2008), com um painel de trabalhadores franceses, mostram que as diferenças de habilidade individual respondem por grande parte das disparidades salariais entre áreas, com forte seleção espacial por qualificação. As duas leituras levam ao mesmo sinal esperado para a escolaridade municipal, positivo, e indicam que esse coeficiente mistura o efeito de composição da força de trabalho com eventuais externalidades.

### 2.2 Estrutura industrial e salário (H2)

Trabalhadores com características semelhantes recebem salários diferentes conforme o ramo de atividade em que trabalham, regularidade que as teorias competitivas têm dificuldade em explicar. Arbache e De Negri (2004) investigaram esses diferenciais no Brasil com microdados da RAIS associados à Pesquisa Industrial Anual e encontraram que o valor adicionado, a margem de lucro e a tecnologia de cada indústria afetam a dispersão salarial, mesmo após o controle por características das firmas, como o tamanho das plantas e a origem do capital. Freguglia, Menezes-Filho e Souza (2007) acompanharam os mesmos trabalhadores ao longo do tempo e mostraram que os diferenciais entre ramos de atividade e entre regiões persistem depois do controle pelas características não observadas dos indivíduos, ainda que com importância bem menor. Na RMC, a indústria automobilística, a refinaria de Araucária e a metal-mecânica concentram atividades de maior valor adicionado (BITTENCOURT, 2003). Espera-se, assim, sinal positivo para a participação da indústria no valor adicionado municipal.

### 2.3 Diversificação e especialização setorial (H3)

O debate sobre a composição setorial das cidades opõe duas fontes de externalidades. As externalidades de especialização, associadas a Marshall, Arrow e Romer, supõem que a concentração de empresas de um mesmo setor facilita a difusão de conhecimento dentro da indústria; as externalidades de diversificação, associadas a Jacobs, supõem que a variedade de atividades estimula a troca de ideias entre setores. Glaeser et al. (1992), com dados de 170 cidades norte-americanas entre 1956 e 1987, encontraram que a competição local e a variedade urbana, e não a especialização, favorecem o crescimento do emprego nas indústrias.

No Brasil, a evidência é mista. Galinari et al. (2007), com dados censitários de 1991 e 2000 para mesopólos brasileiros, encontram economias de urbanização associadas a salários industriais mais altos e, em média, relação negativa entre salários e especialização produtiva local. Dalberto e Staduto (2013), com 84 polos industriais em 2001 e 2010, encontram economias de urbanização, mas não de especialização. Gonçalves e Cunha (2015), ao revisar esses estudos, relatam a mesma distinção. Nos seus próprios resultados para 5.460 cidades brasileiras em 2000 e 2010, a especialização em setores de alta e média-alta intensidade tecnológica se mostrou relevante para o salário por trabalhador, enquanto a diversificação não foi robusta às diferentes especificações; a escolaridade foi o determinante de maior peso. Os mesmos autores incluem a proporção da população municipal como controle, por entenderem que o tamanho da cidade se relaciona ao custo de vida e, portanto, ao nível dos salários. Esse ponto é central para este trabalho, porque municípios maiores tendem a ter vínculos em mais setores e, ao mesmo tempo, a pagar salários maiores. O sinal esperado para a concentração setorial é negativo, com a ressalva de que a medida pode refletir o porte do município. 

A concentração setorial é medida aqui pelo índice de Gini, a medida de desigualdade apresentada por Hoffmann (2006, cap. 17) e estudada na disciplina de Estatística Econômica (HASEGAWA, 2020). O índice é aplicado à distribuição dos vínculos formais entre as divisões da CNAE: um Gini alto indica emprego concentrado em poucas divisões, e um Gini baixo, emprego distribuído entre muitas. A literatura revisada usa outras medidas para o mesmo fim, como o inverso do índice de Hirschman-Herfindahl (GONÇALVES; CUNHA, 2015), o que torna a escolha do Gini uma adaptação deste trabalho.

### 2.4 Juros reais e mercado de trabalho (H4)

O canal mais conhecido da política monetária é o da taxa de juros: uma elevação da taxa básica encarece o crédito, reduz o investimento e o consumo de bens duráveis e, no curto prazo, deprime a atividade econômica (BANCO CENTRAL DO BRASIL, 1999). Por esse canal, juros reais mais altos reduziriam a demanda por trabalho e pressionariam os salários para baixo, o que sugere sinal negativo.

O salário médio, entretanto, depende também de quem permanece empregado. Solon, Barsky e Parker (1994) mostraram que as séries agregadas de salário real escondem o caráter pró-cíclico dos salários individuais porque dão mais peso aos trabalhadores de baixa qualificação nas expansões do que nas recessões: quando a economia se retrai, os vínculos de menor remuneração são os primeiros a desaparecer, e o salário médio dos que ficam sobe. Como a Selic real foi alta justamente nos anos seguintes à recessão de 2015 e 2016 (2,36% em 2015, 7,28% em 2016 e 6,81% em 2017), o efeito composição pode dominar o canal da atividade. Por isso, a hipótese H4 não fixa o sinal esperado e é testada de forma bilateral.

### 2.5 Localização e distância ao centro (H5)

A nova geografia econômica explica a concentração da indústria em poucas regiões pela interação entre retornos crescentes de escala, custos de transporte e tamanho do mercado, o que produz um padrão de centro e periferia (KRUGMAN, 1991). Fally, Paillacar e Terra (2010) testaram essa previsão com microdados de trabalhadores brasileiros e encontraram forte correlação entre o acesso ao mercado dos estados e os diferenciais de salário, mesmo após o controle por características individuais e com variáveis instrumentais. Combes, Duranton e Gobillon (2008) acrescentam que os efeitos de interação local que sobram depois do controle pela qualificação são explicados sobretudo pela densidade do emprego. Na RMC, Curitiba concentra o mercado e os serviços, e a distância ao polo é uma medida simples do acesso a eles. Espera-se sinal negativo para a distância.

### 2.6 Estudos para o Paraná e para a RMC

Bittencourt (2003) descreve a reestruturação produtiva da RMC a partir dos anos 1990, com a chegada das montadoras e a expansão da indústria para os municípios do entorno de Curitiba. Lima e Bidarra (2019) mediram a concentração e a desigualdade intrarregional nos setores industrial e terciário da RMC entre 2005 e 2015 e encontraram forte dependência dos municípios em relação a Curitiba, com Curitiba, São José dos Pinhais e Colombo entre os de maior desigualdade em relação à região [detalhe a confirmar]. Para o conjunto do Paraná, Oliveira, Hasegawa e Thomaz (2018) estimaram, com um painel dos 399 municípios entre 1999 e 2011, que os gastos municipais com saúde, educação, transporte e comunicação se associam positivamente ao crescimento econômico local. Esses estudos situam a RMC como uma região de forte heterogeneidade interna, em que a localização e a estrutura produtiva de cada município pesam sobre o seu desempenho.

### 2.7 Síntese e materiais-base do método

**QUADRO 1 - ESTUDOS QUE FUNDAMENTAM AS HIPÓTESES**

| Estudo | Dados e método | Resultado principal | Hipótese |
|---|---|---|---|
| Mincer (1974); Becker (1964) | Teoria do capital humano; equação de salários | Salário cresce com a escolaridade | H1 |
| Barbosa Filho e Pessôa (2008) | Taxa interna de retorno da educação, Brasil | Retornos da educação elevados | H1 |
| Moretti (2004) | Cidades dos EUA; painel e variáveis instrumentais | Mais graduados no mercado local elevam os salários de todos os grupos | H1 |
| Combes, Duranton e Gobillon (2008) | Painel de trabalhadores, França | Qualificação e seleção espacial explicam grande parte das disparidades | H1 e H5 |
| Arbache e De Negri (2004) | RAIS e PIA, Brasil | Valor adicionado e tecnologia da indústria afetam os salários | H2 |
| Freguglia, Menezes-Filho e Souza (2007) | Painel de trabalhadores, RAIS | Diferenciais entre ramos e regiões persistem, menores | H2 e H5 |
| Glaeser et al. (1992) | 170 cidades dos EUA, 1956 a 1987 | Variedade urbana favorece o crescimento do emprego | H3 |
| Gonçalves e Cunha (2015) | Cidades brasileiras, 2000 e 2010; econometria espacial | Especialização tecnológica e escolaridade elevam o salário por trabalhador; diversificação não robusta | H1 e H3 |
| Banco Central do Brasil (1999) | Mecanismo de transmissão da política monetária | Juros mais altos deprimem a atividade | H4 |
| Solon, Barsky e Parker (1994) | Microdados longitudinais, EUA | Efeito composição eleva o salário médio nas retrações | H4 |
| Krugman (1991); Fally, Paillacar e Terra (2010) | Modelo teórico; microdados por estado, Brasil | Acesso ao mercado associado a salários maiores | H5 |
| Bittencourt (2003); Lima e Bidarra (2019) | Estudos da RMC | Industrialização concentrada e dependência de Curitiba | Contexto |

FONTE: O autor (2026), com base nos estudos citados.

Os materiais-base do método são as aulas da disciplina (HASEGAWA, 2016a; 2016b; 2017; 2020; 2022; 2024), que seguem Gujarati e Porter (GUJARATI; PORTER, 2011 apud HASEGAWA, 2016a), para regressão linear, testes e diagnósticos, e Hoffmann (2006), para a medida de desigualdade de Gini. As páginas e a tabela de Durbin-Watson conferidas diretamente vêm da 4ª edição de Gujarati (2003), consultada em PDF; as aulas seguem a 5ª edição (GUJARATI; PORTER, 2011), que este trabalho cita só por intermédio delas (apud).

## 3 METODOLOGIA

### 3.1 Unidades e período

O recorte e a estrutura do trabalho seguem as orientações da disciplina (HASEGAWA, 2026d; 2026e).

A unidade de observação são os 29 municípios da RMC (código IBGE 05501), de 2012 a 2021. O painel é balanceado, com 290 observações. O período termina em 2021, último ano com valor adicionado setorial municipal publicado: a SIDRA (tabela 5938) traz esse valor de 2002 a 2021 e o indica como não disponível para 2022 e 2023. O início em 2012 é escolha do pesquisador. Os 29 municípios são listados no Apêndice B.

### 3.2 Fontes e construção das variáveis

A TABELA 1 resume as variáveis, suas fontes e sua construção.

**TABELA 1 - Variáveis do modelo, descrição e fontes**

| Variável | Descrição | Fonte |
|---|---|---|
| Y: salário médio real | remuneração média dos vínculos formais, em reais de 2021 (logaritmo natural) | RAIS (Ministério do Trabalho), deflacionada pelo IPCA (série 433, Banco Central) |
| X2: escolaridade | % dos vínculos ativos com ensino superior completo | RAIS |
| X3: industrialização | VAB da indústria / VAB total, em % | IBGE, SIDRA, tabela 5938 |
| X4: Gini setorial (concentração do emprego; menor valor, mais diversificado) | Gini da distribuição dos vínculos entre as 87 divisões da CNAE, com zeros | RAIS |
| X5: Selic real | Selic acumulada no ano, deflacionada pelo IPCA anual, em % a.a. | Banco Central (séries 4390 e 433) |
| X6: distância | distância entre os centroides do município e de Curitiba, em km | IBGE (malha municipal) |

FONTE: O autor (2026), a partir das fontes indicadas.

A variável dependente é o logaritmo natural do salário. A escolha tem duas justificativas: o salário é sempre positivo e tem distribuição assimétrica à direita (distribuição descrita na seção de dados), e, com o logaritmo, o coeficiente de cada regressora indica, de forma aproximada, a variação relativa do salário (100·b %; o valor exato é (exp(b) − 1) × 100 %) [revisar: justificativa completa, com referência a GUJARATI, 2003, p. 207-208 e 449].

### 3.3 Estatísticas descritivas

A TABELA 2 apresenta as estatísticas descritivas das variáveis.

**TABELA 2 - Estatísticas descritivas (290 observações)**

| Variável | Média | Desvio-padrão | Mínimo | Máximo |
|---|---|---|---|
| Salário médio real (R$ de 2021) | 2.651,25 | 589,05 | 1.792,70 | 4.501,12 |
| ln do salário real | 7,8609 | 0,2046 | 7,4915 | 8,4121 |
| X2 escolaridade (%) | 15,2523 | 5,7988 | 2,7798 | 35,9181 |
| X3 industrialização (%) | 25,6705 | 16,4609 | −14,0686 | 67,5915 |
| X4 Gini setorial | 0,8537 | 0,0668 | 0,7328 | 0,9740 |
| X5 Selic real (% a.a.) | 2,2707 | 3,4752 | −5,1111 | 7,2824 |
| X6 distância (km) | 45,9174 | 23,0810 | 0,0000 | 94,8916 |

FONTE: O autor (2026), a partir dos dados do painel.

A FIGURA 1 mostra a distribuição espacial das variáveis em 2021, e a FIGURA 2 mostra a evolução das médias anuais das variáveis, a FIGURA 3 a distribuição do salário entre os municípios em cada ano e a FIGURA 4 a correlação entre as variáveis.

**FIGURA 1 - Distribuição espacial das variáveis centrais dos 29 municípios da RMC, 2021**

[imagem: figuras_graficos/figura01_mapa_rmc_2021_quatro_variaveis.png, proporção 1,07 (painel 2x2); largura 16 cm; a inserir na versão final]

FONTE: O autor (2026), a partir de RAIS, IBGE (SIDRA e malha municipal) e Banco Central. Barra de escala e seta do norte em cada painel; os números identificam os municípios, com legenda em figura própria (legenda_lista_municipios_vertical.png); o contorno preto destaca Curitiba.

**FIGURA 2 - Médias anuais das variáveis do modelo, RMC, 2012 a 2021**

[imagem: figuras_graficos/figura02_medias_anuais_variaveis_2012_2021.png, proporção 1,14; largura 16 cm (largura da mancha de texto), altura 14 cm; centralizada; a inserir na versão final]

FONTE: O autor (2026). A linha tracejada marca a divisão do período usada no teste de Chow.

**FIGURA 3 - Distribuição do salário médio real formal entre os municípios da RMC, por ano, 2012 a 2021**

[imagem: figuras_graficos/figura03_distribuicao_salario_por_municipio_e_ano.png, proporção 1,25; largura 16 cm, altura 12,8 cm; centralizada; a inserir na versão final]

FONTE: O autor (2026), a partir da RAIS (Ministério do Trabalho), deflacionada pelo IPCA (série 433, Banco Central), em R$ de 2021. A cor acompanha o valor do salário no eixo horizontal.

Em todos os anos, a maior parte dos municípios fica entre cerca de R$ 2.000 e R$ 3.000, com uma cauda à direita (o maior valor, R$ 4.501, é de Curitiba em 2017; FIGURA 3), o que mostra a assimetria à direita do salário.

**FIGURA 4 - Correlação de Pearson entre as variáveis do modelo, RMC, 2012 a 2021**

[imagem: figuras_graficos/figura04_matriz_correlacao_variaveis.png, proporção 1,20; largura 16 cm, altura 13,3 cm; centralizada; a inserir na versão final]

FONTE: O autor (2026). Como cada município aparece dez vezes, as 290 observações não são independentes.

Dois valores merecem nota. Em Araucária, o VAB da indústria é negativo em 2012 (−R$ 560,8 milhões) e 2013 (−R$ 246,4 milhões), como publicado pelo IBGE; o valor é mantido e marcado. Em Adrianópolis, a participação industrial passa de 7,1% (2014) para 45,5% (2015). O salto foi confirmado na fonte e, segundo a pesquisa feita para o trabalho, pode estar relacionado à fábrica de cimento inaugurada no município em dezembro de 2015. Essa relação não está confirmada, mas o emprego formal é compatível com ela: os vínculos da indústria extrativa (divisões 05 a 09 da CNAE) sobem de 66 em 2012 para 260 em 2015 e caem para 64 em 2017, quando os da divisão 23 (minerais não metálicos) saltam de 14 para 186; os da indústria de transformação (divisões 10 a 33) só crescem em 2017 (ver `fontes/ADRIANOPOLIS_PESQUISA.md`). A FIGURA 5 mostra Adrianópolis entre os municípios da RMC.

**FIGURA 5 - Capital humano e dominância industrial, RMC, 2012 a 2021 (painel A: escolaridade; painel B: VAB da indústria)**

[imagem: figuras_graficos/figura05_dispersao_escolaridade_dominancia_industrial.png, proporção 1,87; largura 16 cm, altura 8,6 cm; centralizada; a inserir na versão final]

FONTE: O autor (2026), a partir de RAIS, IBGE (SIDRA) e Banco Central. Os triângulos vermelhos são os dois valores negativos de Araucária; os rótulos de 2021 indicam Curitiba, Araucária, São José dos Pinhais, Adrianópolis e Doutor Ulysses.

### 3.4 Construção do Gini setorial

Para cada município e ano, cada divisão da CNAE recebe a participação x_i de seus vínculos ativos no total do município; divisões sem vínculo recebem zero. As 87 participações são ordenadas em ordem crescente, e o índice é calculado pela fórmula G = (2/n) Σ i·x_i − (n+1)/n, com n = 87 (HOFFMANN, 2006, p. 340-341; HASEGAWA, 2020, slides 21 e 22). O índice vai de 0 (vínculos igualmente distribuídos entre as divisões) a valores próximos de 1 (máximo de 86/87 = 0,9885). A medida é uma adaptação: Hoffmann a aplica a pessoas ou empresas, e aqui as unidades são divisões setoriais. Ela depende fortemente do número de divisões com vínculo (correlação de −0,95). Como verificação, o Gini foi calculado só com as divisões que têm vínculo; o coeficiente é −0,638 (p = 0,0011), com o mesmo sinal e significância.

A aplicação do Gini às divisões setoriais segue a fórmula discreta apresentada na aula sobre medidas de desigualdade (HASEGAWA, 2020, slides 21 e 22) e em Hoffmann (2006, cap. 17). Hoffmann (2006, cap. 17) define o índice discreto para qualquer variável ordenada e não negativa; a renda é apenas o exemplo mais usado. Aqui X_i é o número de vínculos de cada divisão, e o índice mede a dispersão relativa do emprego entre divisões. Essa leitura é uma adaptação: o princípio de Pigou-Dalton, que a aula usa para desigualdade entre pessoas (HASEGAWA, 2020), não se transfere diretamente para divisões setoriais. Por isso o Gini é lido como concentração setorial, e a adaptação é declarada como limitação (seção 5.7).

### 3.5 Procedimento de tratamento dos dados

O procedimento é executado por scripts em R, em ordem, com cache dos dados baixados (R CORE TEAM, 2026). Os testes usam os pacotes lmtest (ZEILEIS; HOTHORN, 2002), sandwich (ZEILEIS, 2004) e car (FOX; WEISBERG, 2019). Os passos são os seguintes.

1. **Coleta.** RAIS: microdados públicos do Ministério do Trabalho, baixados e processados localmente, de 2012 a 2021. VAB e PIB: SIDRA, tabela 5938. Selic e IPCA: séries 4390 e 433 do Banco Central. Malha municipal e composição da RMC: IBGE. Cada fonte é gravada uma vez e reutilizada nas execuções seguintes.
2. **Unidades.** A RMC é a composição oficial do IBGE (código 05501), com 29 municípios. O script compara o código e o nome de cada município com a lista canônica da RMC e interrompe a execução se houver divergência.
3. **Universo da RAIS.** Vínculos ativos em 31 de dezembro de cada ano, no município do estabelecimento [presunção da modelagem]. A divisão da CNAE 2.0 é formada pelos dois primeiros dígitos da classe.
4. **Salário nominal.** Média, entre os vínculos ativos com remuneração positiva, da remuneração média nominal do vínculo [presunção da modelagem].
5. **Salário real (Y).** Salário nominal multiplicado pelo fator de deflação, igual ao índice médio do IPCA de 2021 dividido pelo índice médio do ano. O índice é a série 433 acumulada, e o valor anual é a média dos 12 índices mensais [presunção da modelagem]. O resultado, em reais de 2021, entra em logaritmo natural.
6. **Escolaridade (X2).** X2 = 100 × (vínculos com superior completo, mestrado ou doutorado) / (vínculos ativos − vínculos com escolaridade ignorada) [presunção da modelagem].
7. **Industrialização (X3).** X3 = 100 × VAB da indústria / VAB total, com o VAB total igual à soma dos quatro setores publicados (agropecuária, indústria, serviços e administração pública). O script confere que essa soma coincide com o VAB total divulgado.
8. **Gini setorial (X4).** Cálculo descrito na seção 3.4. Vínculos sem divisão da CNAE válida ("ignorada") ficam fora do cálculo, e o número de divisões é fixo em 87.
9. **Selic real (X5).** A Selic do ano é a composição dos 12 valores mensais da série 4390, e o IPCA do ano, a composição dos 12 valores da série 433. A Selic real, em % ao ano, é X5 = [(1 + Selic/100) / (1 + IPCA/100) − 1] × 100 (equação de Fisher).
10. **Distância (X6).** Distância, em quilômetros, entre os centroides do município e de Curitiba, calculada após projetar a malha em SIRGAS 2000 / UTM zona 22S (EPSG 31982). Curitiba recebe o valor zero [presunção da modelagem: a coordenada do marco zero não foi localizada].
11. **Painel e validações.** O painel tem 29 municípios × 10 anos = 290 linhas. O script confere o número de linhas, relata valores ausentes, NaN e infinitos, converte as variáveis econômicas em numéricas e confere que o Gini está entre 0 e 1. Os valores negativos do VAB da indústria de Araucária são mantidos e marcados.

## 4 MODELO E MÉTODOS

### 4.1 Modelo

ln(salário real)_it = β0 + β1 X2_it + β2 X3_it + β3 X4_it + β4 X5_t + β5 X6_i + u_it    (1)

Em que ln(salário real)_it é o logaritmo natural do salário médio real do município i no ano t; X2 é a escolaridade; X3, a industrialização; X4, o Gini setorial; X5, a Selic real anual; X6, a distância a Curitiba; e u_it, o erro. A estimação é feita por mínimos quadrados ordinários com as 290 observações empilhadas, isto é, sem distinguir os municípios: o estimador é β̂ = (X'X)⁻¹ X'y, com k = 6 parâmetros (o intercepto e cinco coeficientes). A variância de β̂ usa a correção de White (HC1), V̂ = [n/(n − k)] (X'X)⁻¹ (Σ û_i² x_i x_i') (X'X)⁻¹, em que x_i é o vetor das variáveis do município e ano i e û_i, o resíduo. A estatística t de cada coeficiente é β̂_j dividido pelo seu erro-padrão de White, comparada à distribuição t com n − k = 284 graus de liberdade; o intervalo de confiança de 95% é β̂_j ± t(0,975; 284) × EP.

O modelo principal não inclui variáveis binárias de município nem métodos de dados em painel. Gujarati (2003, cap. 9) apresenta as binárias para regressoras qualitativas e a armadilha da variável dummy; o modelo com uma binária por município é o de covariância (ANCOVA) do mesmo capítulo. A exclusão decorre da própria especificação: a distância a Curitiba (X6) é constante no tempo e a Selic (X5) é igual em todos os municípios. Com binárias de município, X6 torna-se combinação linear das binárias, e seu coeficiente deixa de ser identificado (GUJARATI, 2003, cap. 16, p. 646). Por isso a heterogeneidade entre municípios é tratada como limitação (seção 5.7).

### 4.2 Testes e diagnósticos

Em cada teste, H0 e Ha são explicitadas e a decisão é tomada a 5%:

- **Multicolinearidade:** fator de inflação da variância (FIV), com limite de 10 (GUJARATI; PORTER, 2011 apud HASEGAWA, 2016a; conferido em GUJARATI, 2003, p. 390 do PDF). Objetivo: verificar se as regressoras são tão correlacionadas que inflacionam os erros-padrão.
- **Heterocedasticidade:** Breusch-Pagan-Godfrey (BREUSCH; PAGAN, 1979; KOENKER, 1981; GUJARATI; PORTER, 2011 apud HASEGAWA, 2016b), na versão estudentizada (n·R²; a versão ESS/2 de GUJARATI, 2003, p. 439 do PDF, dá 44,74, p < 0,0001, com a mesma decisão), com H0 de variância constante e Ha de variância que depende das regressoras, o teste geral de White (regressão auxiliar com os regressores, seus quadrados e produtos cruzados) e Goldfeld-Quandt (GUJARATI; PORTER, 2011 apud HASEGAWA, 2016b), com a amostra ordenada pela distância e, como verificação, por cada regressor, e fração central de 0,25 omitida (HASEGAWA, 2026b).
- **Normalidade dos resíduos:** Shapiro-Wilk (SHAPIRO; WILK, 1965), com H0 de normalidade e Ha de não normalidade, complementado pelo gráfico quantil-quantil (Q-Q). Quando a normalidade é rejeitada, a assimetria e a curtose são examinadas em conjunto pelo teste de Jarque-Bera (HASEGAWA, 2026a), que testa assimetria igual a zero e curtose igual a 3. A transformação logarítmica de Y, já adotada, é a correção indicada para assimetria à direita. Em amostras grandes, a rejeição pode refletir desvios sem importância prática (HASEGAWA, 2026a); por isso a não normalidade é tratada como limitação, e a inferência t e F é apoiada na aproximação de amostras grandes (seção 5.3).
- **Forma funcional:** RESET de Ramsey (RAMSEY, 1969; HASEGAWA, 2022; GUJARATI, 2003, cap. 13), com potências 2 e 3 dos valores ajustados, com H0 de forma linear correta. Como o RESET rejeita, o modelo é reestimado com os quadrados de X2 e X3 (centrados na média) e com o logaritmo dos vínculos ativos como controle de porte, e o RESET é repetido (TABELA 6); os resíduos são examinados contra cada regressor (FIGURA 7). Conforme a aula de especificação, a rejeição do RESET é tratada revisando a especificação, com termos quadráticos e variáveis omitidas (HASEGAWA, 2022). Esses ajustes são testados na TABELA 6; o modelo principal mantém a especificação definida antes dos resultados, e a rejeição é declarada como limitação (seção 5.3).
- **Estabilidade:** teste de Chow para quebra estrutural (CHOW, 1960; HASEGAWA, 2024), com o corte em 2017 escolhido a partir do gráfico das médias anuais (FIGURA 2), e em 2016 para comparação; teste LM de acréscimo da tendência linear do ano, que trata a tendência omitida como acréscimo de variável (HASEGAWA, 2022). O corte de 2017 foi escolhido pelo gráfico das médias anuais (FIGURA 2); o corte de 2016 é apresentado para comparação.
- **Autocorrelação:** Durbin-Watson (DURBIN; WATSON, 1950; 1951; GUJARATI; PORTER, 2011 apud HASEGAWA, 2017), com dL = 0,243 e dU = 2,822 da tabela D.5A de Gujarati (2003) (n = 10, k = 5, 5%), e Breusch-Godfrey de ordem 1 (BREUSCH, 1978; GODFREY, 1978; GUJARATI; PORTER, 2011 apud HASEGAWA, 2017), com o primeiro resíduo defasado preenchido com zero no teste principal, aplicados à série de cada município (APÊNDICE A). Como verificação, o Durbin-Watson também é calculado com os resíduos centrados na média de cada município, para separar a dependência de um ano para o seguinte da diferença persistente entre municípios.

As estatísticas e as regras de decisão de cada teste são as seguintes (n = 290, k = 6, salvo indicação):

- **FIV:** FIV_j = 1 / (1 − R²_j), em que R²_j vem da regressão da variável j sobre as demais. Decisão: FIV acima de 10 indica multicolinearidade.
- **Breusch-Pagan-Godfrey:** LM = n·R² da regressão auxiliar do quadrado dos resíduos sobre as regressoras (versão estudentizada), com distribuição qui-quadrado de 5 graus de liberdade. Rejeita H0 se o p-valor for menor que 5%.
- **Goldfeld-Quandt** (GOLDFELD; QUANDT, 1965): F = (SQR₂ / gl₂) / (SQR₁ / gl₁) entre as duas pontas da amostra ordenada por uma variável, em que gl = n_i − k de cada segmento (103 e 102 com a fração central de 0,25 omitida; HASEGAWA, 2026b); para a distância, Ha é que a variância cresce com ela; o mesmo teste unilateral, com Ha de variância crescente, é aplicado às demais ordenações (X2 a X5).
- **Shapiro-Wilk:** estatística W calculada sobre os resíduos (HASEGAWA, 2026a); rejeita a normalidade se o p-valor for menor que 5%. O gráfico Q-Q compara os quantis dos resíduos com os da normal.
- **RESET:** F do acréscimo das potências 2 e 3 dos valores ajustados ao modelo, com 2 e 282 graus de liberdade. Rejeita H0 (forma linear correta) se o p-valor for menor que 5%.
- **Chow:** F = [(SQR_R − SQR₁ − SQR₂) / k] / [(SQR₁ + SQR₂) / (n − 2k)], com SQR_R do modelo para todo o período e SQR₁ e SQR₂ dos modelos de 2012 a 2017 e de 2018 a 2021 (corte em 2017; o corte de 2016 compara 2012 a 2016 com 2017 a 2021); graus de liberdade 6 e 278. H0: os coeficientes são iguais nos dois períodos.
- **Durbin-Watson:** d = Σ_{t=2}^{10} (û_t − û_{t−1})² / Σ_{t=1}^{10} û_t², calculado com os resíduos de cada município. Zonas de decisão: d < dL, autocorrelação positiva; d > 4 − dL, autocorrelação negativa; dU < d < 4 − dU, não se rejeita a ausência de autocorrelação; nas demais, o teste é inconclusivo. Como dU = 2,822 é maior que 2, a zona de não rejeição é vazia para n = 10 e k' = 5. A tabela supõe uma regressão com 10 observações e 5 regressores; aqui os resíduos vêm do modelo de 290 observações, e dL e dU são aproximações. Pela relação aproximada d ≈ 2(1 − ρ), a mediana de 0,25 corresponde a ρ ≈ 0,87, enquanto a ρ auxiliar mediana é 0,73 (Apêndice A).
- **Breusch-Godfrey de ordem 1:** LM da regressão auxiliar do resíduo de cada município sobre uma constante e o resíduo defasado, com o primeiro resíduo defasado preenchido com zero (padrão do `lmtest`, usado no teste principal; HASEGAWA, 2026c), e distribuição qui-quadrado de 1 grau de liberdade. Como sensibilidade, a regressão usa n − p = 9 observações e estatística (n − p)·R², como em GUJARATI (2003, cap. 12). É uma versão reduzida do teste, sem os regressores, porque a série de cada município tem dez anos. Com preenchimento zero, rejeitam 3 municípios; com n − p, rejeitam 5, o que mostra a sensibilidade do teste com dez observações. Os resíduos entram centrados na média de cada município (regressão de e sobre uma constante); a centragem remove o nível de cada município e mede a dependência dentro da série, por isso o resultado não é diretamente comparável ao do Durbin-Watson, que usa os resíduos sem centrar.
- **White:** (WHITE, 1980) LM = n·R² da regressão auxiliar de û² sobre os regressores, seus quadrados e produtos cruzados (20 termos), com distribuição qui-quadrado de 20 graus de liberdade.
- **F geral com erro de White:** F = b'V⁻¹b / q, com b as q = 5 inclinações e V o bloco correspondente da matriz HC1.

### 4.3 Previsão

A previsão para 2021 é dentro da amostra, com a Selic observada e com a Selic ±1 ponto percentual. Como a previsão é do logaritmo, a média em reais é ŷ = exp(ln ŷ + s²/2), com s² a variância residual do modelo (0,0149), de modo que o fator de correção é exp(s²/2) = 1,0075 (WOOLDRIDGE, 2020). A correção supõe erros normais; como a normalidade é rejeitada, ela é aproximada. 

## 5 RESULTADOS E DISCUSSÃO

### 5.1 Coeficientes

A TABELA 3 apresenta as estimativas do modelo principal, com erros-padrão de White.

**TABELA 3 - Estimativas do modelo (1), erros-padrão de White (HC1), 290 observações**

| Variável | Coeficiente | EP (White) | t | p-valor | IC 95% |
|---|---|---|---|---|---|
| Intercepto | 8,1064 | 0,1533 | 52,8673 | < 0,0001 | [7,8046; 8,4082] |
| X2 escolaridade | 0,0150 | 0,0015 | 10,2496 | < 0,0001 | [0,0122; 0,0179] |
| X3 industrialização | 0,0055 | 0,0007 | 8,1330 | < 0,0001 | [0,0042; 0,0069] |
| X4 Gini setorial | −0,6548 | 0,1678 | −3,9014 | 0,0001 | [−0,9851; −0,3244] |
| X5 Selic real | 0,0065 | 0,0018 | 3,6585 | 0,0003 | [0,0030; 0,0101] |
| X6 distância | −0,0016 | 0,0005 | −2,9644 | 0,0033 | [−0,0026; −0,0005] |

FONTE: O autor (2026). R² ajustado = 0,6433; F geral = 105,2606 (gl 5 e 284), p < 0,0001.

O F geral com a matriz de White (HC1) é 92,8340 (gl 5 e 284; p < 0,0001), próximo do F clássico (105,26), e a conclusão é a mesma. Com erros clássicos, as conclusões dos coeficientes também são as mesmas: os p-valores são 0,0018 para a Selic e 0,0007 para a distância, e os demais são inferiores a 0,0001.

### 5.2 Hipóteses

A decisão de cada hipótese usa o teste t com erro de White, a 5%. Ressalva geral: as observações de um mesmo município não são independentes (72,9% da soma de quadrados dos resíduos está entre municípios), e o erro de White não trata essa dependência; os p-valores, sobretudo os de X5 (10 valores distintos) e X6 (29 valores), tendem a ser otimistas.

- **H1 (escolaridade, positiva):** rejeita-se H0 (p < 0,0001), com o sinal esperado. Coeficiente de +0,0150.
- **H2 (industrialização, positiva):** rejeita-se H0 (p < 0,0001), com o sinal esperado. Coeficiente de +0,0055.
- **H3 (diversificação, Gini negativo):** rejeita-se H0 no modelo principal (p = 0,0001), com o sinal esperado. Coeficiente de −0,6548; com as divisões com vínculo, −0,638 (p = 0,0011). Ressalva: com o logaritmo dos vínculos ativos como controle de porte, o coeficiente deixa de ser significativo e muda de sinal (seção 5.4); com o erro de Newey-West pela função padrão, o p-valor é 0,0718 (Apêndice A).
- **H4 (Selic, exploratória):** rejeita-se H0 (p = 0,0003), com coeficiente positivo de +0,0065 (cerca de 0,66% por ponto percentual). Ressalva: a Selic tem 10 valores distintos (um por ano), o que limita a precisão do coeficiente.
- **H5 (distância, negativa):** rejeita-se H0 no modelo principal (p = 0,0033), com o sinal esperado. Coeficiente de −0,0016 por km. Ressalva: com o controle de porte, o coeficiente cai para −0,0007 (p = 0,1748) e deixa de ser significativo (seção 5.4).

[revisar: interpretação econômica de cada sinal, inclusive a leitura da H4 e a relação entre H3 e a diversificação.]

### 5.3 Diagnósticos

A TABELA 4 resume os diagnósticos do modelo principal; o APÊNDICE D traz o Goldfeld-Quandt para as cinco ordenações.

**TABELA 4 - Diagnósticos do modelo principal, a 5%**

| Diagnóstico | Resultado | Decisão |
|---|---|---|
| FIV máximo | 2,3265 | sem multicolinearidade |
| Breusch-Pagan-Godfrey | LM = 11,8953 (gl 5), p = 0,0363 | rejeita homocedasticidade |
| White (20 termos) | 94,1532 (gl 20), p < 0,0001 | rejeita homocedasticidade |
| Goldfeld-Quandt (ordenado pela distância, unilateral) | F = 1,1596 (gl 103 e 102), p = 0,2275 | não rejeita |
| Goldfeld-Quandt (ordenado por X3) | F = 1,6365 (gl 103 e 102), p = 0,0067 | rejeita |
| Shapiro-Wilk (resíduos) | W = 0,8618, p < 0,0001 | rejeita normalidade |
| Jarque-Bera (assimetria e curtose) | JB = 514,4155 (gl 2), p < 0,0001 | rejeita normalidade |
| RESET | F = 14,4857 (gl 2 e 282), p < 0,0001 | rejeita forma linear |
| Chow (corte em 2017) | F = 1,6026 (gl 6 e 278), p = 0,1463 | não rejeita quebra |
| Chow (corte em 2016) | F = 1,7863, p = 0,1018 | não rejeita quebra |
| LM de acréscimo de tendência linear (ano) | LM = 0,3768 (gl 1), p = 0,5393 | não rejeita |
| Durbin-Watson por município | mediana 0,2504 | positiva em 14 de 29 municípios; 15 inconclusivos |
| Durbin-Watson com resíduos centrados por município | mediana 1,1598 | 1 município abaixo de dL |
| Breusch-Godfrey por município (preenchimento zero) | rejeita em 3 de 29 | APÊNDICE A |

FONTE: O autor (2026). Detalhes por município no APÊNDICE A.

A FIGURA 6 mostra o gráfico Q-Q dos resíduos.

**FIGURA 6 - Gráfico quantil-quantil dos resíduos do modelo principal**

[imagem: figuras_graficos/figura06_qq_residuos_modelo_principal.png, proporção 1,40; largura 16 cm, altura 11,4 cm; centralizada; a inserir na versão final]

FONTE: O autor (2026).

**Leitura dos diagnósticos.** Cada resultado muda a leitura dos coeficientes de uma forma específica:

- **Heterocedasticidade (rejeitada):** os estimadores de mínimos quadrados continuam não tendenciosos, mas perdem eficiência e os testes t e F usuais podem deixar de valer (HASEGAWA, 2016b; 2017). Por isso a inferência usa erros-padrão de White. O Breusch-Pagan e o White rejeitam a homocedasticidade; o Goldfeld-Quandt ordenado pela distância não rejeita, mas tem pouco poder quando a variância não cresce com essa variável, e ordenado pela industrialização (X3) ele rejeita (p = 0,0067), indício de que a variância dos resíduos está ligada à industrialização; das cinco ordenações, só essa rejeita.
- **Forma funcional (RESET rejeita):** a relação linear em logaritmo pode omitir termos ou variáveis (HASEGAWA, 2022). Os coeficientes são lidos como aproximações lineares. O porte do município explica parte da não linearidade: ao incluir o logaritmo dos vínculos ativos, o F do RESET cai de 14,49 para 3,98 e o R² ajustado sobe de 0,6433 para 0,6744, mas o RESET ainda rejeita (TABELA 6).
- **Autocorrelação positiva (14 de 29 municípios; 15 inconclusivos):** os estimadores de MQO deixam de ser eficientes, e a não tendenciosidade depende de as regressoras serem estritamente exógenas, condição que não se verifica com segurança aqui, a variância residual tende a ser subestimada e os testes t e F perdem validade (HASEGAWA, 2017). Como dU = 2,822 é maior que 2, a tabela D.5A não tem zona de não rejeição para n = 10 e k' = 5, e cada município fica em autocorrelação positiva ou inconclusivo; por isso há 15 inconclusivos. Parte da autocorrelação aparente vem de o modelo empilhado não captar diferenças persistentes entre municípios: em 16 dos 29 municípios os dez resíduos têm o mesmo sinal, o que ajuda a explicar por que o Durbin-Watson aponta 14 municípios e o Breusch-Godfrey 3. Com os resíduos centrados na média de cada município, o Durbin-Watson mediano passa de 0,25 para 1,16 e só 1 município fica abaixo de dL; 72,9% da soma de quadrados dos resíduos está entre municípios. Os valores dL e dU da tabela D.5A são aproximados neste caso: a tabela supõe uma regressão com 10 observações e 5 regressores, e os resíduos vêm do modelo de 290 observações, com X6 constante e X5 comum a todos os municípios.
- **Tendência omitida (LM):** o acréscimo do ano ao modelo principal dá LM = 0,377 (gl 1), p = 0,539, e não rejeita a ausência de tendência linear.
- **Estabilidade (Chow não rejeita em 2016 nem em 2017):** o teste, sob as hipóteses de variâncias iguais e erros independentes que este trabalho põe em dúvida, não indica mudança nos coeficientes entre os dois subperíodos; a leitura é cautelosa.

A cauda positiva dos resíduos vem de poucas observações: os cinco maiores resíduos são de Adrianópolis (2013 a 2015) e de Araucária (2012 e 2013), municípios com participação industrial atípica, e o maior em módulo é de 4,79 erros-padrão (Adrianópolis, 2014). A FIGURA 7 mostra os resíduos contra cada regressor.

**FIGURA 7 - Resíduos contra cada regressor, modelo principal**

[imagem: figuras_graficos/figura07_residuos_contra_cada_regressora.png, proporção 1,50; largura 16 cm, altura 10,7 cm; centralizada; a inserir na versão final]

FONTE: O autor (2026). A linha escura é uma suavização.

A rejeição da normalidade, mostrada na FIGURA 6, é tratada como limitação: a aproximação de amostras grandes dispensa a normalidade dos erros, mas exige observações independentes, o que só vale em parte aqui [revisar: a relação entre o tamanho da amostra e a validade dos testes, com referência]. A rejeição do RESET e a autocorrelação positiva são limitações do modelo. Essas duas rejeições são tratadas como limitações do modelo, nos termos das subseções anteriores; a leitura dos coeficientes considera a assimetria dos resíduos (Jarque-Bera, TABELA 4).

### 5.4 Robustez

Foram feitas três verificações. Primeira, o Gini calculado só com as divisões que têm vínculo mantém o sinal (−0,638; p = 0,0011). As outras duas estão na TABELA 5. Segunda, sem as duas observações de Araucária com VAB da indústria negativo (N = 288), o coeficiente do Gini passa de −0,6548 para −0,4992 e segue significativo (p = 0,0001), e os demais coeficientes mantêm sinal e significância. Terceira, o Gini setorial tem correlação de −0,88 com o logaritmo dos vínculos ativos do município, isto é, acompanha o porte; ao incluir esse logaritmo como controle, o coeficiente do Gini passa a +0,2579 (p = 0,1293) e o da distância deixa de ser significativo (p = 0,1748), enquanto escolaridade, industrialização e Selic mantêm sinal e significância.

**TABELA 5 - Robustez do Gini e da distância: controle de porte e exclusão de observações**

| Especificação | Gini setorial: coeficiente (p-valor) | Distância: coeficiente (p-valor) | N | R² ajustado |
|---|---|---|---|---|
| Modelo principal | −0,6548 (0,0001) | −0,0016 (0,0033) | 290 | 0,6433 |
| Mais o logaritmo dos vínculos ativos (porte) | +0,2579 (0,1293) | −0,0007 (0,1748) | 290 | 0,6744 |
| Sem as 2 observações com VAB da indústria negativo | −0,4992 (0,0001) | −0,0016 (0,0019) | 288 | 0,6831 |

FONTE: O autor (2026). Erros-padrão de White (HC1).

Assim, H3 se sustenta no modelo principal, mas não resiste ao controle do porte: a medida pode estar captando o tamanho do município e não apenas a diversificação. O porte não entra no modelo principal, por escolha do pesquisador: o Modelo 2 é o principal, e o porte é apresentado como sensibilidade. Como o RESET e o AIC melhoram com o porte (TABELA 6), a escolha é tratada como limitação.

A TABELA 6 repete os diagnósticos com termos adicionais, em resposta à rejeição do RESET.

**TABELA 6 - Reespecificação da forma funcional e do porte: ajuste e diagnósticos**

| Especificação | R² ajustado | AIC | RESET: F (p-valor) | Shapiro-Wilk: W | Gini: coeficiente (p-valor) |
|---|---|---|---|---|---|
| Modelo principal | 0,6433 | −388,3032 | 14,4857 (< 0,0001) | 0,8618 | −0,6548 (0,0001) |
| Mais quadrados de X2 e X3 (centrados) | 0,6678 | −406,9387 | 8,1197 (0,0004) | 0,9045 | −1,0152 (< 0,0001) |
| Mais ln dos vínculos ativos (porte) | 0,6744 | −413,7610 | 3,9843 (0,0197) | 0,8567 | +0,2579 (0,1293) |
| Quadrados de X2 e X3 e porte | 0,7041 | −439,5419 | 3,5914 (0,0288) | 0,8868 | +0,2019 (0,3246) |

FONTE: O autor (2026). O RESET rejeita a forma linear em todas as versões; a inclusão do porte reduz a estatística de 14,49 para 3,98, e os quadrados mais o porte, para 3,59; o Shapiro-Wilk rejeita a normalidade em todas.

O modelo principal permanece como o definido pelas hipóteses do trabalho; as versões ampliadas servem de sensibilidade. O porte melhora o ajuste e reduz a estatística do RESET, mas muda o resultado de H3.

### 5.5 Previsão de 2021

A TABELA 7 apresenta a previsão de 2021 para três cenários da Selic.

**TABELA 7 - Previsão da média do salário real em 2021, com correção de viés**

| Cenário | Selic (% a.a.) | Média prevista com correção (R$) |
|---|---|---|
| Selic observada | −5,11 | 2.621,97 |
| Selic +1 p.p. | −4,11 | 2.639,18 |
| Selic −1 p.p. | −6,11 | 2.604,87 |

FONTE: O autor (2026). Previsão dentro da amostra; correção de viés exp(s²/2) = 1,0075.

Os valores da TABELA 7 são médias das 29 previsões municipais, em reais, e não têm intervalo de confiança próprio. O intervalo a seguir refere-se a outro objeto: o salário médio previsto para um município com os regressores nas médias de 2021 (o ponto médio), que difere da média das previsões por causa da não linearidade do logaritmo e da retransformação sem correção. No ponto médio dos regressores de 2021 e no cenário base, a previsão de ln(salário) é 7,8505, ou R$ 2.567 por exp(), e o intervalo de 95% da média de ln(salário) vai de 7,8250 a 7,8760 com a matriz de White (R$ 2.502 a R$ 2.633) e de 7,8172 a 7,8838 com a matriz clássica (R$ 2.483 a R$ 2.654). Em municípios isolados a diferença pode ser maior: em Adrianópolis, o intervalo com White é de 7,7923 a 7,9346, contra 7,8072 a 7,9197 com a matriz clássica, e em 9 dos 29 municípios o intervalo com White é o mais largo. A correção de viés eleva a média em 0,75% em relação à previsão sem correção. A variação de ±1 ponto na Selic altera a previsão média em cerca de 0,66%. A correção exp(s²/2) é aproximada, porque a normalidade é rejeitada; o seu efeito sobre a média é de 0,75% (seção 4.3).

### 5.6 Discussão à luz da literatura

**Escolaridade (H1).** A associação positiva entre a proporção de vínculos com ensino superior e o salário médio é o resultado mais estável do trabalho: o coeficiente é 0,0150 no modelo principal (p < 0,0001) e mantém sinal e significância quando se controla o porte (seção 5.4). Ele está de acordo com a teoria do capital humano (BECKER, 1964; MINCER, 1974) e com os retornos elevados da educação no Brasil (BARBOSA FILHO; PESSÔA, 2008). A ordem de grandeza, cerca de 1,5% de salário para cada ponto percentual de graduados, é próxima à encontrada por Moretti (2004) para cidades norte-americanas, entre 0,4% e 1,9% conforme o grupo de escolaridade. A comparação exige cuidado: Moretti controla a escolaridade de cada trabalhador e isola o efeito externo; aqui, a variável dependente é o salário médio do município, e o coeficiente soma o efeito de composição, porque trabalhadores com nível superior ganham mais e elevam a média por definição, a eventuais transbordamentos. Os dados agregados não permitem separar as duas partes. O resultado também é compatível com a seleção espacial por qualificação de Combes, Duranton e Gobillon (2008).

**Participação industrial (H2).** A participação da indústria no VAB tem associação positiva e significativa, e mantém sinal e significância quando se controla o porte (seção 5.4). O resultado é coerente com os diferenciais de salário entre ramos de atividade documentados para o Brasil, em que indústrias de maior valor adicionado e conteúdo tecnológico pagam mais (ARBACHE; DE NEGRI, 2004), e que persistem depois do controle pelas características não observadas dos trabalhadores (FREGUGLIA; MENEZES-FILHO; SOUZA, 2007). Na RMC, os municípios com maior participação industrial, como Araucária e São José dos Pinhais (FIGURA 5), abrigam a refinaria e o complexo automobilístico descritos por Bittencourt (2003). Duas ressalvas limitam a leitura. O VAB inclui a remuneração dos empregados, o que cria uma ligação parcial e mecânica entre X3 e o salário. E a curvatura dos resíduos em relação a X3 (FIGURA 7), associada a observações extremas como as de Adrianópolis, indica que a relação não é linear em toda a amplitude da variável.

**Concentração setorial do emprego (H3).** No modelo principal, municípios com emprego mais concentrado em poucas divisões da CNAE pagam salários médios menores, em linha com a visão de que a variedade de atividades favorece o desempenho local (GLAESER et al., 1992) e com estudos brasileiros que relacionaram diversificação industrial e salários (GALINARI et al., 2007; DALBERTO; STADUTO, 2013). Esse resultado não resiste ao controle de porte. O Gini setorial tem correlação de −0,95 com o número de divisões com vínculo e de −0,88 com o logaritmo do número de vínculos, de modo que, na RMC, ele mede principalmente o tamanho do mercado de trabalho de cada município. Quando o porte entra na regressão, o coeficiente do Gini perde significância. Dalberto e Staduto (2013), que controlam o tamanho populacional, mantêm o índice de especialização com sinal negativo; a diferença de medida e de amostra impede comparar diretamente esse resultado com o Gini. A conclusão sobre H3 é, portanto, condicional: os dados mostram que municípios maiores e mais diversificados pagam mais, mas não permitem atribuir essa diferença à diversificação, e não ao porte.

**Taxa Selic real (H4).** O coeficiente da Selic real é positivo e significativo em todas as especificações. O sinal é contrário ao que o canal da atividade sugere (BANCO CENTRAL DO BRASIL, 1999), mas é o previsto pelo efeito composição: nos anos de juros reais altos, que se seguiram à recessão de 2015 e 2016, os vínculos de menor remuneração tendem a ser os primeiros a desaparecer, e o salário médio dos que permanecem sobe (SOLON; BARSKY; PARKER, 1994). Na RMC, 2021 é o ano de menor Selic real (−5,11%) e de queda do salário médio (FIGURA 2). A evidência sobre H4 é, contudo, mais frágil do que o valor-p sugere. A Selic real assume apenas dez valores, um por ano, e o coeficiente reflete a comparação entre anos, e não entre municípios. Variáveis agregadas incluídas em regressões com unidades menores tendem a ter erros-padrão de MQO subestimados, porque os erros das unidades observadas no mesmo período não são independentes (MOULTON, 1990). E a autocorrelação positiva dos resíduos dentro dos municípios agrava essa subestimação. O resultado é lido, portanto, como associação compatível com o efeito composição, e não como efeito dos juros sobre os salários.

**Distância a Curitiba (H5).** A distância ao polo associa-se negativamente ao salário médio no modelo principal, como preveem os modelos de centro e periferia (KRUGMAN, 1991) e a evidência de que o acesso ao mercado explica parte dos diferenciais salariais entre estados brasileiros (FALLY; PAILLACAR; TERRA, 2010). Assim como o Gini, a distância perde significância quando o porte entra no modelo, porque os municípios mais distantes de Curitiba são também os menores. Com o erro de Newey-West pela função padrão do pacote sandwich (NeweyWest, a usada no material do professor), o p-valor é 0,2645; com defasagem fixa de 5 é 0,143, e com defasagem 1 é 0,028. Por isso a distância é tratada como resultado instável. O resultado concorda com Combes, Duranton e Gobillon (2008), para quem o que sobra das diferenças espaciais depois do controle pela qualificação se deve sobretudo à densidade do emprego. Há ainda uma limitação de medida: a RAIS registra o vínculo no município do estabelecimento, e não no de residência; trabalhadores que moram no entorno e trabalham em Curitiba entram no salário médio de Curitiba. A distância capta, assim, a geografia dos empregos, e não a dos trabalhadores.

### 5.7 Limitações e pontos de atenção

Três pontos merecem atenção. Primeiro, a associação negativa entre o Gini setorial e o salário mantém o sinal nas duas definições da variável, mas depende da forma como ela é construída e não resiste ao controle do porte. Segundo, escolaridade, industrialização e distância têm sinais estáveis nas estimativas (a significância da distância não resiste ao controle de porte nem ao erro de Newey-West pela função padrão, p = 0,2645; Apêndice A), mas o modelo linear é rejeitado pelo RESET, e os coeficientes devem ser lidos como aproximações. Terceiro, o salto industrial de Adrianópolis em 2015 é um dado publicado, mas a causa não está confirmada; a fábrica de cimento inaugurada no município em dezembro de 2015 é uma hipótese plausível, não confirmada.

**Endogeneidade e variável omitida.** Há três razões para não ler os coeficientes como efeitos. Primeira, simultaneidade: salário e escolaridade se determinam juntos, porque municípios que pagam mais tendem a atrair trabalhadores mais escolarizados, e o VAB da indústria inclui a massa salarial do setor, o que liga X3 ao salário pela própria definição. Segunda, variável omitida: o porte do município tem correlação de −0,88 com o Gini e se associa ao salário, e sua inclusão muda o resultado de H3 (TABELA 5); outros fatores locais, como a composição por ocupação, não estão no modelo. Terceira, medição: a Selic real tem um só valor por ano e a distância é medida entre centroides. Sem instrumentos nem diferenças entre municípios no modelo, que ficam fora do escopo da disciplina, os resultados são associações, não efeitos causais. [revisar: interpretação a cargo do pesquisador.]

### 5.8 Contribuição do trabalho

O trabalho contribui em três pontos. O primeiro é um painel municipal da RMC para 2012 a 2021, com dados de quatro fontes oficiais combinados por uma rotina em R que refaz todos os resultados, o que permite a outros pesquisadores repetir e ampliar a análise. O segundo é a aplicação do índice de Gini à distribuição setorial do emprego como medida de diversificação (HOFFMANN, 2006; HASEGAWA, 2020), com a verificação empírica de que, dentro de uma região metropolitana, essa medida reflete sobretudo o porte do município. O terceiro é a evidência de que a associação positiva entre juros reais e salário médio formal, que contraria a intuição do canal da atividade, é compatível com o efeito composição descrito na literatura, e serve de alerta contra a leitura causal de variáveis macroeconômicas em painéis de municípios.

## 6 CONCLUSÃO

Este trabalho estimou a associação entre o salário médio real dos vínculos formais e cinco características dos 29 municípios da RMC, entre 2012 e 2021, por mínimos quadrados ordinários com erros-padrão de White. A escolaridade e a participação industrial têm associações estáveis, de acordo com a literatura sobre capital humano e diferenciais entre indústrias. A concentração setorial e a distância a Curitiba deixam de ser significativas com o controle de porte (a distância também com o erro de Newey-West pela função padrão), e a Selic real tem associação positiva compatível com o efeito composição, apoiada em dez valores anuais. Para H4, rejeita-se H0 de coeficiente nulo a 5% (p = 0,0003). As limitações de forma funcional, normalidade e autocorrelação, e a natureza associativa dos resultados, impedem leitura causal. Para pesquisas futuras, sugere-se usar microdados individuais da RAIS para separar o efeito de composição do retorno da escolaridade, e estender a análise a outras regiões metropolitanas. [revisar: fechamento a cargo do pesquisador.]

Quanto às hipóteses: H1 e H2 são confirmadas no modelo principal e nas verificações de robustez, com os sinais esperados. H3 é confirmada no modelo principal, mas não com o controle de porte nem com o erro de Newey-West pela função padrão (p = 0,0718). H4 é exploratória, com sinal positivo compatível com o efeito composição. H5 é confirmada no modelo principal, mas perde significância com o erro de Newey-West pela função padrão (p = 0,2645).

## REFERÊNCIAS

AGÊNCIA ESTADUAL DE NOTÍCIAS DO PARANÁ (AEN). Inauguração da fábrica de cimento em Adrianópolis. Curitiba, 17 dez. 2015. [título e data a conferir no documento]. Disponível em: https://arquivo2011.aen.pr.gov.br/sites/default/arquivos_restritos/files/documento/migrados/1712_adrianopolis_pos_e.doc. Acesso em: [data de acesso a confirmar].

ARBACHE, José Sergio; DE NEGRI, João Alberto. Filiação industrial e diferencial de salários no Brasil. *Revista Brasileira de Economia*, Rio de Janeiro, v. 58, n. 2, p. 159-184, 2004.

BANCO CENTRAL DO BRASIL. O mecanismo de transmissão da política monetária. *Relatório de Inflação*, Brasília, jun. 1999. Boxe.

BANCO CENTRAL DO BRASIL. *Sistema Gerenciador de Séries Temporais (SGS)*: séries 4390 (Selic acumulada no mês) e 433 (variação mensal do IPCA). Brasília: BCB, [ano a confirmar]. Disponível em: https://api.bcb.gov.br/dados/serie/bcdata.sgs.4390 e https://api.bcb.gov.br/dados/serie/bcdata.sgs.433. Acesso em: [data de acesso a confirmar].

BARBOSA FILHO, Fernando de Holanda; PESSÔA, Samuel de Abreu. Retorno da educação no Brasil. *Pesquisa e Planejamento Econômico*, Rio de Janeiro, v. 38, n. 1, p. 97-125, 2008.

BECKER, Gary S. *Human capital*: a theoretical and empirical analysis, with special reference to education. New York: National Bureau of Economic Research; Columbia University Press, 1964.

BITTENCOURT, J. T. Perfil produtivo e dinâmica espacial da Região Metropolitana de Curitiba: uma leitura a partir do desenvolvimento regional e das mudanças no padrão de produção. *Revista Paranaense de Desenvolvimento*, Curitiba, n. 105, p. 101-123, 2003.

BRASIL DE FATO. Moradores de Adrianópolis (PR) denunciam Supremo Secil Cimentos por poluição e estragos em casas. Brasil de Fato, 5 out. 2023. Disponível em: https://www.brasildefato.com.br/2023/10/05/moradores-de-adrianopolis-pr-denunciam-supremo-secil-cimentos-por-poluicao-e-estragos-em-casas. Acesso em: [data de acesso a confirmar].

BREUSCH, T. S. Testing for autocorrelation in dynamic linear models. *Australian Economic Papers*, v. 17, n. 31, p. 334-355, 1978.

BREUSCH, T. S.; PAGAN, A. R. A simple test for heteroscedasticity and random coefficient variation. *Econometrica*, v. 47, n. 5, p. 1287-1294, 1979.

CHOW, G. C. Tests of equality between sets of coefficients in two linear regressions. *Econometrica*, v. 28, n. 3, p. 591-605, 1960.

COMBES, Pierre-Philippe; DURANTON, Gilles; GOBILLON, Laurent. Spatial wage disparities: sorting matters! *Journal of Urban Economics*, v. 63, n. 2, p. 723-742, 2008.

DALBERTO, Cassiano Ricardo; STADUTO, Jefferson Andronio Ramundo. Uma análise das economias de aglomeração e seus efeitos sobre os salários industriais brasileiros. *Revista de Economia Contemporânea*, Rio de Janeiro, v. 17, n. 3, p. 539-569, set.-dez. 2013. DOI: 10.1590/s1415-98482013000300007. [leitura parcial da introdução e da metodologia; a tabela de regressão da seção 5 não foi conferida]

DURBIN, J.; WATSON, G. S. Testing for serial correlation in least squares regression: I. *Biometrika*, v. 37, n. 3/4, p. 409-428, 1950.

DURBIN, J.; WATSON, G. S. Testing for serial correlation in least squares regression: II. *Biometrika*, v. 38, n. 1/2, p. 159-178, 1951.

FALLY, Thibault; PAILLACAR, Rodrigo; TERRA, Cristina. Economic geography and wages in Brazil: evidence from micro-data. *Journal of Development Economics*, v. 91, n. 1, p. 155-168, 2010.

FOX, J.; WEISBERG, S. *An R companion to applied regression*. 3. ed. Thousand Oaks: Sage, 2019.

FREGUGLIA, Ricardo da Silva; MENEZES-FILHO, Naercio Aquino; SOUZA, Daniel Barros de. Diferenciais salariais inter-regionais, interindustriais e efeitos fixos individuais: uma análise a partir de Minas Gerais. *Estudos Econômicos*, São Paulo, v. 37, n. 1, p. 129-150, 2007.

GALINARI, Rangel; CROCCO, Marcelo Ananias; LEMOS, Mauro Borges; BASQUES, Maria Fernanda Duarte. O efeito das economias de aglomeração sobre os salários industriais: uma aplicação ao caso brasileiro. *Revista de Economia Contemporânea*, Rio de Janeiro, v. 11, n. 3, p. 391-420, set./dez. 2007. Disponível em: https://revistas.ufrj.br/index.php/rec/article/download/20044/11629/46625. Acesso em: [data de acesso a confirmar].

GLAESER, Edward L. et al. Growth in cities. *Journal of Political Economy*, v. 100, n. 6, p. 1126-1152, 1992.

GODFREY, L. G. Testing against general autoregressive and moving average error models when the regressors include lagged dependent variables. *Econometrica*, v. 46, n. 6, p. 1293-1301, 1978.

GOLDFELD, S. M.; QUANDT, R. E. Some tests for homoscedasticity. *Journal of the American Statistical Association*, v. 60, n. 310, p. 539-547, 1965.

GONÇALVES, Eduardo; CUNHA, Ronan. Intensidade tecnológica industrial, externalidades locais e produtividade urbana: uma análise por cidades brasileiras no período 2000-2010. *Revista Econômica do Nordeste*, Fortaleza, v. 46, n. 3, p. 41-60, jul.-set. 2015. Texto disponível em referencias_baixadas/.

GUJARATI, Damodar N. *Basic econometrics*. 4. ed. Boston: McGraw-Hill/Irwin, 2003. [PDF local consultado; a 4ª edição tem Gujarati como único autor; páginas citadas são do PDF.]

HASEGAWA, Marcos Minoru. *Multicolinearidade*. Slides de aula. Curitiba: Universidade Federal do Paraná, Curso de Ciências Econômicas, 10 nov. 2016a. Baseado em Gujarati e Porter (2011, cap. 10).

HASEGAWA, Marcos Minoru. *Heterocedasticidade*. Slides de aula. Curitiba: Universidade Federal do Paraná, Curso de Ciências Econômicas, 17 nov. 2016b. Baseado em Gujarati e Porter (2011, cap. 11).

HASEGAWA, Marcos Minoru. *Autocorrelação*. Slides de aula. Curitiba: Universidade Federal do Paraná, Curso de Ciências Econômicas, 9 out. 2017. Baseado em Gujarati e Porter (2011, cap. 12; o título do slide indica cap. 11, mas as figuras são do cap. 12).

HASEGAWA, Marcos Minoru. *Medidas de desigualdade*: Hoffmann (2006, cap. 17). Slides de aula, disciplina Estatística Econômica e Introdução à Econometria. Curitiba: Universidade Federal do Paraná, Curso de Ciências Econômicas, 6 nov. 2020. 61 slides.

HASEGAWA, Marcos Minoru. *Modelagem: especificação e diagnóstico*. Slides de aula. Curitiba: Universidade Federal do Paraná, Curso de Ciências Econômicas, 8 maio 2022. Baseado em Gujarati e Porter (2011, cap. 13).

HASEGAWA, Marcos Minoru. *Teste de Chow*. Slides de aula. Curitiba: Universidade Federal do Paraná, Curso de Ciências Econômicas, 30 out. 2024. Baseado em Gujarati e Porter (2011, cap. 8).

HASEGAWA, Marcos Minoru. *Testes de normalidade dos resíduos em modelos de regressão linear*. Curitiba: Universidade Federal do Paraná, 2026a. Material didático da disciplina SE614 Econometria I.

HASEGAWA, Marcos Minoru. *Testes de heterocedasticidade nos resíduos de modelos de regressão linear*. Curitiba: Universidade Federal do Paraná, 2026b. Material didático da disciplina SE614 Econometria I.

HASEGAWA, Marcos Minoru. *Testes de autocorrelação nos resíduos de modelos de regressão linear*. Curitiba: Universidade Federal do Paraná, 2026c. Material didático da disciplina SE614 Econometria I.

HASEGAWA, Marcos Minoru. *Trabalho final de Econometria I*: orientações. Curitiba: Universidade Federal do Paraná, 2026d. Apresentação de slides (PowerPoint), SE614 Econometria I.

HASEGAWA, Marcos Minoru. *Roteiro para o trabalho final*: SE614 Econometria I, segundo semestre de 2026. Curitiba: Universidade Federal do Paraná, 2026e. Documento de texto.

HOFFMANN, Rodolfo. *Estatística para economistas*. 4. ed. rev. e ampl. São Paulo: Pioneira Thomson Learning, 2006. Cap. 17, Medidas de desigualdade. [editora a confirmar: catálogos indicam Cengage Learning para a mesma edição, ISBN 9788522104949.]

IBGE. *Localidades*: composição da Região Metropolitana de Curitiba (código 05501). API de localidades. Rio de Janeiro: IBGE, [ano a confirmar]. Disponível em: https://servicodados.ibge.gov.br/api/v1/localidades/. [endereço exato a confirmar]. Acesso em: [data de acesso a confirmar].

IBGE. *Malhas municipais*. API de malhas. Rio de Janeiro: IBGE, [ano a confirmar]. Disponível em: https://servicodados.ibge.gov.br/api/v3/malhas/estados/41?intrarregiao=municipio. Acesso em: [data de acesso a confirmar].

IBGE. *Produto Interno Bruto dos Municípios*: tabela 5938. Sistema IBGE de Recuperação Automática (SIDRA). Rio de Janeiro: IBGE, [ano da última revisão a confirmar]. Disponível em: https://sidra.ibge.gov.br/tabela/5938. Acesso em: [data de acesso a confirmar].

KOENKER, R. A note on studentizing a test for heteroscedasticity. *Journal of Econometrics*, v. 17, n. 1, p. 107-112, 1981.

KRUGMAN, Paul. Increasing returns and economic geography. *Journal of Political Economy*, v. 99, n. 3, p. 483-499, 1991.

LIMA, J. F.; BIDARRA, B. S. Concentração e desigualdade na Região Metropolitana de Curitiba. *urbe. Revista Brasileira de Gestão Urbana*, Curitiba, v. 11, e20170137, 2019.

MINCER, Jacob. *Schooling, experience, and earnings*. New York: National Bureau of Economic Research; Columbia University Press, 1974.

MINISTÉRIO DO TRABALHO. *Relação Anual de Informações Sociais (RAIS)*: microdados públicos, 2012 a 2021. Brasília: MTE, [ano a confirmar]. Disponível em: ftp://ftp.mtps.gov.br/pdet/microdados/RAIS/. Acesso em: [data de acesso a confirmar].

MORETTI, Enrico. Estimating the social return to higher education: evidence from longitudinal and repeated cross-sectional data. *Journal of Econometrics*, v. 121, n. 1-2, p. 175-212, 2004.

MOULTON, Brent R. An illustration of a pitfall in estimating the effects of aggregate variables on micro units. *The Review of Economics and Statistics*, v. 72, n. 2, p. 334-338, 1990.

NEWEY, W. K.; WEST, K. D. A simple, positive semi-definite, heteroskedasticity and autocorrelation consistent covariance matrix. *Econometrica*, v. 55, n. 3, p. 703-708, 1987.

OLIVEIRA, A. S. A.; HASEGAWA, M. M.; THOMAZ, R. A. Gastos públicos e crescimento econômico: uma análise para os municípios paranaenses. *Revista Brasileira de Estudos Regionais e Urbanos*, v. 12, n. 4, p. 397-416, 2018.

R CORE TEAM. *R: a language and environment for statistical computing*. Vienna: R Foundation for Statistical Computing, 2026. Disponível em: https://www.R-project.org/. Acesso em: [data de acesso a confirmar].

RAMSEY, J. B. Tests for specification errors in classical linear least-squares regression analysis. *Journal of the Royal Statistical Society: Series B*, v. 31, n. 2, p. 350-371, 1969.

SHAPIRO, S. S.; WILK, M. B. An analysis of variance test for normality (complete samples). *Biometrika*, v. 52, n. 3/4, p. 591-611, 1965.

SOLON, Gary; BARSKY, Robert; PARKER, Jonathan A. Measuring the cyclicality of real wages: how important is composition bias? *The Quarterly Journal of Economics*, v. 109, n. 1, p. 1-25, 1994.

WHITE, H. A heteroskedasticity-consistent covariance matrix estimator and a direct test for heteroskedasticity. *Econometrica*, v. 48, n. 4, p. 817-838, 1980.

WOOLDRIDGE, Jeffrey M. *Introductory econometrics*: a modern approach. 7. ed. Boston: Cengage Learning, 2020.

ZEILEIS, A. Econometric computing with HC and HAC covariance matrix estimators. *Journal of Statistical Software*, v. 11, n. 10, p. 1-17, 2004.

ZEILEIS, A.; HOTHORN, T. Diagnostic checking in regression relationships. *R News*, v. 2, n. 3, p. 7-10, 2002.

## APÊNDICE A - Autocorrelação por município (Durbin-Watson e Breusch-Godfrey)

Objetivo: verificar a autocorrelação dos resíduos dentro de cada município, na série de 10 anos. Durbin-Watson com H0 de ausência de autocorrelação positiva, com dL = 0,243 e dU = 2,822 (n = 10, k = 5, 5%); Breusch-Godfrey de ordem 1, com H0 de ausência de autocorrelação de ordem 1, a 5%, com o primeiro resíduo defasado preenchido com zero (teste principal) e, como sensibilidade, com n − p observações e estatística (n − p)·R², como no Gujarati. Como dU > 2, a zona de não rejeição do Durbin-Watson é vazia: cada município fica em autocorrelação positiva ou em inconclusivo.

**QUADRO A.1 - Durbin-Watson e Breusch-Godfrey por município**

| Município | DW | Decisão (DW) | Breusch-Godfrey p | Decisão (BG) |
|---|---|---|---|---|
| Adrianópolis | 0,0838 | positiva | 0,0223 | rejeita H0 |
| Agudos do Sul | 0,3703 | inconclusiva | 0,8645 | não rejeita H0 |
| Almirante Tamandaré | 0,0776 | positiva | 0,6644 | não rejeita H0 |
| Araucária | 0,1142 | positiva | 0,0238 | rejeita H0 |
| Balsa Nova | 0,7827 | inconclusiva | 0,3380 | não rejeita H0 |
| Bocaiúva do Sul | 0,6941 | inconclusiva | 0,4167 | não rejeita H0 |
| Campina Grande do Sul | 0,0909 | positiva | 0,6055 | não rejeita H0 |
| Campo do Tenente | 0,5543 | inconclusiva | 0,0506 | não rejeita H0 |
| Campo Largo | 0,0690 | positiva | 0,4231 | não rejeita H0 |
| Campo Magro | 0,5339 | inconclusiva | 0,1150 | não rejeita H0 |
| Cerro Azul | 0,2081 | positiva | 0,0510 | não rejeita H0 |
| Colombo | 0,2745 | inconclusiva | 0,2648 | não rejeita H0 |
| Contenda | 1,5334 | inconclusiva | 0,8594 | não rejeita H0 |
| Curitiba | 0,0751 | positiva | 0,1735 | não rejeita H0 |
| Fazenda Rio Grande | 0,2504 | inconclusiva | 0,5214 | não rejeita H0 |
| Itaperuçu | 0,6567 | inconclusiva | 0,3814 | não rejeita H0 |
| Lapa | 0,8421 | inconclusiva | 0,7205 | não rejeita H0 |
| Mandirituba | 0,1438 | positiva | 0,1361 | não rejeita H0 |
| Piên | 0,7010 | inconclusiva | 0,0487 | rejeita H0 |
| Pinhais | 0,7376 | inconclusiva | 0,1666 | não rejeita H0 |
| Piraquara | 0,0850 | positiva | 0,1142 | não rejeita H0 |
| Quatro Barras | 0,2012 | positiva | 0,6800 | não rejeita H0 |
| Quitandinha | 0,1255 | positiva | 0,5017 | não rejeita H0 |
| Rio Branco do Sul | 0,0853 | positiva | 0,9413 | não rejeita H0 |
| Rio Negro | 0,0758 | positiva | 0,3751 | não rejeita H0 |
| São José dos Pinhais | 0,0477 | positiva | 0,1623 | não rejeita H0 |
| Tijucas do Sul | 1,2783 | inconclusiva | 0,4325 | não rejeita H0 |
| Tunas do Paraná | 0,7583 | inconclusiva | 0,0543 | não rejeita H0 |
| Doutor Ulysses | 0,6755 | inconclusiva | 0,8327 | não rejeita H0 |

FONTE: O autor (2026), a partir de `resultados_econometricos/autocorrelacao_por_municipio.csv`.
**TABELA A.2 - Erros-padrão de White (HC1) e de Newey-West, modelo principal (painel ordenado por município e ano)**

| Variável | EP (White) | p (White) | p (Newey-West, função padrão) | p (Newey-West, defasagem 5) | p (Newey-West, defasagem 1) |
|---|---|---|---|---|---|
| Intercepto | 0,1533 | < 0,0001 | < 0,0001 | < 0,0001 | < 0,0001 |
| X2 escolaridade | 0,0015 | < 0,0001 | < 0,0001 | < 0,0001 | < 0,0001 |
| X3 industrialização | 0,0007 | < 0,0001 | < 0,0001 | < 0,0001 | < 0,0001 |
| X4 Gini setorial | 0,1678 | 0,0001 | 0,0718 | 0,0254 | 0,0026 |
| X5 Selic real | 0,0018 | 0,0003 | 0,0068 | 0,0035 | 0,0022 |
| X6 distância | 0,0005 | 0,0033 | 0,2645 | 0,1434 | 0,0276 |

FONTE: O autor (2026), a partir de `resultados_econometricos/autocorrelacao_newey_west.csv`. Estimativas de MQO iguais às da TABELA 3; só os erros-padrão mudam.


Como verificação, os erros-padrão de Newey-West (HAC) são apresentados na TABELA A.2; a verificação aplica o estimador ao painel empilhado, ordenado por município, e é portanto uma aproximação. A correção não é aplicada ao modelo principal: com dez observações por município, o resultado depende da defasagem (função padrão do sandwich: distância com p = 0,2645; defasagem fixa de 5: p = 0,143; defasagem 1: p = 0,028). Prais-Winsten e Cochrane-Orcutt não são aplicados, porque exigem regressores estritamente exógenos, o que não se sustenta quando o nível persistente de cada município pode estar correlacionado com as variáveis do modelo (HASEGAWA, 2026c).

## APÊNDICE B - Municípios da RMC (código IBGE)

Adrianópolis (4100202); Agudos do Sul (4100301); Almirante Tamandaré (4100400); Araucária (4101804); Balsa Nova (4102307); Bocaiúva do Sul (4103107); Campina Grande do Sul (4104006); Campo do Tenente (4104105); Campo Largo (4104204); Campo Magro (4104253); Cerro Azul (4105201); Colombo (4105805); Contenda (4106209); Curitiba (4106902); Fazenda Rio Grande (4107652); Itaperuçu (4111258); Lapa (4113205); Mandirituba (4114302); Piên (4119103); Pinhais (4119152); Piraquara (4119509); Quatro Barras (4120804); Quitandinha (4121208); Rio Branco do Sul (4122206); Rio Negro (4122305); São José dos Pinhais (4125506); Tijucas do Sul (4127601); Tunas do Paraná (4127882); Doutor Ulysses (4128633).

FONTE: O autor (2026), a partir da API de localidades do IBGE (composição oficial da RMC, código 05501).

## APÊNDICE C - Memorial do modelo principal

Resumo do memorial matricial (arquivo completo em `resultados_econometricos/memorial_modelo_2.txt`). No memorial, os coeficientes seguem a numeração do Gujarati, com b1 igual ao intercepto: b1 = β0, b2 = β1 (X2), e assim por diante. O estimador é b = (X'X)⁻¹X'y; a variância residual é s² = SQR/(n − k) = 4,2408/284 = 0,0149; R² = 0,6495 e R² ajustado = 0,6433.

**QUADRO C.1 - Análise de variância do modelo principal**

| Fonte | gl | Soma de quadrados | Quadrado médio | F | F crítico (5%) |
|---|---|---|---|---|---|
| Regressão | 5 | 7,8590 | 1,5718 | 105,2606 | 2,2458 |
| Resíduo | 284 | 4,2408 | 0,0149 | | |
| Total | 289 | 12,0998 | | | |

**QUADRO C.2 - Determinação parcial e multicolinearidade**

| Variável | t (erro clássico) | R² parcial | Tolerância | FIV |
|---|---|---|---|---|
| X2 escolaridade | 11,2380 | 0,3078 | 0,8580 | 1,1655 |
| X3 industrialização | 11,8368 | 0,3304 | 0,8744 | 1,1436 |
| X4 Gini setorial | −3,9922 | 0,0531 | 0,4298 | 2,3265 |
| X5 Selic real | 3,1535 | 0,0338 | 0,9940 | 1,0060 |
| X6 distância | −3,4168 | 0,0395 | 0,4518 | 2,2133 |

**QUADRO C.3 - F incremental por bloco de variáveis, com erro clássico e com erro de White**

| Bloco excluído | Restrições | SQR restrita | SQR irrestrita | F (clássico) | F crítico (5%) | p-valor | F (White) | p-valor (White) |
|---|---|---|---|---|---|---|---|---|
| X2 | 1 | 6,1267 | 4,2408 | 126,2934 | 3,8744 | < 0,0001 | 105,0537 | < 0,0001 |
| X3 e X4 | 2 | 7,2181 | 4,2408 | 99,6913 | 3,0276 | < 0,0001 | 98,3401 | < 0,0001 |
| X5 | 1 | 4,3893 | 4,2408 | 9,9445 | 3,8744 | 0,0018 | 13,3844 | 0,0003 |
| X6 | 1 | 4,4151 | 4,2408 | 11,6742 | 3,8744 | 0,0007 | 8,7878 | 0,0033 |

O F de White é o de Wald, F = (Rb)'(RVR')⁻¹(Rb)/q, com V a matriz HC1.

**QUADRO C.4 - Erro-padrão clássico e de White (HC1)**

A matriz de White é V = [n/(n − k)] (X'X)⁻¹ (Σ û_i² x_i x_i') (X'X)⁻¹, com n/(n − k) = 290/284 = 1,0211. O erro-padrão de cada coeficiente é a raiz do elemento correspondente da diagonal.

| Termo | EP clássico | EP de White | Razão (White/clássico) |
|---|---|---|---|
| Intercepto | 0,13557 | 0,15333 | 1,1310 |
| X2 escolaridade | 0,00134 | 0,00147 | 1,0964 |
| X3 industrialização | 0,00047 | 0,00068 | 1,4554 |
| X4 Gini setorial | 0,16402 | 0,16783 | 1,0233 |
| X5 Selic real | 0,00207 | 0,00179 | 0,8620 |
| X6 distância | 0,00046 | 0,00053 | 1,1526 |

FONTE: O autor (2026), a partir de `resultados_econometricos/memorial_modelo_2_*.csv` e `f_incremental_robusto.csv` (quadros C.1 a C.3) e de `coeficientes_modelos.csv` (quadro C.4). Erros clássicos, salvo indicação; o quadro C.4 traz cinco casas decimais para mostrar a diferença entre as matrizes.

## APÊNDICE D - Teste de Goldfeld-Quandt por ordenação

Objetivo: verificar se a variância dos resíduos cresce com cada regressor, com a amostra ordenada pela variável e a fração central de 0,25 omitida. H0: variâncias iguais nos dois segmentos; Ha: variância maior no segmento de maior valor da variável de ordenação. Teste unilateral a 5%.

**QUADRO D.1 - Goldfeld-Quandt por variável de ordenação**

| Ordenação | F | gl (segmentos) | p-valor | Decisão |
|---|---|---|---|---|
| X2 escolaridade | 0,8484 | 103; 102 | 0,7968 | não rejeita H0 |
| X3 industrialização | 1,6365 | 103; 102 | 0,0067 | rejeita H0 |
| X4 Gini setorial | 1,1020 | 103; 102 | 0,3120 | não rejeita H0 |
| X5 Selic real | 1,1046 | 103; 102 | 0,3079 | não rejeita H0 |
| X6 distância | 1,1596 | 103; 102 | 0,2275 | não rejeita H0 |

FONTE: O autor (2026), a partir de `resultados_econometricos/testes_heterocedasticidade_complementares.csv`.

