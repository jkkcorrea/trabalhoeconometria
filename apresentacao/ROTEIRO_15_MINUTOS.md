# Roteiro da apresentação de 15 minutos (5 pessoas × 3 minutos)

Integrantes: João Kleber Kleis Correa (GRR 20231134); Lucas Gabriel da Silva Fernandes (GRR 20231143); Guilherme Vieira Martins (GRR 20231093); Vitor José da Silva Oliveira (GRR 20245416); Marcos Felipe Lopes Rodrigues (GRR 20242677).

Data da apresentação: 29 de novembro de 2026. Base: artigo `artigo/ARTIGO_rascunho_v2.md` e envio `envio_professor/`. Os números estão conferidos na tabela final deste arquivo. Cada fala está escrita para ser dita em cerca de 330 palavras (3 minutos). Quem apresenta pode reescrever no próprio tom, desde que mantenha os números e as ressalvas.

**Divisão e tempo:** João (0:00 a 3:00), Marcos (3:00 a 6:00), Guilherme (6:00 a 9:00), Lucas (9:00 a 12:00), Vitor (12:00 a 15:00). Troca de slide: três a seis slides por pessoa. Os slides estão no artefato de Slides, na ordem abaixo (19 slides, na ordem numerada neste roteiro).

**Regra geral:** uma mensagem por slide. Os coeficientes são associações: nunca "efeito" nem "causa". Dizer "está associado a". Quando o número tiver quatro casas no artigo, falar com duas casas e dizer o valor exato só se perguntarem.

---

## Bloco 1 — Introdução e hipóteses (0:00 a 3:00) — João Kleber Kleis Correa

**Slides que lê:** 1 (título), 2 (pergunta) e 3 (hipóteses).

**Slide 1, título.** Salário médio real formal e estrutura produtiva dos municípios da RMC, 2012 a 2021.

*Fala:* "Somos o grupo de Econometria I da UFPR. Este trabalho estima a associação entre o salário médio real formal e a estrutura produtiva dos 29 municípios da Região Metropolitana de Curitiba, de 2012 a 2021. Eu sou o João. Apresento a pergunta e as hipóteses, e depois passo a palavra aos colegas."

**Slide 2, pergunta.** "Por que o salário médio formal varia tanto dentro de uma mesma região metropolitana?" O salário médio real foi de R$ 1.792,70 no menor município e de R$ 4.501,12 no maior, entre 2012 e 2021.

*Fala:* "Essa diferença é grande. A pergunta do trabalho é se a estrutura produtiva de cada município, descrita por escolaridade, indústria, diversificação setorial, juros e distância a Curitiba, se associa a esse salário. Um cuidado desde o começo: o trabalho mede associações. Não afirmamos que um fator causa o salário."

**Slide 3, hipóteses.** Cinco hipóteses, uma por variável: H1 escolaridade (sinal positivo); H2 indústria no valor adicionado (positivo); H3 concentração setorial, pelo Gini (negativo); H4 Selic real (sem sinal definido); H5 distância a Curitiba (negativo).

*Fala:* "São cinco hipóteses. Escolaridade e indústria devem se associar positivamente ao salário. Para a concentração setorial, medida por um índice de Gini, o sinal esperado é negativo: quanto mais o emprego se espalha entre setores, menor o índice, e mais diversificação deve associar-se a salário maior. A Selic é a única sem sinal definido antes da estimação; ela é exploratória. A distância deve ter sinal negativo. Para cada teste, a hipótese nula é que o coeficiente não tem o sinal esperado: H0 é β ≤ 0 para escolaridade e indústria, e β ≥ 0 para o Gini e a distância; a alternativa é o sinal esperado, e o teste é unilateral. Para a Selic, sem sinal definido, a hipótese nula é coeficiente zero, contra a alternativa de coeficiente diferente de zero, e o teste é bilateral. A Marcos apresenta os dados e a literatura."

*Passagem:* "A Marcos mostra a literatura e os dados."

---

## Bloco 2 — Revisão da literatura e dados (3:00 a 6:00) — Marcos Felipe Lopes Rodrigues

**Slides que lê:** 4 (literatura), 5 (dados), 6 (mapa) e 7 (gráfico no tempo).

**Slide 4, literatura.** Tabela com os blocos de H1 a H5 e um estudo central por bloco: Becker (1964) e Mincer (1974), com Moretti (2004), para escolaridade; Arbache e De Negri (2004) para a indústria; Glaeser et al. (1992) e Gonçalves e Cunha (2015) para diversificação; Solon, Barsky e Parker (1994) para juros e composição; Krugman (1991) e Fally, Paillacar e Terra (2010) para localização.

*Fala:* "A literatura espera sinais para quatro das cinco variáveis. Para escolaridade, a teoria do capital humano, com Becker e Mincer, e Moretti, que mostra transbordamento de graduados para cidades. Para a indústria, Arbache e De Negri encontram diferenciais de salário entre setores. Para a diversificação, a evidência é mista: Glaeser e colegas acham que a variedade favorece o emprego, e os estudos brasileiros não são unânimes. Para juros, Solon, Barsky e Parker mostram que o salário médio sobe nas retrações, porque saem os vínculos de menor salário: é o efeito composição. Para localização, Krugman e Fally e coautores ligam o acesso ao mercado a salários maiores."

*Cuidado:* Galinari et al. (2007) e Dalberto e Staduto (2013) aparecem no artigo, mas o texto completo não foi lido por todos. Não atribua a eles resultados específicos na apresentação.

**Slide 5, dados.** 29 municípios × 10 anos = 290 observações, em painel balanceado. Fontes: RAIS (salário, escolaridade e setor), SIDRA tabela 5938 (valor adicionado por setor), Banco Central (Selic e IPCA) e IBGE (malha municipal e distância).

*Fala:* "São 290 observações: 29 municípios por 10 anos, em painel balanceado. Os dados vêm de quatro fontes oficiais. A RAIS dá salário, escolaridade e setor de emprego. A SIDRA dá o valor adicionado por setor, que usamos para a indústria. O Banco Central dá a Selic e o IPCA. O IBGE dá a malha municipal, com a distância a Curitiba. Os valores estão em reais de 2021."

*Escolhas do pesquisador, a dizer em voz alta:* o período de 2012 a 2021; os valores em reais de 2021; a deflação pela média anual do IPCA; Curitiba com distância zero, porque a coordenada oficial do marco zero não foi localizada. O início em 2012 é escolha do pesquisador: a RAIS foi baixada e conferida para esses anos, e 2022 ficou de fora porque o IBGE publicava só o PIB total para aquele ano. Se perguntarem por que 2012, responda isso e diga que anos anteriores não foram analisados.

**Slide 6, mapa.** Mapa dos 29 municípios em 2021: salário, escolaridade, dominância industrial e concentração setorial, com Curitiba destacada e escala e seta do norte em cada painel.

*Fala:* "Este é o mapa de 2021. Cada painel tem a sua escala de cor, e Curitiba está com o contorno preto. Não leia o mapa como causa: ele mostra onde estão os valores de cada variável naquele ano."

**Slide 7, o que o gráfico no tempo mostra.** Média simples dos 29 municípios: R$ 2.488,78 em 2012, pico de R$ 2.740,91 em 2017 e R$ 2.564,37 em 2021, 3% acima de 2012. A Selic real chega a 7,28% em 2016 e 6,81% em 2017, e fica negativa em 2020 e 2021. A linha tracejada marca o corte de Chow em 2017, que não rejeita quebra estrutural (p = 0,1463).

*Fala:* "A linha de média sobe até 2017 e cai depois. A Selic real sobe até 2016 e 2017 e fica negativa em 2020 e 2021. Entre 2014 e 2017, o total de vínculos ativos cai 7,7%. Testamos uma quebra estrutural em 2017 e não encontramos quebra. Passo para o Guilherme, que explica o modelo."

*Passagem:* "A Guilherme explica o modelo e os testes."

---

## Bloco 3 — Metodologia e diagnósticos (6:00 a 9:00) — Guilherme Vieira Martins

**Slides que lê:** 8 (modelo), 9 (testes) e 10 (autocorrelação).

**Slide 8, modelo.** Equação: ln(salário real) = β0 + β1 X2 + β2 X3 + β3 X4 + β4 X5 + β5 X6 + u. X2 é a proporção de vínculos com superior completo; X3, a participação da indústria no valor adicionado; X4, o Gini setorial, com 87 divisões da CNAE e zeros incluídos; X5, a Selic real; X6, a distância a Curitiba, em km. Estimação por MQO com as 290 observações empilhadas, com erro de White (HC1).

*Fala:* "O modelo é o logaritmo do salário real regredido sobre cinco variáveis, por mínimos quadrados ordinários. As 290 observações entram empilhadas. O Gini setorial é a fórmula discreta de Hoffmann aplicada às 87 divisões da CNAE, com zeros. Não usamos binárias de município, porque a distância não muda no tempo e a Selic é igual em todos os municípios: com binárias, a distância ficaria sem coeficiente identificado, como explica Gujarati. Usamos erros de White, que é o método que a disciplina ensina para heterocedasticidade."

*Cuidado:* o método de painel e os efeitos fixos não fazem parte do que a disciplina ensina. Não os mencione como extensão.

**Slide 9, testes.** Tabela de diagnósticos: FIV máximo 2,3265 (sem multicolinearidade); White χ² = 94,1532 e Breusch-Pagan p = 0,0363 (heterocedasticidade); Goldfeld-Quandt ordenado por X3, p = 0,0067 (rejeita); Goldfeld-Quandt ordenado pela distância, p = 0,2275 (não rejeita); Shapiro-Wilk W = 0,8618 e Jarque-Bera JB = 514,4155 (normalidade rejeitada); RESET F = 14,4857 (forma linear rejeitada).

*Fala:* "A multicolinearidade não é problema: o maior fator de inflação da variância é 2,3265. A heterocedasticidade é rejeitada pelo White e pelo Breusch-Pagan. Por isso os erros são robustos. O Goldfeld-Quandt rejeita só quando a amostra é ordenada pela industrialização. A normalidade é rejeitada e a forma linear também: o RESET rejeita. Essas duas rejeições ficam como limitação do modelo. Não as corrigimos nesta versão, e o professor pode orientar outro caminho."

**Slide 10, autocorrelação.** Durbin-Watson por município: mediana 0,2504; positiva em 14 de 29 municípios e inconclusiva em 15. Breusch-Godfrey com preenchimento zero rejeita em 3 de 29 municípios; com n − p, em 4.

*Fala:* "Como o modelo empilhado não permite testar a autocorrelação entre anos, aplicamos o Durbin-Watson e o Breusch-Godfrey a cada série de dez anos. A mediana do Durbin-Watson é 0,2504. Em 14 municípios a autocorrelação é positiva, e em 15 o teste é inconclusivo, porque a tabela não tem zona de não rejeição com cinco regressores e dez observações. A autocorrelação não é corrigida. Ela entra como limitação, junto com a forma funcional e a normalidade."

*Passagem:* "A Lucas mostra os coeficientes e a previsão."

---

## Bloco 4 — Resultados, robustez e previsão (9:00 a 12:00) — Lucas Gabriel da Silva Fernandes

**Slides que lê:** 11 (resultados), 12 (robustez) e 13 (previsão).

**Slide 11, resultados.** Tabela com os cinco coeficientes do modelo principal, com erro de White: escolaridade +0,0150 (p < 0,0001); indústria +0,0055 (p < 0,0001); Gini −0,6548 (p = 0,0001); Selic real +0,0065 (p = 0,0003); distância −0,0016 (p = 0,0033). R² ajustado de 0,6433.

*Fala:* "Lemos a tabela linha a linha. Escolaridade: mais um ponto percentual de vínculos com superior associa-se a salário cerca de 1,5% maior. Indústria: mais um ponto percentual de participação no valor adicionado associa-se a salário cerca de 0,55% maior (as duas leituras seguem a regra 100 × coeficiente da seção 3.2 do artigo). O Gini tem sinal negativo, com coeficiente de −0,6548. A Selic está associada a salário cerca de 0,66% maior por ponto percentual. A distância está associada a salário cerca de 1,6% menor a cada 10 km (100 × 10 × −0,0016, pela mesma regra). O R² ajustado é 0,6433."

**Slide 12, robustez.** O porte do município, medido pelo logaritmo dos vínculos ativos, reduz o RESET de 14,4857 para 3,9843 e torna o Gini e a distância não significativos. Com o porte, o Gini vira +0,2579 (p = 0,1293), e a distância, −0,0007 (p = 0,1748).

*Fala:* "Esta é a principal fragilidade do trabalho, e a apresentamos de frente. Quando o porte do município entra no modelo, o Gini muda de sinal e perde significância. A distância também perde significância. O RESET cai, mas continua rejeitando. Outras duas verificações: sem as duas observações de Araucária com VAB da indústria negativo, o Gini fica em −0,4992; só com as divisões que têm vínculo, −0,6378. O porte fica fora do modelo principal por escolha nossa, e o professor precisa confirmar essa leitura."

**Slide 13, previsão de 2021.** Média prevista de R$ 2.621,97 com a Selic observada (−5,11%). Com +1 ponto, R$ 2.639,18; com −1 ponto, R$ 2.604,87. Intervalo de 95% para o salário no ponto médio dos regressores de 2021, pela matriz de White: R$ 2.502 a R$ 2.633.

*Fala:* "A previsão para 2021 é dentro da amostra: usamos a Selic observada e cenários de ±1 ponto. A média prevista é de R$ 2.621,97. O intervalo de 95% para o salário no ponto médio de 2021 é de R$ 2.502 a R$ 2.633, com a matriz de White. Atenção: o cenário de −1 ponto leva a Selic a −6,11%, abaixo do mínimo observado, que é −5,11%. Isso é extrapolação, e não mede capacidade de previsão fora da amostra."

*Passagem:* "A Vitor discute o que os resultados significam e o que ficou de fora."

---

## Bloco 5 — Discussão, limitações e conclusão (12:00 a 15:00) — Vitor José da Silva Oliveira

**Slides que lê:** 14 (discussão), 15 (Adrianópolis), 16 (limitações), 17 (contribuição), 18 (conclusão) e 19 (referências).

**Slide 14, discussão.** Uma linha por hipótese. H1 (escolaridade): estável; concorda com o capital humano e com Moretti (2004), com a ressalva de composição. H2 (indústria): estável; concorda com Arbache e De Negri (2004); o VAB inclui a massa salarial. H3 (Gini): não resiste ao porte; mede principalmente o tamanho do mercado local (correlação de −0,9497 com o número de divisões). H4 (Selic): sem sinal previsto; o resultado positivo é compatível com o efeito composição. H5 (distância): não resiste ao controle de porte; os municípios distantes são também os menores.

*Fala:* "Lemos cada hipótese como associação. A escolaridade é a associação mais estável, e concorda com a teoria do capital humano. A indústria também é estável, mas o VAB inclui a massa salarial do setor, então há uma ligação mecânica que precisa ser declarada. O Gini não resiste ao porte: ele acompanha o tamanho do mercado de trabalho local. A Selic não tinha sinal definido antes da estimação. O resultado positivo é compatível com o efeito composição, que pode dominar o canal da atividade, mas não testamos esse mecanismo diretamente. Os vínculos caem 7,7% entre 2014 e 2017, o que é compatível com essa leitura, e não é uma prova."

**Slide 15, caso de Adrianópolis.** Participação da indústria no VAB de 7,1% (2014) para 45,5% (2015), dado oficial do IBGE. Vínculos da indústria extrativa de 66 (2012) para 260 (2015), e 64 em 2017. A fábrica de cimento inaugurada em dezembro de 2015 é hipótese plausível, não confirmada.

*Fala:* "Adrianópolis é um caso que mantemos como ressalva dos dados, e não como causa. O salto da indústria em 2015 está no dado oficial do IBGE. O emprego da indústria extrativa sobe no mesmo período, e a ligação com a fábrica de cimento é plausível, mas não está confirmada."

**Slide 16, limitações.** Associação, não causa: salário e escolaridade se determinam juntos. Variável omitida: porte e composição por ocupação não estão no modelo. Autocorrelação por município, com Durbin-Watson e Breusch-Godfrey em séries de dez anos. Forma funcional rejeitada pelo RESET, e normalidade rejeitada. Selic com um valor por ano. Efeitos fixos e erros agrupados por município não foram usados, por estarem fora do escopo da disciplina.

*Fala:* "Quatro limitações principais. Primeira, o resultado é associação: salário e escolaridade se determinam juntos, e não há instrumento. Segunda, o porte e a ocupação ficam fora do modelo. Terceira, o modelo rejeita forma linear e normalidade, e há autocorrelação positiva dentro dos municípios. Quarta, a Selic tem um valor por ano, o que limita a precisão do coeficiente."

**Slide 17, contribuição.** Painel municipal reprodutível da RMC, de 2012 a 2021, com quatro fontes oficiais e uma rotina em R. Evidência de que, na RMC, o Gini setorial reflete principalmente o porte do município.

*Fala:* "Duas contribuições, ambas descritivas. A primeira é um painel municipal reprodutível, com quatro fontes oficiais e uma rotina em R que refaz os resultados. A segunda é a evidência de que, dentro da RMC, a medida de diversificação pelo Gini reflete sobretudo o tamanho do mercado de trabalho. Não é uma relação causal."

**Slide 18, conclusão.** Escolaridade e indústria: associações estáveis, com o sinal esperado, e que se mantêm com o controle de porte. H3 e H5: sinal esperado e significativas só no modelo principal; com o porte, o Gini muda de sinal e a distância perde significância. H4: exploratória, compatível com o efeito composição, não testada diretamente.

*Fala:* "Para concluir. Escolaridade e indústria estão associadas ao salário com o sinal esperado, e mantêm essa associação com o controle de porte. Diversificação e distância têm o sinal esperado no modelo principal, mas não resistem ao controle de porte. A Selic é exploratória. Para pesquisas futuras, valem os microdados individuais da RAIS e outras regiões metropolitanas. Obrigado."

**Slide 19, referências.** Lista das referências principais; a lista completa está no artigo.

*Fala:* "Esta é a lista principal de referências. A lista completa está no artigo e não precisa ser lida em voz alta."

---

## Perguntas prováveis e respostas

- **Por que 2012?** Escolha do pesquisador. A RAIS foi baixada e conferida para 2012 a 2021; o recorte de dez anos dá 290 observações; 2022 ficou de fora porque o IBGE publicava só o PIB total para aquele ano. Anos anteriores não foram analisados, e a disponibilidade da RAIS antes de 2012 não foi verificada.
- **Por que o porte fica fora do modelo principal?** Escolha do pesquisador, feita antes da estimação, e o modelo principal é o definido antes dos resultados. Com o porte, H3 muda de sinal e H5 perde significância. O professor precisa confirmar essa leitura.
- **Por que os sinais são esses?** Vêm da teoria e da literatura da seção 2, e são escolha do pesquisador. A Selic não tem sinal definido.
- **Por que o teste de Chow em 2017?** O corte foi escolhido olhando o gráfico da média anual. Por isso o testamos também em 2016 e usamos a versão robusta (p = 0,1652 em 2017; p = 0,2257 em 2016), que não rejeita quebra. A escolha do corte pelo gráfico é uma ressalva.
- **A normalidade rejeitada invalida o modelo?** Não invalida os coeficientes, mas limita a inferência t e F. Em amostras grandes, a rejeição pode refletir desvios pequenos. O professor pode orientar outro procedimento.
- **O RESET rejeita, então o modelo é válido?** O modelo principal rejeita a forma linear. Por isso os coeficientes são lidos como aproximações, e a versão com porte é apresentada como sensibilidade. Não afirmamos que o modelo é correto.
- **Por que o Gini?** Porque resume a concentração do emprego em 87 divisões. Quanto mais o emprego se concentra em poucas divisões, maior o índice. Ele cai quando mais setores têm vínculos.
- **E os efeitos fixos e o painel?** Não fazem parte do que a disciplina ensina, por isso não foram usados.

---

## Pontos de cuidado para todos

- Associação, nunca causa. Dizer "está associado a".
- H3 e H5: dizer "rejeita-se H0, com sinal esperado, no modelo principal" (teste unilateral). Não dizer "confirmada".
- Selic: exploratória, com dez valores anuais. Não dizer que o efeito composição foi testado.
- Adrianópolis: a causa é hipótese plausível, não confirmada.
- Presunções do trabalho são escolhas do pesquisador: período, base 2021, deflação pela média anual do IPCA, distância zero para Curitiba.
- Galinari (2007) e Dalberto e Staduto (2013): não atribuir resultados específicos.
- Os valores de Durbin-Watson usam uma tabela aproximada, porque os resíduos vêm de 290 observações. Diga isso se perguntarem.
- Pendências de orientação do professor (itens A1 a A8 do registro interno de pendências): normalidade, forma funcional, autocorrelação, corte do Chow, projeção, Gini, porte e leitura do modelo. Se o professor responder antes da apresentação, atualizar o artigo e este roteiro.

---

## Tabela de conferência dos números

| Número no roteiro | Valor | Fonte no envio |
|---|---|---|
| Observações | 290 | `resultados_econometricos/coeficientes_modelos.csv` |
| R² ajustado | 0,6433 | `resultados_econometricos/anova_f_modelo.csv` |
| Escolaridade (White) | 0,0150, p < 0,0001 | `coeficientes_modelos.csv` (matriz white) |
| Indústria (White) | 0,0055, p < 0,0001 | `coeficientes_modelos.csv` |
| Gini (White) | −0,6548, p = 0,0001 | `coeficientes_modelos.csv` |
| Selic real (White) | 0,0065, p = 0,0003; IC 95% 0,30% a 1,01% | `coeficientes_modelos.csv` |
| Distância (White) | −0,0016, p = 0,0033 | `coeficientes_modelos.csv` |
| FIV máximo | 2,3265 | `resultados_econometricos/vif_tolerancia.csv` |
| White | χ² = 94,1532 (gl 20), p < 0,0001 | `resultados_econometricos/testes_heterocedasticidade_complementares.csv` |
| Breusch-Pagan | p = 0,0363 | `resultados_econometricos/testes_diagnostico.csv` |
| Goldfeld-Quandt, X3 | F = 1,6365, p = 0,0067 | `resultados_econometricos/testes_heterocedasticidade_complementares.csv` |
| Goldfeld-Quandt, distância | F = 1,1596, p = 0,2275 | `resultados_econometricos/testes_diagnostico.csv` |
| Shapiro-Wilk | W = 0,8618 | `resultados_econometricos/normalidade_residuos.csv` |
| Jarque-Bera | JB = 514,4155 | `resultados_econometricos/normalidade_residuos.csv` |
| RESET | F = 14,4857, p < 0,0001 | `resultados_econometricos/especificacao_reset.csv` |
| RESET com porte | F = 3,9843 | `resultados_econometricos/reespecificacao_forma_funcional.csv` |
| Durbin-Watson, mediana | 0,2504; positiva em 14 de 29; inconclusiva em 15 | `resultados_econometricos/autocorrelacao_resumo.csv` |
| Breusch-Godfrey (zero) | 3 de 29 | `resultados_econometricos/autocorrelacao_resumo.csv` |
| Breusch-Godfrey (n − p) | 4 de 29 | `resultados_econometricos/autocorrelacao_resumo.csv` |
| Chow, corte em 2017 | F = 1,6026, p = 0,1463 | `resultados_econometricos/chow_quebra_periodo.csv` |
| Chow robusto, 2017 | F = 1,5396, p = 0,1652 | `resultados_econometricos/chow_robusto_binarias_periodo.csv` |
| Chow robusto, 2016 | F = 1,3723, p = 0,2257 | `resultados_econometricos/chow_robusto_binarias_periodo.csv` |
| Gini com porte | +0,2579, p = 0,1293 | `resultados_econometricos/robustez_porte_e_negativos.csv` |
| Distância com porte | −0,0007, p = 0,1748 | `resultados_econometricos/robustez_porte_e_negativos.csv` |
| Gini sem Araucária (N = 288) | −0,4992, p = 0,0001 | `resultados_econometricos/robustez_porte_e_negativos.csv` |
| Gini só divisões com vínculo | −0,6378, p = 0,0011 | `resultados_econometricos/robustez_x4_definicao_gini.csv` |
| Correlação Gini × divisões | −0,9497 | cálculo sobre `dados_processados/dados_painel_rmc.rds` e a RAIS |
| Correlação Gini × ln dos vínculos | −0,8843 | `resultados_econometricos/robustez_porte_e_negativos.csv` |
| Média dos 29 municípios, 2012 / 2017 / 2021 | R$ 2.488,78 / R$ 2.740,91 / R$ 2.564,37 | `dados_processados/dados_painel_rmc.rds` (média simples por ano) |
| Vínculos ativos, 2014 e 2017 | 1.306.882 e 1.205.742 (−7,7%) | `dados_processados/dados_painel_rmc.rds` (soma por ano) |
| Previsão 2021 (média) | R$ 2.621,97; +1 p.p.: R$ 2.639,18; −1 p.p.: R$ 2.604,87 | `resultados_econometricos/projecao_selic_m2.csv` e `previsao_media_2021.csv` |
| IC do ponto médio 2021 (White) | R$ 2.502 a R$ 2.633 | `resultados_econometricos/previsao_ponto_medio_2021.csv` |
| Intervalo individual, ponto médio (clássico) | R$ 2.014 a R$ 3.272 | `resultados_econometricos/previsao_ponto_medio_2021.csv` |
| Adrianópolis, VAB industrial | 7,1% (2014) e 45,5% (2015) | `fontes/ADRIANOPOLIS_PESQUISA.md` (fonte interna, não citada) |

**Pendências deste roteiro:** nenhuma sobre números. A ordem dos slides segue o `apresentacao/deck_fonte/project/deck.json`, com 19 slides, numerados de 1 a 19 neste roteiro.
