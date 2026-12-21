
# Laboratório 1
id <- sprintf("%03d", 1:6)
espera <- c(8, 4, NA, 9, -1, 6.4)
valida <- is.finite(espera) & espera >= 0
no_prazo <- valida & espera <= 8
list(validas = id[valida], atendidas = id[no_prazo],
     revisar = id[!valida])
100 * sum(no_prazo) / sum(valida)

# Laboratório 2
antes <- c(10, 20, 100, NA)
depois <- c(12, 19, NA, 80)
par <- is.finite(antes) & is.finite(depois) &
       antes >= 0 & depois >= 0
c(separadas = mean(depois, na.rm = TRUE) - mean(antes, na.rm = TRUE),
  pareadas = mean(depois[par] - antes[par]))

# Laboratório 3
a <- c(1, 2, 100)
b <- c(3, 4, 5, 6, 7)
centros <- c(median(a), median(b))
pesos <- c(length(a), length(b))
c(media_das_medianas = mean(centros),
  ponderada = weighted.mean(centros, pesos),
  mediana_geral = median(c(a, b)))

# Laboratório 4
valores <- c(4, 6, 8, 12, 15)
set.seed(45)
i <- sample.int(length(valores), size = 10, replace = TRUE)
i
valores[i]
mean(valores[i])
