# Execute na raiz do projeto; reproduz o ambiente de correção em R nativo.
txt <- readLines("01-ambiente-r.qmd", encoding = "UTF-8", warn = FALSE)
checks <- list()
for (i in which(startsWith(txt, "```{.webr}"))) {
  fim <- i + which(txt[(i+1):length(txt)] == "```")[1]
  bloco <- txt[(i+1):(fim-1)]
  if (any(bloco == "#| check: true")) {
    id <- sub("#\\| exercise: ", "", grep("^#\\| exercise: ", bloco, value = TRUE))
    checks[[id]] <- parse(text = paste(bloco, collapse = "\n"))
  }
}
stopifnot(length(checks) == 3L)
n <- 0L
verificar <- function(id, codigo, esperado = TRUE) {
  aluno <- new.env(parent = baseenv())
  res <- eval(parse(text = codigo), envir = aluno)
  e <- new.env(parent = baseenv())
  e$.result <- res
  e$.envir_result <- aluno
  e$.user_code <- codigo
  r <- eval(checks[[paste0("cap1-", id)]], envir = e)
  if (!identical(r$correct, esperado) || !is.character(r$message))
    stop(id, ": ", codigo, "\n", r$message)
  n <<- n + 1L
}
verificar("media", "t1 <- 20\nt2 <- 35\nt3 <- 50\nt4 <- 55\n(t1 + t2 + t3 + t4) / 4")
verificar("media", "t1 <- 10\nt2 <- 10\nt3 <- 10\nt4 <- 10\n(t1 + t2 + t3 + t4) / 4")
verificar("media", "t1 <- 20\nt2 <- 35\nt3 <- 50\nt4 <- 55\n40", FALSE)
verificar("media", "t1 <- 20\nt2 <- 35\nt3 <- 50\nt4 <- 55\n(t1+t2+t3+t4)/3", FALSE)
verificar("media", "t1 <- 20\nt2 <- 35\nt3 <- 50\nt4 <- 55\nt1+t2+t3+t4/4", FALSE)
verificar("media", "t1 <- 20\nt2 <- 35\nt3 <- 50\nt4 <- 55\nNA_real_", FALSE)
verificar("media", "t1 <- 20\nt2 <- 35\nt3 <- 50\nt4 <- 55\nc(40,40)", FALSE)
verificar("media", "t1 <- 20\nt2 <- 35\nt3 <- 50\nt4 <- 55\nmean(c(t1,t2,t3,t4))", FALSE)
verificar("nomes", "temperatura <- 32\ntemperatura")
verificar("nomes", "temperatura <- 18\ntemperatura")
verificar("nomes", "temperatura <- 32\n32", FALSE)
verificar("nomes", "temperatura <- 32\n\"32\"", FALSE)
verificar("nomes", "temperatura <- 32\ntemperatura+1", FALSE)
verificar("objeto", "t1 <- 29\nt2 <- 31\nt3 <- 33\nmedia_temp <- (t1 + t2 + t3) / 3\nmedia_temp")
verificar("objeto", "t1 <- 28\nt2 <- 29\nt3 <- 30\nmedia_temp <- (t1 + t2 + t3) / 3\nmedia_temp")
verificar("objeto", "t1 <- 29\nt2 <- 31\nt3 <- 33\n31", FALSE)
verificar("objeto", "t1 <- 29\nt2 <- 31\nt3 <- 33\nmedia_temp<-31\nmedia_temp", FALSE)
verificar("objeto", "t1 <- 29\nt2 <- 31\nt3 <- 33\nmedia_temp<-t2\nmedia_temp", FALSE)
verificar("objeto", "t1 <- 29\nt2 <- 31\nt3 <- 33\nmedia_temp<-(t1+t2+t3)/3\nt1", FALSE)
stopifnot((20+35+50)/3==35, (20+44+50)/3==38, (15+25+40+45+50)/5==35, (27+30+33+30)/4==30, (27+30+33+34)/4==31)
cat("OK:",n,"testes no capítulo 1.\n")
