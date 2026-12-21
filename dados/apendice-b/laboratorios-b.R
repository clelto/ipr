# Execute cada bloco em uma sessão limpa. O aviso do segundo laboratório é proposital.

# Laboratório 1
tempos <- c(20, 40)
media <- mean(tempos)
tempos <- c(20, 40, 90)
tryCatch(media <- mean(Tempos), error = conditionMessage)
c(guardada = media, recalculada = mean(tempos))

# Laboratório 2
bruto <- c("25,5", "40", "35")
x <- as.numeric(bruto)
which(is.na(x) & !is.na(bruto))
y <- as.numeric(sub(",", ".", bruto, fixed = TRUE))
c(antes = mean(x, na.rm = TRUE), depois = mean(y))

# Laboratório 3
m <- matrix(c(25, 30, 40, 35, 55, 60), nrow = 3)
dim(m[1:2, ])
dim(m[1, ])
tryCatch(colSums(m[1, ]), error = conditionMessage)
colSums(m[1, , drop = FALSE])

# Laboratório 4
x <- numeric(0)
1:length(x)
seq_along(x)
contagem <- 0L
for (i in 1:length(x)) contagem <- contagem + 1L
contagem

# Laboratório 5
x <- c(25, 35, 30, 55, 40, 60)
a <- matrix(x, nrow = 3)
b <- matrix(x, nrow = 3, byrow = TRUE)
c(sum(a), sum(b))
rbind(a = colSums(a), b = colSums(b))

# Laboratório 6
selecionar <- function(x) which(x > 40 & x <= 120)
x <- c(39.9, 40, 120, 121, NA)
esperado <- c(2L, 3L)
obtido <- selecionar(x)
obtido
tryCatch({
  stopifnot(identical(obtido, esperado))
  "Teste aprovado"
}, error = conditionMessage)
