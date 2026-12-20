# Execute a partir da raiz do projeto. Testa os corretores do QMD em R nativo.
txt <- readLines("01-ambiente-r.qmd", encoding = "UTF-8", warn = FALSE)
inicios <- which(startsWith(txt, "```{.webr}"))
checks <- list()
for (i in inicios) {
  fim <- i + which(txt[(i + 1):length(txt)] == "```")[1]
  bloco <- txt[(i + 1):(fim - 1)]
  if (any(bloco == "#| check: true")) {
    id <- sub("#\\| exercise: ", "", grep("^#\\| exercise: ", bloco, value = TRUE))
    checks[[id]] <- parse(text = paste(bloco[!startsWith(bloco, "#|")], collapse = "\n"))
  }
}
stopifnot(length(checks) == 3L)
verificar <- function(id, resultado, objeto = NULL, esperado = TRUE) {
  aluno <- new.env(parent = baseenv())
  if (!is.null(objeto)) aluno$media_temp <- objeto
  e <- new.env(parent = baseenv())
  e$.result <- resultado
  e$.envir_result <- aluno
  r <- eval(checks[[id]], envir = e)
  stopifnot(identical(r$correct, esperado), is.character(r$message))
}
verificar("cap1-media", 40)
verificar("cap1-media", 39, esperado = FALSE)
verificar("cap1-media", NA_real_, esperado = FALSE)
verificar("cap1-media", c(40, 40), esperado = FALSE)
verificar("cap1-nomes", 32)
verificar("cap1-nomes", 0, esperado = FALSE)
verificar("cap1-nomes", "32", esperado = FALSE)
verificar("cap1-objeto", 31, 31)
verificar("cap1-objeto", 31, esperado = FALSE)
verificar("cap1-objeto", 30, 31, esperado = FALSE)
verificar("cap1-objeto", 31, 30, esperado = FALSE)
verificar("cap1-objeto", NA_real_, 31, esperado = FALSE)
stopifnot((20+35+50)/3 == 35, (20+44+50)/3 == 38,
          (15+25+40+45+50)/5 == 35,
          (27+30+33+30)/4 == 30, (27+30+33+34)/4 == 31)
cat("OK: 12 casos de correção automática e 5 resultados numéricos.\n")
