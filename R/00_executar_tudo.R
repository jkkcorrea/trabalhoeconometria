# =============================================================================
# Execução de todo o pipeline, na ordem, cada script em um processo separado
#
# Uso, a partir da raiz do projeto:  Rscript R/00_executar_tudo.R
# O script 01 (coleta, cerca de 3,5 GB de download da RAIS) só roda se a variável
# de ambiente INCLUIR_EXTRACAO for "sim".
# =============================================================================
# -----------------------------------------------------------------------------
# ATENÇÃO (professor): antes de executar, troque o texto entre aspas abaixo pelo
# caminho da pasta "trabalho econometria" no seu computador, com barras "/".
# Exemplo no Windows:  "C:/Users/SEU_USUARIO/Documents/trabalho econometria"
# Enquanto o texto for o de exemplo, o script para e não executa nada.
# -----------------------------------------------------------------------------
CAMINHO_DO_PROJETO <- "COLOQUE_AQUI_O_CAMINHO_DA_PASTA_DO_PROJETO"

if (grepl("COLOQUE_AQUI", CAMINHO_DO_PROJETO, fixed = TRUE)) {
  stop("Preencha CAMINHO_DO_PROJETO em R/00_executar_tudo.R com o caminho da pasta do projeto no seu computador.",
       call. = FALSE)
}
if (!dir.exists(CAMINHO_DO_PROJETO)) {
  stop("A pasta indicada em CAMINHO_DO_PROJETO não existe: ", CAMINHO_DO_PROJETO, call. = FALSE)
}
setwd(CAMINHO_DO_PROJETO)
if (!dir.exists("R") || !dir.exists("dados_brutos")) {
  stop("O diretório de trabalho atual (", getwd(), ") não é a raiz do projeto.", call. = FALSE)
}

scripts <- c(
  "02_tratamento_painel.R", "03_aede_visualizacoes.R", "04_modelagem_diagnosticos.R",
  "05_autocorrelacao_municipios.R", "06_especificacao_chow.R", "07_memorial_modelo_2.R"
)
if (identical(Sys.getenv("INCLUIR_EXTRACAO"), "sim")) scripts <- c("01_extracao_dados.R", scripts)

executavel <- file.path(R.home("bin"), "Rscript")
resultado <- data.frame(script = scripts, situacao = NA_character_, segundos = NA_real_)
for (i in seq_along(scripts)) {
  inicio <- Sys.time()
  status <- system2(executavel, c("--vanilla", file.path("R", scripts[i])), stdout = FALSE, stderr = FALSE)
  resultado$situacao[i] <- if (status == 0) "ok" else paste("erro (status", status, ")")
  resultado$segundos[i] <- round(as.numeric(difftime(Sys.time(), inicio, units = "secs")), 1)
  message(sprintf("%-32s %s (%.1f s)", scripts[i], resultado$situacao[i], resultado$segundos[i]))
  if (status != 0) stop("O script ", scripts[i], " terminou com erro; veja a mensagem rodando-o isoladamente.", call. = FALSE)
}
print(resultado, row.names = FALSE)
