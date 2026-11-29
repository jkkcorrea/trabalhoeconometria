# Roteiro da apresentação de 15 minutos (5 pessoas × 3 minutos)

Integrantes: João Kleber Kleis Correa (GRR 20231134); Lucas Gabriel da Silva Fernandes (GRR 20231143); Guilherme Vieira Martins (GRR 20231093); Vitor José da Silva Oliveira (GRR 20245416); Marcos Felipe Lopes Rodrigues (GRR 20242677).

Início: 29/11/2026. Versão de trabalho, para revisão do grupo. Os números são os do envio (`envio_professor/`) e estão conferidos na tabela final deste arquivo. Os trechos entre colchetes são instruções de apresentação; as falas são sugestões, para cada pessoa reescrever no próprio tom.

**Divisão e tempo:** cada pessoa tem 3 minutos (cerca de 330 palavras faladas). Troca de slide: 3 a 4 slides por pessoa.

**Regra geral:** uma mensagem por slide. Os coeficientes são associações, e nunca "efeito" ou "causa". Quem apresenta lê o título do slide antes de falar.

---

## Bloco 1 — Introdução e hipóteses (0:00 a 3:00) — João Kleber Kleis Correa

**Slide 1, título.** Salário médio real formal e estrutura produtiva dos municípios da RMC, 2012 a 2021. Nome, disciplina, data.

**Slide 2, pergunta.** "Por que o salário médio formal varia tanto dentro de uma mesma região metropolitana?" O salário médio real foi de R$ 1.792,70 no menor registro e R$ 4.501,12 no maior, entre 2012 e 2021 (TABELA 2).

**Slide 3, hipóteses.** Cinco hipóteses, uma por variável: escolaridade (H1, sinal positivo), participação industrial (H2, positivo), concentração setorial do emprego pelo Gini (H3, negativo), Selic real (H4, sem sinal definido), distância a Curitiba (H5, negativo).

*Passagem:* "Para testar isso, a Marcos mostra de onde vêm os dados e o que a literatura espera."

---

## Bloco 2 — Revisão da literatura e dados (3:00 a 6:00) — Marcos Felipe Lopes Rodrigues

**Slide 4, literatura.** Uma tabela com os blocos de H1 a H5 e um estudo central por bloco: Becker (1964) e Mincer (1974) para escolaridade; Arbache e De Negri (2004) para a indústria; Glaeser et al. (1992) e Gonçalves e Cunha (2015) para diversificação; Solon, Barsky e Parker (1994) para juros reais e composição; Krugman (1991) e Fally, Paillacar e Terra (2010) para localização.

*Fala sugerida:* "A literatura espera sinais diferentes para cada variável, e a Selic é a única em que o sinal não está definido de antemão."

**Slide 5, dados.** 29 municípios × 10 anos = 290 observações, em painel balanceado. Fontes: RAIS (salário, escolaridade e setor), SIDRA tabela 5938 (valor adicionado), Banco Central (Selic e IPCA) e IBGE (malha e centroides). Y está em reais de 2021.

Escolhas do pesquisador, a dizer em voz alta: período 2012 a 2021; valores em reais de 2021; deflação pela média anual do IPCA; Curitiba com distância zero (a coordenada oficial do marco zero não foi localizada).

**Slide 6, mapa.** Figura do salário médio real de 2021 nos 29 municípios, com Curitiba destacada.

**Slide 6b, legenda.** Legenda dos números dos municípios, em slide próprio, separada do mapa.

**Slide 7, o que o gráfico no tempo mostra.** Média dos 29 municípios: R$ 2.489 em 2012, pico de R$ 2.741 em 2017 e R$ 2.564 em 2021 (+3% em relação a 2012). A Selic real chega ao pico em 2016 e 2017 e fica negativa em 2020 e 2021. O corte de Chow em 2017 (p = 0,1463) não rejeita quebra. Figura 2 do artigo.

*Passagem:* "A Guilherme explica o modelo e os testes."

---

## Bloco 3 — Metodologia e diagnósticos (6:00 a 9:00) — Guilherme Vieira Martins

**Slide 8, modelo.** Justificativas: o Gini sobre divisões setoriais é a fórmula discreta de Hoffmann (cap. 17) aplicada a divisões; sem binárias de município, porque a distância é constante no tempo e a Selic é igual em todos os municípios (Gujarati, cap. 9). ln(salário real) = β0 + β1 X2 + β2 X3 + β3 X4 + β4 X5 + β5 X6 + u. X2 é a proporção de vínculos com superior; X3 é a participação da indústria no VAB; X4 é o Gini setorial, com 87 divisões da CNAE e zeros incluídos; X5 é a Selic real; X6 é a distância a Curitiba, em km. Estimação por MQO empilhado, com erro de White HC1.

**Slide 9, testes.** Tabela com os diagnósticos e a decisão de cada um: FIV máximo 2,3265 (sem multicolinearidade); Breusch-Pagan p = 0,0363 e White p < 0,0001 (heterocedasticidade); Goldfeld-Quandt com fração central de 0,25 omitida, rejeita só ordenado por X3 (p = 0,0067); Shapiro-Wilk W = 0,8618 (rejeita normalidade); RESET p < 0,0001 (rejeita forma linear).

**Slide 10, autocorrelação.** Durbin-Watson por município: mediana 0,2504, positiva em 14 de 29; Breusch-Godfrey com preenchimento zero rejeita em 3 de 29 municípios. Com n − p, rejeita em 4. Autocorrelação declarada como limitação.

*Fala sugerida:* "Os erros-padrão de White corrigem a heterocedasticidade. A autocorrelação e a forma funcional não são corrigidas e entram como limitações."

*Passagem:* "A Lucas mostra os coeficientes e a previsão."

---

## Bloco 4 — Resultados, robustez e previsão (9:00 a 12:00) — Lucas Gabriel da Silva Fernandes

**Slide 11, coeficientes.** Tabela com os cinco coeficientes do modelo principal, com erro de White:
- escolaridade: +0,0150, p < 0,0001 (cerca de +1,5% por ponto percentual);
- indústria: +0,0055, p < 0,0001 (cerca de +0,55% por ponto percentual);
- Gini: −0,6548, p = 0,0001;
- Selic real: +0,0065, p = 0,0003 (cerca de +0,66% por ponto percentual);
- distância: −0,0016 por km, p = 0,0033.

R² ajustado de 0,6433.

**Slide 12, robustez.** Gini e porte: o log dos vínculos ativos reduz o RESET de 14,4857 para 3,9843 e torna o Gini e a distância não significativos. Diversificação e localização não resistem ao controle de porte.

**Slide 13, previsão de 2021.** Média prevista de R$ 2.621,97 para a Selic observada (−5,11%), e intervalo de 95% do ponto médio dos regressores de 2021 de R$ 2.502 a R$ 2.633 (matriz de White). Previsão dentro da amostra, sem validação fora dela.

*Passagem:* "A Vitor discute o que os resultados significam e o que ficou de fora."

---

## Bloco 5 — Discussão, limitações e conclusão (12:00 a 15:00) — Vitor José da Silva Oliveira

**Slide 14, discussão.** Uma linha por hipótese: H1 concorda com o capital humano e com Moretti (2004), com a ressalva de composição; H2 concorda com Arbache e De Negri (2004), com a ressalva do VAB incluir a massa salarial; H3 e H5 deixam de ser significativas com o porte; H4 é compatível com o efeito composição de Solon, Barsky e Parker (1994).

**Slide 15, caso de Adrianópolis.** Participação da indústria no VAB de 7,1% (2014) para 45,5% (2015); vínculos da indústria extrativa de 66 (2012) a 260 (2015). A fábrica de cimento é hipótese plausível, não confirmada. Figura 5 do artigo.

**Slide 16, limitações.** Associação e não causalidade: simultaneidade (salário e escolaridade se determinam juntos), variável omitida (porte e ocupação), medição (Selic com um valor por ano; RAIS registra o vínculo no município do estabelecimento). Forma funcional rejeitada pelo RESET e autocorrelação positiva dentro dos municípios.

**Slide 17, contribuição.** Painel municipal reprodutível de 2012 a 2021 com quatro fontes oficiais; evidência de que, na RMC, o Gini setorial reflete principalmente o porte do município.

**Slide 18, conclusão.** Escolaridade e indústria têm associações estáveis; diversificação e distância dependem do porte; Selic compatível com composição. Pesquisas futuras: microdados individuais da RAIS e outras regiões metropolitanas.

**Slide 19, referências.** Lista das referências principais, com as obras de Hasegawa (2026a a 2026e) no rodapé.

---

## Tabela de conferência dos números

| Número no roteiro | Valor | Fonte no envio |
|---|---|---|
| Observações | 290 | `resultados_econometricos/coeficientes_modelos.csv` |
| R² ajustado | 0,6433 | `resultados_econometricos/anova_f_modelo.csv` |
| Escolaridade (White) | 0,0150, p < 0,0001 | `coeficientes_modelos.csv` (modelo principal, matriz white) |
| Indústria (White) | 0,0055, p < 0,0001 | `coeficientes_modelos.csv` |
| Gini (White) | −0,6548, p = 0,0001 | `coeficientes_modelos.csv` |
| Selic real (White) | 0,0065, p = 0,0003 | `coeficientes_modelos.csv` |
| Distância (White) | −0,0016, p = 0,0033 | `coeficientes_modelos.csv` |
| FIV máximo | 2,3265 | `resultados_econometricos/vif_tolerancia.csv` |
| Breusch-Pagan | p = 0,0363 | `resultados_econometricos/testes_diagnostico.csv` |
| Goldfeld-Quandt, X3 (25%) | F = 1,6365, p = 0,0067 | `resultados_econometricos/testes_heterocedasticidade_complementares.csv` |
| Shapiro-Wilk | W = 0,8618 | `resultados_econometricos/normalidade_residuos.csv` |
| RESET | F = 14,4857, p < 0,0001 | `resultados_econometricos/especificacao_reset.csv` |
| Durbin-Watson, mediana | 0,2504; positiva em 14 de 29 | `resultados_econometricos/autocorrelacao_resumo.csv` |
| Breusch-Godfrey (zero), municípios | 3 de 29 | `resultados_econometricos/autocorrelacao_resumo.csv` |
| Previsão 2021 (média) | R$ 2.621,97 | `resultados_econometricos/projecao_selic_m2.csv` (coluna salario_previsto_corrigido, média das 29 linhas) |
| IC do ponto médio 2021 (White) | R$ 2.502 a R$ 2.633 | `resultados_econometricos/previsao_ponto_medio_2021.csv` |

**Pendências deste roteiro:** nenhuma sobre números. Os slides foram montados a partir deste roteiro (ver `apresentacao/deck_fonte/project/deck.json`, com 20 slides na mesma ordem: o slide 6 do mapa tem o complemento 6b, da legenda, e os demais números seguem a numeração do roteiro, de 1 a 19, com o 6b entre eles).
