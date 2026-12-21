
# Laboratório 1
x <- c(25, 40, NA, 50)
ok <- x >= 40
sum(ok, na.rm = TRUE)
which(ok)
x[which(ok)]

# Laboratório 2
tempos <- c(25, 30, 40, 35, 55, 60)
a <- matrix(tempos, nrow = 3, ncol = 2)
b <- matrix(tempos, nrow = 3, ncol = 2, byrow = TRUE)
a
b
c(sum(a), sum(b))
rbind(por_coluna = colSums(a), por_linha = colSums(b))
rbind(por_coluna = rowSums(a), por_linha = rowSums(b))

# Laboratório 3
d <- data.frame(ficha = c("003", "001", "005"),
                minutos = c(40, 25.5, 35))
sort(d$minutos)
i <- order(d$minutos)
i
d[i, ]

# Laboratório 4
tempo <- factor(c("40", "25", "40"), levels = c("25", "40"))
levels(tempo)
as.numeric(tempo)
as.numeric(as.character(tempo))

# Laboratório 5
rota <- c("Norte","Norte","Sul","Norte","Sul","Norte")
x <- c(25.5, 40, 35, 120, 50, 30)
p <- tapply(x >= 50, rota, mean)
table(rota)
100 * p
c(rotas = 100 * mean(p), viagens = 100 * mean(x >= 50))

# Laboratório 6
a <- c("003","006","008")
b <- c("008","006","003","003")
setequal(a, b)
identical(sort(a), sort(b))
isTRUE(all.equal(0.1 + 0.2, 0.3))
