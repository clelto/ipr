# IEE045 · Oficina de auditoria. Execute da raiz do projeto.
d <- read.csv2("dados/cap16/viagens.csv",
               colClasses = c("character", "numeric"), na.strings = "NA")
sugestao <- function(x, corte = 40) 100 * mean(x >= corte, na.rm = TRUE)

# Esta é a versão que será investigada. Modifique uma linha por vez.
minha_taxa <- function(x, corte = 40) {
  stopifnot(is.numeric(x), is.null(dim(x)), is.numeric(corte),
            length(corte) == 1L, is.finite(corte), corte > 0, corte <= 120)
  y <- x[is.finite(x) & x > 0 & x <= 120]
  if (!length(y)) return(NA_real_)
  100 * mean(y >= corte)
}

casos <- list(original = d$minutos[1:6], completo = d$minutos,
              zero = c(40,0), longa = c(30,121), limite = c(40,120),
              vazio = numeric(), decimal = c(39.9,40), sem_base = c(NA,0,121))
esperado <- c(50,50,100,0,100,NA_real_,50,NA_real_)
auditar <- function(f) {
  obtido <- vapply(casos, f, numeric(1))
  passou <- vapply(seq_along(casos), function(i) {
    if (is.na(esperado[i])) return(identical(obtido[[i]], NA_real_))
    isTRUE(all.equal(esperado[i], obtido[[i]]))
  }, logical(1))
  data.frame(caso=names(casos), esperado, obtido=unname(obtido), passou)
}
print(auditar(sugestao))
print(auditar(minha_taxa))
# Acrescente dois novos casos e as respectivas previsões.
# Verifique também minha_taxa(c(40, 50), 50) e uma entrada inválida.
