# =============================================================================
# Trabalho de Econometria I (UFPR): execução de todo o pipeline, na ordem
#
# PASSO 1 (primeiro arquivo a abrir, em cada máquina): preencha a seção
#         PARÂMETROS abaixo. Só ela precisa ser editada.
# PASSO 2 (depois): rode este arquivo inteiro (ver abaixo).
#
# COMO RODAR NO WINDOWS
#   a) RStudio: abra este arquivo, preencha os parâmetros e clique em "Source"
#      (ou Ctrl+Shift+S). Não é preciso setwd(): o script muda a pasta sozinho.
#   b) Terminal do Windows (cmd ou PowerShell), com o caminho completo do Rscript.exe
#      (o R não fica no PATH). Ajuste a versão 4.5.1 à que você instalou:
#        "C:\Program Files\R\R-4.5.1\bin\Rscript.exe" "C:\Users\SEU_USUARIO\Documents\trabalho econometria\R\00_executar_tudo.R"
#      Nesse caso, o CAMINHO_DO_PROJETO abaixo continua sendo obrigatório.
#   Se o script disser que não achou o Rscript, use a opção (a).
#
# COMO RODAR NO LINUX OU MACOS
#   Rscript "<pasta do projeto>/R/00_executar_tudo.R"
#
# Cada script (02 a 07) roda em um processo separado, na ordem indicada.
# =============================================================================


# -----------------------------------------------------------------------------
# PARÂMETROS (preencher os parâmetros inicialmente)
# -----------------------------------------------------------------------------

# 1. Pasta do projeto "trabalho econometria" no seu computador (OBRIGATÓRIO).
#    Use barras "/". Exemplo no Windows: "C:/Users/SEU_USUARIO/Documents/trabalho econometria"
CAMINHO_DO_PROJETO <- "COLOQUE_AQUI_O_CAMINHO_DA_PASTA_DO_PROJETO"

# 2. Biblioteca onde ficam os pacotes do R (opcional).
#    Vazio = automático: a primeira biblioteca do R com permissão de gravação
#    (a biblioteca do usuário que o próprio R já usa). Exemplo: "D:/R/bibliotecas/4.5"
BIBLIOTECA_PACOTES <- ""

# 3. Instalar sozinho os pacotes que faltarem (TRUE ou FALSE).
INSTALAR_PACOTES_AUSENTES <- TRUE

# 4. Pasta do cache dos arquivos .7z da RAIS (opcional; só o script 01 usa).
#    Vazio = automático: Windows %LOCALAPPDATA%/trabalho_econometria_rais;
#    Linux ~/.cache/trabalho_econometria_rais. Mantenha fora do OneDrive.
CACHE_RAIS <- ""

# 5. Refazer a coleta (script 01). TRUE baixa cerca de 3,5 GB da RAIS e consulta
#    as APIs do IBGE, do Banco Central e do Ministério do Trabalho.
#    FALSE (padrão): usa os dados já incluídos em dados_brutos/ (versionados no git).
INCLUIR_EXTRACAO <- FALSE

# 6. Plano B: usar só os dados já baixados (se as APIs falharem).
#    Para ativar, DESCOMENTE a linha abaixo (apague o "# " do início da linha).
#    Não consulta APIs nem baixa a RAIS; usa os arquivos de dados_brutos/, e o script
#    para se algum deles estiver faltando. Os scripts 02 a 07 já leem essa pasta.
# SOMENTE_DADOS_LOCAIS <- TRUE


# -----------------------------------------------------------------------------
# Conferência dos parâmetros
# -----------------------------------------------------------------------------
if (grepl("COLOQUE_AQUI", CAMINHO_DO_PROJETO, fixed = TRUE)) {
  stop("Preencha CAMINHO_DO_PROJETO em R/00_executar_tudo.R (seção PARÂMETROS, passo 1).",
       call. = FALSE)
}
if (!dir.exists(CAMINHO_DO_PROJETO)) {
  stop("A pasta indicada em CAMINHO_DO_PROJETO não existe: ", CAMINHO_DO_PROJETO, call. = FALSE)
}
setwd(CAMINHO_DO_PROJETO)
if (!dir.exists("R") || !dir.exists("dados_brutos")) {
  stop("A pasta ", getwd(), " não parece a raiz do projeto (faltam R/ ou dados_brutos/).", call. = FALSE)
}

if (exists("SOMENTE_DADOS_LOCAIS") && isTRUE(SOMENTE_DADOS_LOCAIS)) {
  arquivos_brutos <- c("pib_sidra.rds", "macro_bacen.rds", "rais.rds", "distancias.rds", "malha_rmc.rds")
  faltam <- arquivos_brutos[!file.exists(file.path("dados_brutos", arquivos_brutos))]
  if (length(faltam) > 0) {
    stop("Dados locais incompletos em dados_brutos/: faltam ", paste(faltam, collapse = ", "), ".", call. = FALSE)
  }
  INCLUIR_EXTRACAO <- FALSE
  message("Modo dados locais: APIs e RAIS não serão consultadas; usando dados_brutos/.")
}

biblioteca_informada <- nzchar(BIBLIOTECA_PACOTES)
if (!biblioteca_informada) {
  gravavel <- .libPaths()[file.access(.libPaths(), 2) == 0]
  if (length(gravavel) == 0) stop("Nenhuma biblioteca do R com permissão de gravação. Informe BIBLIOTECA_PACOTES.", call. = FALSE)
  BIBLIOTECA_PACOTES <- gravavel[1]
}
if (!nzchar(CACHE_RAIS)) {
  CACHE_RAIS <- if (nzchar(Sys.getenv("LOCALAPPDATA"))) {
    file.path(Sys.getenv("LOCALAPPDATA"), "trabalho_econometria_rais")
  } else {
    file.path(Sys.getenv("HOME"), ".cache", "trabalho_econometria_rais")
  }
}
if (!dir.exists(BIBLIOTECA_PACOTES)) dir.create(BIBLIOTECA_PACOTES, recursive = TRUE, showWarnings = FALSE)

# Os scripts filhos leem estes valores do ambiente. R_LIBS_USER só é definida se
# o professor informou a biblioteca: definida vazia, substituiria a do próprio R.
# Se a biblioteca foi informada, as bibliotecas padrão do R continuam na lista.
if (biblioteca_informada) {
  Sys.setenv(R_LIBS_USER = paste(unique(c(BIBLIOTECA_PACOTES, .libPaths())), collapse = .Platform$path.sep))
}
Sys.setenv(TRABALHO_ECONOMETRIA_CACHE = CACHE_RAIS)
.libPaths(c(BIBLIOTECA_PACOTES, .libPaths()))


# -----------------------------------------------------------------------------
# Pacotes necessários (união dos scripts; os da coleta só se INCLUIR_EXTRACAO)
# -----------------------------------------------------------------------------
pacotes_projeto <- c(
  "dplyr", "tidyr", "purrr", "readr", "tibble", "stringr", "sf", "ggplot2",
  "gganimate", "gifski", "transformr", "ggridges", "ggrepel", "patchwork", "viridis",
  "ggspatial", "scales", "png", "car", "lmtest", "sandwich"
)
pacotes_coleta <- c("fs", "lubridate", "sidrar", "rbcb", "geobr", "archive", "data.table")
if (isTRUE(INCLUIR_EXTRACAO)) pacotes_projeto <- c(pacotes_projeto, pacotes_coleta)

pacotes_faltantes <- function() {
  pacotes_projeto[!vapply(pacotes_projeto, requireNamespace, logical(1), quietly = TRUE)]
}
ausentes <- pacotes_faltantes()
if (length(ausentes) > 0 && isTRUE(INSTALAR_PACOTES_AUSENTES)) {
  message("Instalando pacotes ausentes em ", BIBLIOTECA_PACOTES, ": ", paste(ausentes, collapse = ", "))
  utils::install.packages(ausentes, lib = BIBLIOTECA_PACOTES, repos = "https://cloud.r-project.org",
                          dependencies = c("Depends", "Imports", "LinkingTo"))
  ausentes <- pacotes_faltantes()
}
if (length(ausentes) > 0) {
  stop("Pacotes ausentes: ", paste(ausentes, collapse = ", "),
       ". Instale-os, ou ponha INSTALAR_PACOTES_AUSENTES <- TRUE.", call. = FALSE)
}


# -----------------------------------------------------------------------------
# Onde os arquivos são gravados (conferir antes de rodar)
# -----------------------------------------------------------------------------
message("\nPasta do projeto:        ", getwd())
message("Biblioteca de pacotes:   ", BIBLIOTECA_PACOTES)
message("Cache da RAIS (.7z):     ", CACHE_RAIS, if (isTRUE(INCLUIR_EXTRACAO)) "" else "  (não usado: INCLUIR_EXTRACAO é FALSE)")
message("dados_brutos/           : dados das APIs e da RAIS, usados pela etapa 2")
message("dados_processados/      : painel de 290 observações e estatísticas descritivas")
message("figuras_graficos/       : figuras e animações (etapas 3 a 6)")
message("resultados_econometricos/: tabelas dos modelos e dos testes (etapas 4 a 7)\n")


# -----------------------------------------------------------------------------
# Execução dos scripts, na ordem
# -----------------------------------------------------------------------------
scripts <- c(
  "02_tratamento_painel.R", "03_aede_visualizacoes.R", "04_modelagem_diagnosticos.R",
  "05_autocorrelacao_municipios.R", "06_especificacao_chow.R", "07_memorial_modelo_2.R"
)
if (isTRUE(INCLUIR_EXTRACAO)) scripts <- c("01_extracao_dados.R", scripts)

# Localiza o Rscript (no Windows ele pode estar em bin/ ou em bin/x64/).
nome_executavel <- if (.Platform$OS.type == "windows") "Rscript.exe" else "Rscript"
candidatos <- c(file.path(R.home("bin"), nome_executavel), file.path(R.home("bin"), "x64", nome_executavel))
achados <- candidatos[file.exists(candidatos)]
if (length(achados) == 0) {
  stop("Rscript não encontrado em ", paste(candidatos, collapse = " nem em "),
       ". Rode este arquivo pelo RStudio (Source), que não precisa dele.", call. = FALSE)
}
executavel <- achados[1]
resultado <- data.frame(script = scripts, situacao = NA_character_, segundos = NA_real_)
for (i in seq_along(scripts)) {
  inicio <- Sys.time()
  # Os erros e as mensagens de cada script aparecem no console (stderr).
  status <- system2(executavel, c("--vanilla", file.path("R", scripts[i])), stdout = FALSE, stderr = "")
  resultado$situacao[i] <- if (status == 0) "ok" else paste("erro (status", status, ")")
  resultado$segundos[i] <- round(as.numeric(difftime(Sys.time(), inicio, units = "secs")), 1)
  message(sprintf("%-32s %s (%.1f s)", scripts[i], resultado$situacao[i], resultado$segundos[i]))
  if (status != 0) {
    stop("O script ", scripts[i], " terminou com erro; rode-o isoladamente para ver a mensagem.", call. = FALSE)
  }
}
print(resultado, row.names = FALSE)
