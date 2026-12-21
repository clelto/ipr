# IEE045 · Execute cada bloco completo.

# Laboratório 1
espera_min <- c(0, 5, 10, 15, NA, -2, 10.5, 8)

rascunho <- 100 * mean(espera_min < 10, na.rm = TRUE)

limite_min <- 10
legivel <- 100 * mean(espera_min < limite_min, na.rm = TRUE)

valida <- is.finite(espera_min) & espera_min >= 0
revisada <- 100 * mean(espera_min[valida] <= limite_min)

c(rascunho = rascunho, legivel = legivel, revisada = revisada)

# Laboratório 2
ficha <- sprintf("%03d", 1:8)
espera_min <- c(0, 5, 10, 15, NA, -2, 10.5, 8)
antes <- ficha[which(espera_min < 10)]
valida <- is.finite(espera_min) & espera_min >= 0
depois <- ficha[valida & espera_min <= 10]

list(nao_deveria_entrar = setdiff(antes, depois),
     deveria_entrar = setdiff(depois, antes),
     conferir = ficha[!valida])

# Laboratório 3
d <- data.frame(ficha = c("001", "002"), turno = c("manha", "tarde"),
                espera_min = c(0, 5))
outra_ordem <- d[c("ficha", "espera_min", "turno")]
outra_ordem[, 3]
identical(d[["espera_min"]], outra_ordem[["espera_min"]])

# Laboratório 4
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

x <- c(0, 5, 10, 15, NA, -2, 10.5, 8)
resumir_espera(x)
resumir_espera(x, limite_min = 5)
resumir_espera(c(NA_real_, -2))

# Laboratório 5
contar <- function(x, limite = 10) {
  valida <- is.finite(x) & x >= 0
  sum(valida & x <= limite)
}

stopifnot(contar(c(0, 10, 10.5)) == 2)
stopifnot(contar(c(NA_real_, -2)) == 0)
stopifnot(contar(c(5, 10), limite = 5) == 1)
"Três verificações concluídas"

# Laboratório 6
simular <- function() sample(1:6, size = 5, replace = TRUE)
set.seed(45)
primeira <- simular()
segunda <- simular()

set.seed(45)
repetida <- simular()
rbind(primeira, segunda, repetida)
identical(primeira, repetida)
