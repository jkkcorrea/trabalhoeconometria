# Versões alternativas dos mapas (não substituem as figuras do envio).
# Gera, em figuras_rascunho/:
#   figura01_mapa_rmc_2021_quatro_variaveis.png   : 2x2 com escala e seta do norte em cada painel
#   animacao_mapa_salario_real_2012_2021_com_lista.gif    : mapa animado com legenda de cor e lista de municípios na lateral
#   quadro_mapa_salario_real_2021_com_lista.png: quadro de 2021 da animação, para conferência
# Uso (na raiz do projeto): Rscript _Trilha/ferramentas/mapas_versao2.R
# Reaproveita as funções de R/03 sem executar as figuras originais (última linha omitida).

raiz <- getwd()
if (!file.exists(file.path(raiz, "R", "03_aede_visualizacoes.R"))) stop("Rode a partir da raiz do projeto.")
src <- readLines(file.path(raiz, "R", "03_aede_visualizacoes.R"), encoding = "UTF-8")
src <- src[!grepl("^gerar_todas_visualizacoes\\(\\)\\s*$", src)]
eval(parse(text = src), envir = globalenv())

DIR_RASCUNHO <- file.path(raiz, "figuras_rascunho")
dir.create(DIR_RASCUNHO, showWarnings = FALSE)
ANIM2_LARGURA <- 1100
ANIM2_ALTURA  <- 760

mapa_individual_v2 <- function(mapa_ano, contorno_curitiba, pontos, variavel, titulo,
                               nome_legenda, rotulos, opcao_viridis) {
  ggplot(mapa_ano) +
    geom_sf(aes(fill = .data[[variavel]]), colour = "grey35", linewidth = 0.12) +
    geom_sf(data = contorno_curitiba, fill = NA, colour = "black", linewidth = 0.9) +
    camada_numeros(pontos) +
    scale_fill_viridis_c(name = nome_legenda, option = opcao_viridis, labels = rotulos,
                         breaks = scales::breaks_pretty(n = 3),
                         guide = guide_colourbar(position = "bottom", title.position = "top", title.hjust = 0.5,
                                                 barwidth = unit(6.5, "cm"), barheight = unit(0.3, "cm")))  +
    ggspatial::annotation_scale(location = "bl", width_hint = 0.3, text_cex = 0.7,
                                height = unit(0.18, "cm"), pad_x = unit(0.2, "cm"), pad_y = unit(0.2, "cm")) +
    ggspatial::annotation_north_arrow(location = "tr", which_north = "true",
                                      height = unit(1.0, "cm"), width = unit(0.8, "cm"),
                                      pad_x = unit(0.2, "cm"), pad_y = unit(0.2, "cm"),
                                      style = ggspatial::north_arrow_fancy_orienteering(text_size = 8)) +
    labs(title = titulo) +
    theme_void(base_size = 10) +
    theme(plot.title = element_text(face = "bold", size = 12, hjust = 0.5),
          legend.title = element_text(size = 10), legend.text = element_text(size = 9),
          plot.margin = margin(2, 4, 2, 4))
}

plotar_mapas_v2 <- function(dados, mapa_sf) {
  arquivo <- file.path(DIR_RASCUNHO, "figura01_mapa_rmc_2021_quatro_variaveis.png")
  ultimo_ano <- max(dados$ano)
  mapa_ano <- juntar_malha(dados |> filter(ano == ultimo_ano), mapa_sf)
  contorno_curitiba <- mapa_ano |> filter(id_municipio == COD_CURITIBA)
  numeracao <- numerar_municipios(dados)
  pontos <- pontos_municipios(mapa_sf, numeracao)
  especificacao <- tibble::tribble(
    ~variavel,            ~titulo,                                     ~nome_legenda,    ~rotulos,        ~opcao,
    "salario_medio_real", "Salário médio real formal",                 "R$ de 2021",     list(fmt_reais), "C",
    "prop_superior",      "Vínculos com ensino superior completo",     "% dos vínculos", list(fmt_pct),   "D",
    "dom_industrial",     "Dominância industrial (VAB da indústria)",  "% do VAB total", list(fmt_pct),   "E",
    "gini_setorial",      "Concentração setorial do emprego (Gini)",   "Índice (0 a 1)", list(fmt_num2),  "G"
  )
  mapas <- purrr::pmap(especificacao, function(variavel, titulo, nome_legenda, rotulos, opcao) {
    mapa_individual_v2(mapa_ano, contorno_curitiba, pontos, variavel, titulo, nome_legenda, rotulos[[1]], opcao)
  })
  numeracao_v2 <- numerar_municipios(dados)
  legenda_v2 <- painel_legenda(numeracao_v2, colunas = 1, titulo = "Municípios")
  grade_v2 <- patchwork::wrap_plots(mapas, ncol = 2, nrow = 2)
  grafico <- (grade_v2 | legenda_v2) + patchwork::plot_layout(widths = c(4, 1.1)) +
    patchwork::plot_annotation(
      title    = paste0("Distribuição espacial das variáveis centrais na RMC, ", ultimo_ano),
      subtitle = "29 municípios da RMC, numerados (legenda dos municípios ao lado); contorno preto destaca Curitiba",
      caption  = paste(FONTE_SALARIO, paste(FONTE_RAIS, FONTE_PIB, FONTE_MALHA), sep = "\n"),
      theme    = theme(plot.title = element_text(face = "bold", size = 15, hjust = 0.5),
                       plot.subtitle = element_text(size = 10, hjust = 0.5),
                       plot.caption = element_text(hjust = 0, size = 8, colour = "grey30")))
  ggsave(arquivo, grafico, width = 16.5, height = 11.6, units = "in", dpi = 300, bg = "white")
  arquivo
}

# Mapa de um ano, com a lateral: barra de cor vertical à direita e lista de municípios entre o mapa e a barra.
quadro_animacao_v2 <- function(dados, mapa_sf, animado = TRUE) {
  mapa_painel <- juntar_malha(dados, mapa_sf)
  contorno_curitiba <- mapa_sf |> filter(id_municipio == COD_CURITIBA)
  limites <- range(dados$salario_medio_real)
  numeracao <- numerar_municipios(dados)
  pontos <- pontos_municipios(mapa_sf, numeracao)
  bb <- sf::st_bbox(mapa_sf)
  larg <- bb[["xmax"]] - bb[["xmin"]]
  alt  <- bb[["ymax"]] - bb[["ymin"]]
  passo <- alt / (N_MUNICIPIOS + 1)
  x_lista <- bb[["xmax"]] + 0.05 * larg
  x_nome  <- x_lista + 0.06 * larg
  lista <- numeracao |> arrange(numero) |> mutate(y = bb[["ymax"]] - numero * passo)
  g <- ggplot(mapa_painel) +
    geom_sf(aes(fill = salario_medio_real), colour = "grey35", linewidth = 0.15) +
    geom_sf(data = contorno_curitiba, fill = NA, colour = "black", linewidth = 0.9) +
    camada_numeros(pontos, tamanho_circulo = 3.6, tamanho_texto = 2.0) +
    geom_point(data = lista, aes(x = x_lista, y = y), shape = 21, size = 2.6, fill = "white",
               colour = "black", stroke = 0.4, inherit.aes = FALSE) +
    geom_text(data = lista, aes(x = x_lista, y = y, label = numero), size = 2.0,
              fontface = "bold", inherit.aes = FALSE) +
    geom_text(data = lista, aes(x = x_nome, y = y, label = nome_municipio), hjust = 0,
              size = 2.7, colour = "grey10", inherit.aes = FALSE) +
    annotate("text", x = x_lista, y = bb[["ymax"]] + passo * 0.8, label = "Municípios",
             hjust = 0, size = 3.2, fontface = "bold") +
    scale_fill_viridis_c(name = "Salário médio real\n(R$ de 2021)", option = "C",
                         limits = limites, labels = fmt_reais, breaks = scales::breaks_pretty(n = 4),
                         guide = guide_colourbar(position = "right", title.position = "top", title.hjust = 0,
                                                 barheight = unit(6.5, "cm"), barwidth = unit(0.55, "cm"))) +
    ggspatial::annotation_scale(location = "bl", width_hint = 0.3, text_cex = 0.8,
                                height = unit(0.2, "cm"), pad_x = unit(0.3, "cm"), pad_y = unit(0.3, "cm")) +
    ggspatial::annotation_north_arrow(location = "tl", which_north = "true",
                                      height = unit(1.1, "cm"), width = unit(0.9, "cm"),
                                      pad_x = unit(0.3, "cm"), pad_y = unit(0.3, "cm"),
                                      style = ggspatial::north_arrow_fancy_orienteering(text_size = 9)) +
    coord_sf(xlim = c(bb[["xmin"]] - 0.04 * larg, x_nome + 0.42 * larg),
             ylim = c(bb[["ymin"]] - 0.04 * alt, bb[["ymax"]] + 0.06 * alt), expand = FALSE) +
    labs(
      title    = if (animado) "Rendimento médio real na RMC, {round(frame_time)}" else "Rendimento médio real na RMC, 2021",
      subtitle = "Escala de cor fixa para todos os anos. Contorno preto: Curitiba.",
      caption  = paste(FONTE_SALARIO, FONTE_MALHA, sep = "\n")
    ) +
    theme_void(base_size = 12) +
    theme(
      plot.title      = element_text(face = "bold", size = 15),
      plot.subtitle   = element_text(size = 10),
      plot.caption    = element_text(hjust = 0, size = 8, colour = "grey30", margin = margin(t = 10)),
      legend.title    = element_text(size = 11, face = "bold"),
      legend.text     = element_text(size = 10),
      legend.position = "right",
      legend.margin   = margin(0, 0, 0, 6),
      plot.background = element_rect(fill = "white", colour = NA),
      plot.margin     = margin(10, 10, 10, 10)
    )
  if (animado) g <- g + gganimate::transition_time(ano) + gganimate::ease_aes("linear")
  g
}

renderizar_gif_mapa_v2 <- function(dados, mapa_sf) {
  arquivo <- file.path(DIR_RASCUNHO, "animacao_mapa_salario_real_2012_2021_com_lista.gif")
  grafico <- quadro_animacao_v2(dados, mapa_sf, animado = TRUE)
  dir_quadros <- tempfile("quadros_mapa_v2_")
  dir.create(dir_quadros)
  on.exit(unlink(dir_quadros, recursive = TRUE), add = TRUE)
  gganimate::animate(grafico, renderer = gganimate::file_renderer(dir = dir_quadros, prefix = "q", overwrite = TRUE),
                     width = ANIM2_LARGURA, height = ANIM2_ALTURA, res = 110, fps = ANIM_FPS,
                     duration = ANIM_DURACAO)
  quadros <- sort(list.files(dir_quadros, pattern = "\\.png$", full.names = TRUE))
  if (length(quadros) != ANIM_FPS * ANIM_DURACAO) stop("Número de quadros inesperado: ", length(quadros), call. = FALSE)
  gifski::gifski(quadros, gif_file = arquivo, width = ANIM2_LARGURA, height = ANIM2_ALTURA,
                 delay = 1 / ANIM_FPS, progress = FALSE)
  arquivo
}

# Quadro de 2021 da animação, para conferência visual.
quadro_2021_v2 <- function(dados, mapa_sf) {
  arquivo <- file.path(DIR_RASCUNHO, "quadro_mapa_salario_real_2021_com_lista.png")
  g <- quadro_animacao_v2(dados |> filter(ano == 2021), mapa_sf, animado = FALSE)
  ggsave(arquivo, g, width = ANIM2_LARGURA / 110, height = ANIM2_ALTURA / 110, dpi = 110, bg = "white")
  arquivo
}

dados <- carregar_painel()
mapa_sf <- carregar_malha(dados)
print(plotar_mapas_v2(dados, mapa_sf))
print(quadro_2021_v2(dados, mapa_sf))
print(renderizar_gif_mapa_v2(dados, mapa_sf))
