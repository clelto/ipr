# Execute na raiz. Os três primeiros testes não dependem dos valores do arquivo.
source("dados/apendice-c/analise.R", encoding = "UTF-8")
stopifnot(resumir_espera(c(0, 10, 10.5))$no_prazo == 2L)
stopifnot(identical(resumir_espera(c(NA_real_, -1))$percentual, NA_real_))
stopifnot(resumir_espera(c(5, 10), limite_min = 5)$percentual == 50)

# Conferência manual da versão distribuída do arquivo.
stopifnot(identical(resultado$validas, c(6L, 4L, 2L)),
          identical(resultado$no_prazo, c(4L, 3L, 1L)),
          isTRUE(all.equal(resultado$percentual, c(400/6, 75, 50))),
          identical(atendimentos$ficha[pendentes], c("005", "006")))
invertido <- atendimentos[rev(seq_len(nrow(atendimentos))), ]
stopifnot(identical(analisar(invertido), resultado))
cat("Verificações concluídas.\n")
