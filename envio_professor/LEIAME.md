# Trabalho de Econometria I: envio

Modelo principal: MQO empilhado para 29 municípios da RMC, 2012 a 2021 (290 observações), com erros-padrão de White.

## Como reproduzir

1. Preencha `CAMINHO_DO_PROJETO` no início de `R/00_executar_tudo.R` com a pasta desta cópia, e rode `Rscript R/00_executar_tudo.R`; ele executa os scripts 02 a 07 em ordem.
2. Os dados brutos estão em `dados_brutos/` (cache das APIs e da RAIS); os scripts não consultam a internet quando o cache existe.

## Conteúdo

- `Relatorio_Final_Econometria_SE614.docx`: versão final do artigo, em ABNT, gerada pelo script de geração de docx a partir de `artigo/ARTIGO_rascunho_v2.md`.
- `R/`: scripts 00 a 07. O 00 executa a sequência 02 a 07; o 01 extrai as APIs e a RAIS, com cache; o 02 faz o tratamento do painel; o 03 gera as figuras; o 04 estima o modelo e os diagnósticos; o 05 testa a autocorrelação por município; o 06 faz a especificação e o Chow; o 07 faz o memorial matricial.
- Figuras do artigo: FIGURA 1 = `figuras_graficos/mapa_rmc_2021_quatro_variaveis_versao1.png`, com a legenda em `figuras_graficos/legenda_lista_municipios_horizontal.png` em figura própria; FIGURAS 2 a 7 = `figura02` a `figura07`.
- `resultados_econometricos/`: coeficientes, testes, memorial matricial, projeção e robustez.
- `figuras_graficos/`: figuras de diagnóstico e de análise exploratória.
- `documentacao/`: resumo, dados, especificação, resultados, diagnósticos, limitações, fontes e verificação.

A verificação independente está em `documentacao/08_verificacao.md`.
