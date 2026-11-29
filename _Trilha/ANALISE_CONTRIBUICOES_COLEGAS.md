# Análise das contribuições dos colegas e pontos a mudar no trabalho principal

Data: 29/11/2026. Base: `Trabalhos Referencias/` (material do professor) e `Contribuições/` (relatório v05 e apresentação revisada dos colegas), comparados com `artigo/ARTIGO_rascunho_v2.md`, `apresentacao/deck_fonte/` e as saídas de `resultados_econometricos/`.

## 1. Exigências do professor (fonte: `orientacoes_trabalho_final_v2026.pptx`, `trabalho_final_se614_2026s2_.docx`, `roteiro_powerpoint.docx`)

- Prazo: **30/11/2026, às 9h** (o roteiro em PowerPoint diz 2025; é erro de digitação). Atraso: −10 pontos por hora.
- Grupo: 2 a 5 alunos no roteiro do trabalho; 2 a 4 no roteiro em PowerPoint. **Confirmar** (somos 5).
- Entrega em 4 arquivos no Teams ("Assignações"): relatório (Word, LaTeX, R Markdown ou Quarto), rotina em R na versão que gerou os resultados, dados em CSV ou XLSX (quando não vierem de API) e vídeo de 10 a 20 min com todos os integrantes (câmera ligada no início).
- Estrutura obrigatória: Introdução (motivação, justificativa de cada variável, objetivo em uma frase com verbo de ação, hipótese logo depois), Revisão de literatura, Metodologia (modelo, variáveis, dados, testes e hipóteses), Resultados e discussão (descritivas, gráficos, tabelas, testes, comparação com a literatura), Conclusão breve, Referências (com fonte dos dados) e Apêndices depois das referências.
- Só métodos ensinados na disciplina; metodologia não ensinada = nota zero. Análise só em R; código e dados em arquivos separados; relatório só com tabelas, testes, gráficos e interpretação.
- Não repetir trabalho anterior. Conferido: os cinco trabalhos anteriores (tratores e Selic, crédito das famílias, ENEM, PIB e capital fixo, curva de Phillips) não repetem o nosso.
- Apresentação em até 15 min, 5 pessoas × 3 min (pedido do grupo; o roteiro do professor sugere 12 a 15 min, com 1 min 30 s para introdução e 2 min para cada bloco de resultados).

## 2. Escopo dos métodos (materiais do professor)

| Método | Material do professor | Estado no nosso trabalho |
|---|---|---|
| MQO, erro de White HC1 | aulas 2016a/b; materiais 2026 | ok |
| FIV (limite 10) | aula 2016a | ok |
| Breusch-Pagan-Koenker (studentizado) | material heterocedasticidade 2026 (recomendado como uso geral) | ok (usamos Koenker; ESS/2 de Gujarati citado) |
| White (geral) | material heterocedasticidade 2026 | ok |
| Goldfeld-Quandt | material heterocedasticidade 2026: **omitir cerca de um quarto das observações centrais** (`fraction = 0.25`) | **desalinhado**: usamos 20% |
| Shapiro-Wilk + Q-Q (n ≤ 5000) | material normalidade 2026 | ok |
| RESET, Chow | aulas 2022 e 2024 | ok |
| Durbin-Watson | material autocorrelação 2026 (recomendado para modelo estático, AR(1)) | ok |
| Breusch-Godfrey | material autocorrelação 2026: **primeiro resíduo defasado preenchido com zero** (padrão do `lmtest`) | **divergente**: principal usa n − p (Gujarati) |
| LM para tendência linear | não encontrado no material do professor | **verificar escopo** ou retirar |
| F robusto (Wald com HC1) | material heterocedasticidade 2026 (uso com `vcovHC`) | ok, mas confirmar citação |
| Newey-West, Cochrane-Orcutt, Prais-Winsten, erros agrupados | citados no material de autocorrelação só como remédios | não usados (correto) |

Observação: o CLAUDE.md lista como fontes oficiais só as aulas (`fontes/OFICIAL_FONTES_DA_DISCIPLINA.md`). Os três materiais de 2026 (`Trabalhos Referencias/`) ampliam esse escopo; **precisa de decisão** para aceitá-los como fonte oficial.

## 3. Números dos colegas conferidos contra o projeto

Conferidos e **iguais** às saídas do código: coeficientes, EP de White, R² e R² ajustado, F clássico (105,26) e robusto (92,83), Shapiro-Wilk (W = 0,8618), BP-Koenker (11,90; p = 0,0363), White (94,15; 20 gl), RESET (14,49 → 8,12 com quadrados; → 3,98 com porte; → 3,59 com os dois), Chow (1,60 e 1,79), LM de tendência (0,38; p = 0,539), Gini sem VAB negativo (−0,4992) e com divisões com vínculo (−0,6378), porte (0,2579; p = 0,129; ln vínculos 0,0579), R² ajustado das robustezes (0,6744; 0,6831; 0,6356), determinação parcial (0,31; 0,33; 0,03 a 0,05), FIV (1,01 a 2,33), correlações com ln do salário (0,49; 0,48; −0,59; −0,53; 0,06), Gini × distância (0,73), Gini × ln vínculos (−0,88), Selic máxima 7,28 em 2016 e mínima −5,11 em 2021, Adrianópolis VAB de R$ 6,2 mi (2014) e R$ 67,8 mi (2015), Goldfeld-Quandt por X3 (1,53; p = 0,0134).

**Diferente ou sem origem no nosso código:**
- Tabela 6 (colegas): IC 95% da média das 29 previsões, R$ 2.521,05 a 2.653,02. Nosso código **não calcula esse intervalo**; só o do ponto médio (R$ 2.502 a 2.633). Remover ou recalcular.
- Tabela 6 (colegas): cenários com a Selic ±1 p.p. e "variação de R$ 17" conferem com nossa tabela de previsão.

## 4. Citações e referências

Conferidas na web:
- **Moretti (2004)**: a referência do relatório (*Journal of Econometrics*, 121, p. 175–212, "Estimating the social return to higher education") é a fonte correta dos números 0,4% a 1,9%. **Manter.**
- **Freguglia, Menezes-Filho e Souza (2007)**: existe (*Estudos Econômicos*, 37(1), 129–150, DOI conferido). **Manter.**
- **Oliveira, Hasegawa e Thomaz (2018)**: existe (*RBERU*, 12(4), 397–416; 399 municípios do Paraná, 1999–2011). **Manter** (o professor é coautor; autocitação, ok).
- **Bittencourt (2003)**: existe (*Revista Paranaense de Desenvolvimento*, n. 105, 101–123). Usar o título da revista; a versão da RA'EGA tem título diferente.
- **Lima e Bidarra (2019)**: existe (*urbe*, 11, e20170137, DOI conferido). **Manter.**
- **Barbosa Filho e Pessôa (2008)**: existe (*PPE*, 38(1)). **Manter.**
- **Arbache e De Negri (2004)**: existe (*RBE*, 58(2), 159–184, DOI conferido). **Manter.**
- **Gonçalves e Cunha (2015)**: existe (*Revista Econômica do Nordeste*, 46(3), 41–60). **Pendente**: o título é "Intensidade tecnológica industrial, externalidades locais e produtividade urbana" no relatório, mas uma fonte o indica como "Especialização, diversificação e produtividade urbana"; e o número "5.460 municípios" **não foi confirmado**. Conferir no PDF antes de manter o número.
- **Carvalho e Souza Júnior (2021)**: existe (Carta de Conjuntura n. 53, nota 21, IPEA, 4º trimestre de 2021). **Pendente**: a afirmação de que a alta do rendimento médio em 2020 decorre de efeito composição não foi confirmada; conferir no PDF ou retirar a afirmação.

Não conferidas nesta rodada (manter a conferência para a versão final): Krueger e Summers (1988), Azzoni e Servo (2002), Mishkin (1995), Duranton e Puga (2000), Fujita, Krugman e Venables (1999), Rosenthal e Strange (2004), Cameron e Miller (2015; só como sugestão futura), Galinari et al. (2007), Dalberto e Staduto (2013), Moulton (1990), Glaeser et al. (1992), Solon, Barsky e Parker (1994).

Problemas formais a corrigir no relatório dos colegas:
- Citações "HASEGAWA, 2026a/b/c" (normalidade, heterocedasticidade, autocorrelação): são os materiais de 2026 do professor, sem data de publicação nem editora; no texto aparecem como slides de aula de 2016/2017. Padronizar a referência ABNT (ver decisão 3).
- "Acesso em: nov. 2026" e "Acesso em: 28 nov. 2026": a ABNT pede a data completa.
- IBGE, tabela 5938 e malha: o ano de publicação está como 2026 sem confirmação; "[a confirmar]".
- "R CORE TEAM, 2026": indicar a versão do R usada (4.6.2 no ambiente desta análise).
- Wooldridge (2020) para exp(s²/2): o livro é citado nos materiais do professor (pacote `wooldridge`), então pode ficar; a correção de viés deve ser atribuída à orientação do professor e não só ao livro.
- Capa: "UNIversidade" e uma sequência de caracteres (`-1038225-7358380`) que aparece no lugar da data/logo; campos TOC sem atualização.
- Nota da Tabela 5: "significativo a 1%" sem símbolo; a última coluna traz só o coeficiente do Gini (dizer isso no texto ou completar).
- Lista de figuras: "Breunsch-Godfrey" (grafia).

## 5. Pontos do trabalho principal a mudar (lista para aprovação)

**A. Requisitos de entrega (urgentes)**
1. Gerar o relatório em **Word (.docx) no modelo da UFPR** (ou Quarto), porque o Markdown/Docs não é aceito pelo professor.
2. Confirmar o tamanho do grupo (2 a 4 ou 2 a 5) e identificar as turmas (N e P, como no relatório).
3. Preparar o vídeo de 10 a 20 min e o acesso ao arquivo para o professor (o vídeo depende do roteiro desta lista).
4. Entregar quatro arquivos: relatório, `R/` (rotina na versão exata), `dados_processados/dados_painel_rmc.csv` (e o `dados_brutos` em CSV se for o caso) e o vídeo.

**B. Estrutura (seções a acrescentar ou reorganizar)**
5. Introdução: acrescentar motivação e relevância (com referências), contextualização da RMC e a justificativa de cada variável (texto dos colegas, §Introdução). Manter o objetivo em uma frase e as hipóteses depois.
6. **Seção 2 (Revisão de literatura)**: incorporar os blocos dos colegas (2.1 a 2.7, Quadro 1), com as referências conferidas do item 4. Hoje está vazia (`[a inserir]`).
7. Metodologia: incorporar o texto de modelo, dados e testes dos colegas (3.1 a 3.5), com a Tabela 1 de variáveis, fontes e sinais esperados.
8. Resultados e discussão: unificar as seções 5 e 6 no formato do professor (ou manter, se preferir) e incorporar a discussão com a literatura por hipótese (H1 a H5) e a seção de limitações.
9. Conclusão: reduzir para um parágrafo ou dois, sem repetir os números (exigência "breve, só o essencial").
10. Apêndices depois das referências: A (autocorrelação por município), B (Goldfeld-Quandt por variável), C (memorial matricial). Manter.

**C. Conteúdo a incorporar dos colegas**
11. Contribuição (§4.7 deles), com as três contribuições e a ressalva de que a medida de Gini reflete o porte.
12. Discussão de H3 e H5 condicionada ao porte (já reflete a decisão D-2026-11-24-03).
13. Tabela de robustez e Tabela de diagnósticos com o mesmo formato dos colegas (mais legível).

**D. Correções técnicas (nossas e dos colegas)**
14. **Goldfeld-Quandt**: passar de 20% para 25% de omissão (regra do professor). Resultados: X3 continua rejeitando (F = 1,64; p = 0,0067); X2, X4, X5 e X6 não rejeitam. Atualizar tabelas, texto e apêndice B.
15. **Breusch-Godfrey**: decidir entre o preenchimento com zero (material do professor; 3 municípios rejeitam) e n − p (Gujarati; 5 municípios). A conclusão sobre autocorrelação positiva não muda. Recomendo o preenchimento com zero no principal, com o n − p como sensibilidade.
16. **Previsão**: remover o IC da média das 29 previsões que o relatório dos colegas traz (sem origem no código), ou calcular. Manter a explicação de que o IC é do ponto médio.
17. **LM de tendência**: verificar se o método está no material do professor; se não estiver, retirar.
18. Atualizar o slide de robustez, a conclusão e o roteiro conforme os itens 14 a 17.

**E. Decisões necessárias (dependem de você ou do professor)**
- D1. Aceitar os materiais de 2026 do professor como fonte oficial (ampliação do escopo do CLAUDE.md). Sem isso, normalidade (SW + Q-Q), BP-Koenker, White, GQ com 25% e BG com zero-fill ficam fora da lista oficial.
- D2. Breusch-Godfrey principal: zero-fill (recomendado) ou n − p.
- D3. Formato do relatório: Word com modelo da UFPR (recomendado) ou Quarto.
- D4. Confirmar grupo de 2 a 5 (ou 2 a 4).
- D5. Usar os textos dos colegas como base do relatório (recomendado) ou manter nosso rascunho e incorporar só trechos.

## 6. Roteiro dos slides (5 pessoas × 3 min)

| Pessoa | Bloco | Slides | Conteúdo |
|---|---|---|---|
| 1 | Introdução e hipóteses | título, pergunta, hipóteses | motivação, objetivo em uma frase, H0 e H1 a H5 |
| 2 | Revisão e dados | literatura (quadro), variáveis e Gini, descrição, mapa | o que a literatura prevê, de onde vêm os dados |
| 3 | Metodologia | modelo, correlação, diagnósticos | equação, FIV, BP-Koenker, White, GQ, SW + Q-Q, RESET |
| 4 | Resultados | coeficientes, leitura, hipóteses × resultado, robustez e porte, previsão | sinais, magnitudes, decisões a 5% |
| 5 | Discussão e fechamento | discussão com a literatura, Adrianópolis, limitações, conclusão, referências | interpretação, limites, contribuição |

O roteiro falado será gravado com o conteúdo validado depois das decisões D1 a D5.

## 7. O que já está conforme (não mudar)

- Números do modelo, testes e previsão do projeto (verificados pelo agente e pelo recálculo desta análise).
- Modelo principal sem porte (D-2026-11-24-03), com porte e outliers como sensibilidade.
- Tratamento de Araucária (VAB negativo) e de Adrianópolis (salto, causa não confirmada).
- Gini adaptado às 87 divisões, com a verificação das divisões com vínculo.
