# Comparação das metodologias: artigo do projeto e relatório dos colegas

Data: 29/11/2026. Fontes: `artigo/ARTIGO_rascunho_v2.md` (seções 3 e 4) e o relatório dos colegas (`Contribuições/`, seção 3 "Metodologia" e subseções 3.1 a 3.5). Só leitura: nenhum texto foi alterado.

## Pontos iguais

| Tema | Artigo | Colegas |
|---|---|---|
| Especificação | ln(salário real) com X2 a X6, MQO empilhado, 290 observações | Igual |
| Dependente em logaritmo | Sim, com Mincer | Sim, com Mincer e a interpretação 100[exp(β) − 1] |
| Gini (X4) | 87 divisões CNAE, zeros incluídos, n = 87 | Igual, com a mesma fórmula discreta de Hoffmann (p. 340-341) |
| Selic real (X5) | Fisher sobre as séries 4390 e 433, composição mensal | Igual |
| Distância (X6) | Centroides, EPSG 31982, Curitiba = 0 | Igual |
| Erro de White HC1 | Sim, com clássico para comparação | Sim, com clássico para comparação; gl 284 |
| Breusch-Pagan-Godfrey | Versão estudentizada, gl 5 | Igual (Koenker, 1981) |
| White | 20 termos, gl 20 | Igual |
| Shapiro-Wilk | W + Q-Q | W + Q-Q **+ assimetria e curtose** |
| RESET | Potências 2 e 3, gl 2 e 282 | Igual |
| Chow | Corte em 2017, comparação em 2016, gl 6 e 278 | Igual |
| Durbin-Watson | dL = 0,243, dU = 2,822, por município | Igual |
| Breusch-Godfrey | Ordem 1, gl 1, por município | Igual |
| Robustez | Porte, exclusão de Araucária, Gini só com divisões com vínculo | Igual (as três) |
| Previsão | exp(s²/2) = 1,0075, Selic observada e ±1 p.p. | Igual |

## Diferenças e o que fazer

| # | Tema | Artigo | Colegas | Recomendação |
|---|---|---|---|---|
| 1 | Goldfeld-Quandt | Fração central de **0,25** (orientação do professor, HASEGAWA 2026b) | Fração de **20%** | Os colegas precisam atualizar o texto para 0,25. O artigo está certo. |
| 2 | Breusch-Godfrey principal | Preenchimento **zero** (HASEGAWA 2026c); n − p como sensibilidade | Não especifica o preenchimento; cita a versão de Breusch-Godfrey com n − p | Incluir no relatório dos colegas o preenchimento zero como principal. |
| 3 | Teste LM de tendência | Incluído (LM = 0,377, p = 0,539), citado como acréscimo de variável (HASEGAWA, 2022) | **Ausente** da metodologia | Manter no artigo, ou incluir o texto na metodologia dos colegas. Os dois devem ser iguais. |
| 4 | Hipóteses e p-valores | Teste t bilateral reportado; decisão a 5% | **Explícito**: H0 e Ha por hipótese, e p unilateral = metade do bilateral quando o sinal coincide | Adotar a formulação dos colegas no artigo, com H0 e Ha por hipótese. |
| 5 | Normalidade | Shapiro-Wilk + Q-Q; assimetria e curtose não aparecem no texto | Shapiro-Wilk + Q-Q + assimetria e curtose (HASEGAWA, 2026a) | Acrescentar assimetria e curtose ao artigo. O script já as calcula (`R/04`, `normalidade_residuos.csv`). |
| 6 | Durbin-Watson com resíduos centrados | Incluído como verificação | Não incluído | Manter no artigo, ou tirar do artigo. Não é um conflito, só um acréscimo. |
| 7 | Autocorrelação positiva: cálculo de ρ | Incluído (ρ auxiliar, descritivo) | Não incluído | Manter como descritivo. |
| 8 | Previsão de 2021 | Duas medidas separadas: média das 29 previsões (R$ 2.621,97, com IC pelo método delta, R$ 2.555 a R$ 2.689) e ponto médio dos regressores (R$ 2.567, IC R$ 2.502 a R$ 2.633 com White) | Descreve "regressores nas médias dos municípios" e, nos resultados, "média das previsões dos 29 municípios" (duas leituras no mesmo texto) | Adotar a separação do artigo. O texto dos colegas deve escolher uma e dizer qual. |
| 9 | IC da média na Tabela 6 dos colegas | R$ 2.555,42 a R$ 2.688,53 (calculado) | R$ 2.521,05 a R$ 2.653,02 (sem origem no código) | Usar o do artigo, que está no `resultados_econometricos/previsao_media_ic_2021.csv`. |
| 10 | Porte no modelo principal | Fora do principal; sensibilidade | Fora do principal, "por decisão dos autores" | Igual. A justificativa do artigo (contra a troca) está em D-2026-11-24-03. |
| 11 | Modelos ampliados (quadrados de X2 e X3) | Incluído como reespecificação (Tabela 6) | Não citado na metodologia | Manter no artigo, mencionar na metodologia dos colegas. |
| 12 | Referências de software | Não cita pacotes do R | Cita R Core Team (2026), lmtest, sandwich e car | Incluir no artigo, se o script usa esses pacotes. Verificar: `car` é usado para o FIV? |
| 13 | Tabela 1 | Sem coluna de sinal esperado | Com coluna de sinal esperado | Acrescentar a coluna ao artigo, porque o sinal já está na seção 2. |

## Itens que dependem do pesquisador

- O tratamento da normalidade rejeitada (item 5) e a forma funcional (aguardando orientação do professor, já marcados no artigo).
- A escolha entre a versão de previsão dos colegas e a do artigo (item 8): recomendo a do artigo.
