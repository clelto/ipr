# IEE045 | Oficina fictícia de atendimento
# Unidade de análise: uma ficha por atendimento. Durações em minutos.
# O início imediato é válido. Uma duração negativa exige conferência.

ler_atendimentos <- function(arquivo) {
  if (!file.exists(arquivo)) stop("Confira o caminho do arquivo de entrada.")
  dados <- read.csv2(arquivo, na.strings = "NA", colClasses = "character")
  esperadas <- c("ficha", "turno", "espera_min")
  if (anyDuplicated(names(dados)) || !setequal(names(dados), esperadas)) {
    stop("Confira as três colunas do arquivo.")
  }
  if (anyNA(dados$ficha) || anyDuplicated(dados$ficha) ||
      !all(grepl("^[0-9]{3}$", dados$ficha))) {
    stop("Cada ficha deve ter três algarismos e ser única.")
  }
  if (!all(dados$turno %in% c("manha", "tarde"))) stop("Turno desconhecido.")
  texto <- dados$espera_min
  if (!all(is.na(texto) | grepl("^-?[0-9]+(,[0-9]+)?$", texto))) {
    stop("Use minutos com vírgula decimal ou NA.")
  }
  dados$espera_min <- as.numeric(sub(",", ".", texto, fixed = TRUE))
  dados
}

resumir_espera <- function(espera_min, limite_min = 10) {
  stopifnot(is.numeric(espera_min), is.null(dim(espera_min)),
            is.numeric(limite_min), length(limite_min) == 1L,
            is.finite(limite_min), limite_min >= 0)
  valida <- is.finite(espera_min) & espera_min >= 0
  total <- sum(valida)
  no_prazo <- sum(espera_min[valida] <= limite_min)
  percentual <- if (total == 0) NA_real_ else 100 * no_prazo / total
  data.frame(recebidas = length(espera_min), validas = total,
             excluidas = length(espera_min) - total,
             no_prazo = no_prazo, percentual = percentual)
}

analisar <- function(dados, limite_min = 10) {
  geral <- resumir_espera(dados$espera_min, limite_min)
  turnos <- c("manha", "tarde")
  por_turno <- lapply(turnos, function(t) {
    resumir_espera(dados$espera_min[dados$turno == t], limite_min)
  })
  tabela <- rbind(geral, do.call(rbind, por_turno))
  data.frame(grupo = c("geral", turnos), limite_min = limite_min, tabela)
}

# A pasta de trabalho deve ser a raiz do projeto.
arquivo <- file.path("dados", "apendice-c", "atendimentos.csv")
atendimentos <- ler_atendimentos(arquivo)
resultado <- analisar(atendimentos, limite_min = 10)
print(resultado, row.names = FALSE)
pendentes <- !is.finite(atendimentos$espera_min) | atendimentos$espera_min < 0
print(atendimentos[pendentes, ], row.names = FALSE)

