pasta15 <- "dados/cap15"
arquivo15 <- function(nome) file.path(pasta15, nome)
lote <- read.csv2(arquivo15("lote.csv"), na.strings="NA",
                  colClasses=c("character","numeric"))
validar <- function(d, minimo, maximo) {
  stopifnot(is.character(d$ficha), !anyNA(d$ficha),
            all(grepl("^[0-9]{3}$", d$ficha)), !anyDuplicated(d$ficha),
            is.numeric(d$minutos), all(is.na(d$minutos) | is.finite(d$minutos)),
            is.numeric(minimo), is.numeric(maximo),
            length(minimo)==1, length(maximo)==1, is.finite(minimo),
            is.finite(maximo), 0 < minimo, minimo <= maximo, maximo <= 120)
}
referencia <- function(d, minimo, maximo) {
  x <- d$minutos
  sort(d$ficha[which(is.finite(x) & x >= minimo & x <= maximo)])
}
via_sql <- function(d, minimo, maximo) {
  con <- DBI::dbConnect(RSQLite::SQLite(), ":memory:")
  on.exit(DBI::dbDisconnect(con))
  DBI::dbWriteTable(con, "viagens", d)
  sql <- paste(readLines(arquivo15("consulta.sql")), collapse=" ")
  DBI::dbGetQuery(con, sql, params=list(minimo, maximo))$ficha
}
preparar <- function(metodos) {
  if ("Python" %in% metodos)
    reticulate::source_python(arquivo15("selecao.py"), envir=environment(preparar))
  if ("Cpp" %in% metodos)
    Rcpp::sourceCpp(arquivo15("selecao.cpp"), env=environment(preparar))
}
via_python <- function(d, minimo, maximo) {
  valores <- lapply(d$minutos, function(z) if (is.na(z)) NULL else z)
  i <- indices_python(valores, minimo, maximo)
  sort(d$ficha[as.integer(unlist(i, use.names=FALSE)) + 1L])
}
via_cpp <- function(d, minimo, maximo) {
  i <- indices_cpp(d$minutos, minimo, maximo)
  sort(d$ficha[i + 1L])
}
comparar <- function(d=lote, minimo=40, maximo=120,
                     metodos=c("SQL","Python","Cpp")) {
  validar(d, minimo, maximo)
  funcoes <- list(R=referencia, SQL=via_sql, Python=via_python, Cpp=via_cpp)
  stopifnot(all(metodos %in% names(funcoes)[-1]), !anyDuplicated(metodos))
  ids <- lapply(funcoes[c("R",metodos)], function(f) f(d,minimo,maximo))
  iguais <- vapply(ids, identical, logical(1), ids$R)
  if (!all(iguais)) {
    print(ids)
    stop("Divergência em ",paste(names(ids)[!iguais],collapse=", "))
  }
  ids
}
relatorio <- function(d=lote, minimo=40, maximo=120,
                      metodos=c("SQL","Python","Cpp")) {
  res <- comparar(d,minimo,maximo,metodos)
  x <- d$minutos[match(res$R,d$ficha)]
  dir.create("resultados",showWarnings=FALSE)
  writeLines(c("---","title: 'Conferência das viagens'","lang: pt-BR","---","",
    "Dados didáticos do Capítulo 15.",
    sprintf("Intervalo fechado de %g a %g minutos.",minimo,maximo),
    paste("Métodos comparados em ordem de ficha —",paste(names(res),collapse=", ")),
    "",paste("Fichas —",if(length(x)) paste(res$R,collapse=", ") else "nenhuma"),
    "",sprintf("Quantidade %d. Soma de %g min.",length(x),sum(x)),
    if(length(x)) sprintf("Média de %.2f min.",mean(x)) else "Média indefinida."),
    "resultados/relatorio15.qmd")
  invisible(res)
}
