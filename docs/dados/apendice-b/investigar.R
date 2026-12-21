# IEE045 · Erros de propósito. Os exemplos são fictícios.
# Execute este script em uma sessão limpa do RStudio.
# Depois, tente investigar(1) ou investigar(1, "sum(c(25,30,40))").
# O código informado à função é executado no R. Use apenas sua própria tentativa.
casos_b <- c(
  "sum(c(25, 30, 40)",
  "c(25 40)",
  "mean(c(20, 40)))",
  "tempo total <- 45",
  "tempos <- c(20,40); mean(Tempos)",
  "media(c(20,40))",
  "round(25.56, casas=1)",
  "acima <- function(x, limite) x >= limite; acima(50)",
  "round(35.678, digits=1, digits=2)",
  "mean[1]",
  "x <- c(\"20\",\"40\"); x + 5",
  "x <- c(25,50); if (x >= 40) \"longa\" else \"curta\"",
  "x <- NA_real_; if (x >= 40) \"longa\" else \"curta\"",
  "i <- which(c(10,20) > 50); if (i > 0) \"sim\" else \"não\"",
  "x <- 50; if (x >= 40) break",
  "m <- matrix(1:6, nrow=3); m[4,2]",
  "x <- c(25,40,50); x[2,1]",
  "d <- data.frame(minutos=c(20,40)); d[, \"tempo\"]",
  "x <- c(10,20,30); x[c(1,-2)]",
  "data.frame(id=1:3, tempo=c(25,40))",
  "m <- matrix(1:6,3); colMeans(m[,1])",
  "as.numeric(c(\"25,5\",\"40\"))",
  "mean(c(\"25\",\"35\"))",
  "c(25,30,40) + c(5,10)",
  "sqrt(c(4,-9,16))",
  "max(c(NA_real_,NA_real_), na.rm=TRUE)",
  "r <- factor(c(\"Sul\",\"Sul\")); r[2] <- \"Norte\"; r",
  "matrix(1:5, nrow=3)",
  "read.table(text=\"id\\n1 25 30\", header=TRUE)",
  "x <- c(25,NA,40); sum(x == NA)",
  "as.numeric(factor(c(\"40\",\"25\",\"40\")))",
  "x <- numeric(0); length(1:length(x))",
  "d <- read.csv2(text=\"id;min\\n003;40\"); d$id",
  "x <- c(25,35,30,55,40,60); colSums(matrix(x,3))",
  "x <- c(25,NA,40,50); x[x >= 40]",
  "x <- c(40,0,121,30); c(sum(x>=40),length(x))",
  "0.1 + 0.2 == 0.3",
  "read.csv2(file.path(tempdir(),\"pasta_ausente_iee045\",\"viagens.csv\"))",
  "sample(1:6, size=8)",
  "plot(c(5,10,15),c(25,40))",
  "d <- data.frame(id=c(\"003\",\"001\"),x=c(40,25)); d$x <- sort(d$x); d$id[1]")
investigar <- function(numero, codigo = casos_b[[numero]]) {
  stopifnot(numero %in% seq_along(casos_b))
  avisos <- character()
  erro <- NULL
  valor <- tryCatch(withCallingHandlers(
    eval(parse(text=codigo), envir=new.env(parent=base::globalenv())),
    warning=function(w) {
      avisos <<- c(avisos,conditionMessage(w))
      invokeRestart("muffleWarning")
    }),error=function(e) {
      erro <<- conditionMessage(e)
      NULL
    })
  list(tipo=if(!is.null(erro)) "E" else if(length(avisos)) "A" else "S",
       erro=erro, avisos=avisos, valor=valor)
}
# E = erro, A = aviso, S = sem erro ou aviso. S não garante a resposta certa.
