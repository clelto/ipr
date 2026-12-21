# IEE045 | Apêndice A | Prof. José Clelto Barros Gomes • UFAM
# Execute em sessão limpa. Os exemplos de simulação mudam a semente.
# Nos gráficos use o histórico do painel Plots para voltar.

# getwd() — Descobrir em qual pasta o R procura arquivos
# A chamada getwd() mostra o caminho. O teste retorna um lógico para não depender do computador.
is.character(getwd())

# ls() — Listar os objetos disponíveis
# Aqui a consulta fica restrita ao ambiente criado por local().
local({tempo <- 40; ls()})

# args() — Consultar os argumentos de uma função
# Passe o nome da função sem executá-la. Para a documentação completa, digite ?round.
args(round)

# print() — Exibir um resultado explicitamente
# Útil dentro de laços, onde uma expressão isolada pode não ser exibida.
print(25 + 15)

# sqrt() — Calcular a raiz quadrada
# Cada elemento produz uma raiz. Com números reais negativos, investigue o aviso e o NaN.
sqrt(c(4, 9, 16))

# abs() — Medir uma diferença em valor absoluto
# A distância perde o sinal. Para saber se houve aumento, preserve a diferença original.
abs(c(25, 40, 60) - 40)

# round() — Arredondar ao número de casas escolhido
# Arredonde para apresentar. Arredondar durações antes de classificar pode mudar o grupo.
round(100 * 2/3, digits = 2)

# log() — Calcular logaritmos
# O padrão é o logaritmo natural. Informe a base quando necessário.
log(c(1, 10, 100), base = 10)

# exp() — Calcular a exponencial
# Para comparar resultados de ponto flutuante, consulte all.equal().
exp(log(40))

# paste() — Juntar textos usando um separador
# sep separa argumentos. collapse reúne os elementos do resultado em uma única string.
paste("Ficha", c("003","006"))

# paste0() — Juntar textos sem espaço automático
# A saída é texto. Guarde os valores numéricos para cálculos.
paste0(c(25, 50), "%")

# sprintf() — Formatar códigos com zeros à esquerda
# Use apenas se a largura da chave for conhecida. Na leitura, prefira preservar o texto original.
sprintf("%03d", c(1, 30, 120))

# c() — Construir um vetor de tempos
# Ao misturar números e texto, os números podem virar texto.
c(25.5, 40, 35)

# seq() — Criar uma sequência com passo escolhido
# Use length.out para escolher quantos valores gerar, incluindo as pontas quando possível.
seq(0, 60, by = 15)

# seq_len() — Gerar índices para uma quantidade de repetições
# Para zero repetições a saída é vazia. Compare com 1:0.
seq_len(0)

# seq_along() — Percorrer posições de um vetor
# Os índices começam em 1. Um vetor vazio produz uma sequência vazia.
seq_along(c(25, 30, 40))

# rep() — Repetir valores ou grupos
# each repete cada elemento. times repete o vetor completo quando recebe um único número.
rep(c("Ida","Volta"), each = 2)

# numeric() — Reservar espaço para resultados numéricos
# As posições começam com zero. Use rep(NA_real_, 3) para marcar valores ainda desconhecidos.
numeric(3)

# length() — Contar elementos, inclusive ausências
# Em um data frame, length conta colunas. Para linhas, use nrow().
length(c(25, NA, 40))

# typeof() — Inspecionar o tipo de armazenamento
# Compare com typeof(3). Um fator pode ter armazenamento inteiro e classe factor.
typeof(3L)

# class() — Identificar a classe de um objeto
# A classe orienta o comportamento de várias funções, inclusive print().
class(as.Date("2027-04-03"))

# is.numeric() — Verificar se um vetor é numérico
# Dígitos entre aspas são texto. A função apenas testa o objeto.
is.numeric(c("25","40"))

# as.numeric() — Converter texto em número
# Em fatores, passe antes por as.character(). A vírgula decimal exige tratamento.
as.numeric(c("25.5","40"))

# as.character() — Recuperar os rótulos de um fator
# Preserve identificadores como texto para manter zeros à esquerda.
as.character(factor(c("40","25")))

# is.na() — Localizar dados ausentes
# Use is.na(x) em vez de x == NA. NaN também é identificado.
is.na(c(0, NA, NaN, 40))

# is.nan() — Distinguir resultado numérico indefinido
# Compare com is.na(). A média de um vetor numérico vazio é NaN.
is.nan(c(NA_real_, NaN, 0))

# is.finite() — Reter números finitos
# Zero é finito. Exigir duração positiva é outra condição.
is.finite(c(0, Inf, -Inf, NA, NaN))

# is.null() — Testar se um objeto é NULL
# Um vetor vazio tem tipo e comprimento zero. NULL representa outra situação.
is.null(numeric(0))

# anyNA() — Verificar se existe alguma ausência
# Para saber quantas existem, use sum(is.na(x)).
anyNA(c(25, NA, 40))

# which() — Localizar posições que satisfazem uma condição
# A saída contém posições verdadeiras. Para obter os tempos, use x[which(x >= 40)].
which(c(25, 40, NA, 50) >= 40)

# which.max() — Localizar a posição do primeiro máximo
# Para recuperar todos os empates em um vetor sem ausências, use which(x == max(x)).
which.max(c(20, 50, 50))

# which.min() — Localizar a posição do primeiro mínimo
# A posição pode mudar ao ordenar os registros.
which.min(c(25, 10, 10))

# sort() — Ordenar os próprios valores
# Por padrão sort remove ausências. Defina na.last se precisar preservá-las.
sort(c(40, NA, 25), na.last = TRUE)

# order() — Obter a ordem para reorganizar linhas
# Em uma tabela, use d[order(d$minutos), ] para manter os campos de cada ficha juntos.
order(c(40, 25, 30))

# unique() — Listar valores distintos
# A primeira ocorrência é preservada. Investigue repetições antes de removê-las.
unique(c("Sul","Norte","Sul"))

# duplicated() — Marcar ocorrências repetidas
# A primeira ocorrência não é marcada na busca padrão.
duplicated(c("003","006","003"))

# match() — Localizar uma chave em outra sequência
# Devolve a primeira posição encontrada e NA para uma chave ausente.
match(c("006","012"), c("003","006"))

# setequal() — Comparar conjuntos ignorando ordem e repetições
# Se a quantidade de repetições importa, compare vetores ordenados.
setequal(c(1,2), c(2,1,1))

# any() — Saber se pelo menos uma condição é verdadeira
# Sem valores verdadeiros, uma ausência pode deixar a resposta indefinida.
any(c(25, 50, 30) >= 40)

# all() — Saber se todas as condições são verdadeiras
# all(logical(0)) é TRUE. Teste o comprimento se exigir observações.
all(c(25, 50, 30) > 0)

# ifelse() — Classificar cada elemento de um vetor
# Um teste ausente gera resultado ausente. Para uma decisão única de fluxo, use if.
ifelse(c(25, 40, NA) >= 40, "longa", "curta")

# isTRUE() — Exigir uma única resposta verdadeira
# Uma condição desconhecida não confirma a hipótese. Registre ausências quando necessário.
isTRUE(NA)

# matrix() — Distribuir valores em linhas e colunas
# O preenchimento padrão avança pelas linhas de cada coluna. Use byrow = TRUE para preencher por linha.
matrix(c(25,30,40,35,55,60), nrow = 3)

# array() — Organizar valores em várias dimensões
# A terceira dimensão pode indicar o dia da medição.
dim(array(1:12, dim = c(3,2,2)))

# dim() — Consultar dimensões
# A primeira dimensão é o número de linhas. Vetores simples normalmente têm dim igual a NULL.
dim(matrix(1:6, nrow = 3))

# nrow() — Contar linhas
# Conte linhas válidas separadamente quando houver critérios de inclusão.
nrow(data.frame(id = 1:3, tempo = c(25,40,50)))

# ncol() — Contar colunas
# O número de variáveis pode diferir do número de observações.
ncol(matrix(1:6, nrow = 3))

# cbind() — Juntar colunas lado a lado
# A união é por posição. Confira a ordem das fichas.
cbind(ida = c(25,30), volta = c(35,55))

# rbind() — Empilhar linhas
# Em data frames, confira nomes e tipos das colunas.
rbind(c(25,35), c(30,55))

# t() — Transpor linhas e colunas
# Transpor uma matriz pronta e alterar byrow na construção são operações diferentes.
t(matrix(1:6, nrow = 3))

# rowSums() — Somar ida e volta por ficha
# Cada linha produz um total. Com na.rm = TRUE, uma linha toda ausente pode virar zero.
rowSums(cbind(c(25,30,40), c(35,55,60)))

# colSums() — Somar tempos por sentido
# Cada coluna produz um total. Verifique se as colunas representam os grupos desejados.
colSums(cbind(ida=c(25,30,40), volta=c(35,55,60)))

# rowMeans() — Calcular médias por linha
# Cada ficha recebe uma média. Confirme se as medidas têm a mesma unidade.
rowMeans(cbind(c(25,30), c(35,55)))

# colMeans() — Calcular médias por coluna
# Cada sentido recebe uma média. O denominador pode variar com na.rm = TRUE.
colMeans(cbind(ida=c(25,30), volta=c(35,55)))

# data.frame() — Construir uma tabela com colunas de tipos diferentes
# Cada linha deve representar a mesma unidade de observação.
data.frame(ficha=c("001","003"), minutos=c(25.5,40))

# list() — Reunir objetos de comprimentos diferentes
# Use [[ ]] para extrair o conteúdo de um elemento e [ ] para manter uma sublista.
list(rota = "Sul", tempos = c(35,50))

# names() — Consultar nomes de componentes
# Consulte os nomes reais antes de escrever um acesso com $.
names(list(rota = "Sul", tempos = c(35,50)))

# str() — Examinar estrutura, tipos e exemplos de valores
# É uma boa primeira inspeção depois de importar um arquivo.
str(data.frame(id="003", minutos=40))

# factor() — Definir categorias e sua ordem de apresentação
# Níveis não observados podem ser importantes para mostrar categorias vazias.
factor(c("tarde","manha"), levels=c("manha","tarde"))

# levels() — Consultar níveis possíveis de uma variável categórica
# Um nível pode existir mesmo sem ter sido observado.
levels(factor("Sul", levels=c("Norte","Sul")))

# unlist() — Simplificar uma lista para um vetor
# O elemento NULL desaparece. Confira se isso afeta a posição das fichas.
unlist(list(40, NULL, 50))

# sum() — Somar valores ou contar condições verdadeiras
# TRUE contribui com 1. Se quiser a proporção, confira também o denominador.
sum(c(25,40,NA,50) >= 40, na.rm = TRUE)

# mean() — Calcular a média aritmética
# A exclusão das ausências muda a base da média. Informe quantos dados entraram.
mean(c(25,40,NA,55), na.rm = TRUE)

# median() — Calcular a mediana
# Com quatro valores, a mediana é a média dos dois valores centrais após ordenar.
median(c(25,40,35,120))

# min() — Obter o menor valor
# Para localizar a posição, consulte which.min().
min(c(25,40,35))

# max() — Obter o maior valor
# Verifique se há dados observados antes de remover ausências.
max(c(25,40,35))

# range() — Obter mínimo e máximo
# A amplitude total é a diferença entre os extremos.
range(c(25,40,35,120))

# diff() — Calcular diferenças consecutivas
# A ordem importa. Para amplitude total, use diff(range(x)).
diff(c(25,40,35))

# cumsum() — Calcular totais acumulados
# Cada posição soma os valores até ela. Uma ausência afeta os acumulados seguintes.
cumsum(c(25,30,40))

# sd() — Calcular o desvio padrão amostral
# O cálculo usa n menos 1 no denominador da variância. Uma observação é insuficiente.
sd(c(20,30,40))

# var() — Calcular a variância amostral
# Se a duração é medida em minutos, a variância é medida em minutos quadrados.
var(c(20,30,40))

# quantile() — Calcular quartis e percentis
# O método padrão é type = 7. Compare convenções antes de confrontar resultados de livros.
quantile(c(10,20,30,40,50), probs=c(.25,.5,.75))

# summary() — Obter um resumo inicial
# O resumo depende da classe do objeto. Examine str() quando a saída surpreender.
summary(c(10,20,30,40,50,NA))

# table() — Contar frequências por categoria
# Por padrão as ausências ficam fora. Explique a base da tabela.
table(c("Sul","Norte","Sul",NA), useNA="ifany")

# prop.table() — Converter contagens em proporções
# Em tabelas de duas entradas, margin = 1 usa totais de linha e margin = 2 usa totais de coluna.
prop.table(table(c("Sul","Norte","Sul","Norte")))

# tapply() — Resumir um vetor por grupo
# O segundo argumento indica os grupos. Confira seus tamanhos antes de combinar médias.
tapply(c(25,40,35), c("Norte","Norte","Sul"), mean)

# aggregate() — Construir tabela de resumos por grupo
# A interface de fórmula pode excluir linhas incompletas antes do cálculo.
aggregate(minutos ~ rota, data.frame(minutos=c(25,40,35), rota=c("N","N","S")), mean)

# apply() — Aplicar uma função por linha ou coluna
# Use 1 para linhas e 2 para colunas. Uma tabela mista pode ser convertida em matriz de texto.
apply(matrix(1:6, nrow=3), 2, max)

# lapply() — Aplicar uma função e manter uma lista
# Preserva um elemento de saída por entrada, inclusive com resultados de tamanhos diferentes.
lapply(list(c(25,35), c(40,50)), mean)

# sapply() — Aplicar e simplificar quando possível
# A estrutura pode mudar conforme a saída. Para exigir um formato, use vapply().
sapply(list(c(25,35), c(40,50)), mean)

# vapply() — Exigir um resultado com formato previsto
# numeric(1) especifica um número por grupo. Um resultado de tamanho errado gera erro.
vapply(list(c(25,35),c(40,50)), mean, numeric(1))

# set.seed() — Reproduzir uma sequência pseudoaleatória
# Fixe a semente antes da simulação. Repeti-la dentro de cada rodada pode gerar cópias da mesma amostra.
local({set.seed(45); a <- runif(3); set.seed(45); identical(a, runif(3))})

# sample() — Sortear elementos com ou sem reposição
# Para simular oito lançamentos de dado, permita repetições. Um único número positivo como entrada pode indicar o limite do sorteio.
local({set.seed(45); sample(1:6, size=8, replace=TRUE)})

# runif() — Gerar números uniformes
# O primeiro argumento determina quantos valores gerar. min e max fixam os extremos.
local({set.seed(45); round(runif(3, min=0, max=10), 2)})

# rnorm() — Simular valores de uma distribuição normal
# sd recebe o desvio padrão. A distribuição admite valores negativos.
local({set.seed(45); round(rnorm(3, mean=40, sd=5), 2)})

# rbinom() — Simular contagens de sucessos
# Aqui são quatro experimentos com dez tentativas cada e probabilidade 0,3 por tentativa.
local({set.seed(45); rbinom(4, size=10, prob=0.3)})

# replicate() — Repetir um experimento aleatório
# A expressão é avaliada novamente a cada rodada. rep repetiria o resultado já calculado.
local({set.seed(45); replicate(4, sum(sample(1:6, 2, replace=TRUE)))})

# read.csv2() — Ler tabela com ponto e vírgula e vírgula decimal
# Substitua text pela indicação file com o caminho do arquivo real. Preserve o código como texto.
read.csv2(text="ficha;minutos\n001;25,5", colClasses=c("character","numeric"))

# read.csv() — Ler tabela com vírgula e ponto decimal
# Compare com read.csv2(). Observe os separadores no arquivo bruto antes de escolher.
read.csv(text="rota,minutos\nSul,25.5")

# read.table() — Escolher separador e tratamento de ausências
# Defina explicitamente cabeçalho, separador, decimal e códigos de ausência.
read.table(text="id/min\nA/25\nB/ND", header=TRUE, sep="/", na.strings="ND")

# write.csv2() — Exportar tabela com vírgula decimal
# file vazio mostra o conteúdo no console. Para gravar, informe um caminho novo e confira antes de sobrescrever.
write.csv2(data.frame(ficha="001", minutos=25.5), file="", row.names=FALSE)

# head() — Inspecionar as primeiras linhas ou posições
# Uma amostra do início ajuda a conferir a leitura, mas pode esconder problemas mais adiante.
head(c(25,40,35,120), 2)

# tail() — Inspecionar o fim de uma sequência
# Útil para localizar rodapés em arquivos importados.
tail(c(25,40,35,120), 2)

# trimws() — Remover espaços nas extremidades
# Não elimina espaços internos. Revise as categorias depois da limpeza.
trimws(c(" Norte", "Sul "))

# tolower() — Padronizar texto em minúsculas
# Preserve a coluna original para conferir recodificações.
tolower(c("NORTE","Sul"))

# sub() — Substituir a primeira ocorrência de um padrão
# Exemplo sem separador de milhares. Prefira configurar dec na leitura do arquivo.
as.numeric(sub(",", ".", c("25,5","40"), fixed=TRUE))

# as.Date() — Converter texto em data
# Confira dia e mês em datas ambíguas. A exibição usual segue ano, mês e dia.
as.Date("03/04/2027", format="%d/%m/%Y")

# format() — Exibir uma data em outro formato
# O resultado é texto. Preserve a data original para calcular intervalos.
format(as.Date("2027-04-03"), "%d/%m/%Y")

# file.path() — Montar caminhos com os componentes da pasta
# Construir o caminho não garante que o arquivo exista. Confira com file.exists().
file.path("dados", "cap16", "viagens.csv")

# subset() — Filtrar linhas e escolher colunas
# Para funções com nomes de colunas dinâmicos, considere a indexação com colchetes.
subset(data.frame(id=1:3, x=c(25,40,50)), x>=40, select=id)

# merge() — Cruzar tabelas por chave
# all.x mantém as chaves da primeira tabela. Chaves repetidas podem multiplicar linhas.
merge(data.frame(id=c(1,2)), data.frame(id=2, rota="Sul"), by="id", all.x=TRUE)

# complete.cases() — Identificar linhas sem ausências
# Restrinja o teste às colunas exigidas pela análise para evitar exclusões desnecessárias.
complete.cases(data.frame(x=c(1,NA), y=c(2,3)))

# formals() — Examinar parâmetros e valores padrão
# Mostra a declaração dos argumentos. Para entender o cálculo, examine o corpo.
formals(function(x, corte=40) x >= corte)

# body() — Inspecionar o corpo de uma função
# Uma função curta ainda pode precisar tratar entradas vazias.
body(function(x) sum(x) / length(x))

# stopifnot() — Interromper ao detectar uma condição falsa
# Troque 25 por zero e antecipe onde a execução será interrompida.
local({x <- c(25,40); stopifnot(all(x>0)); sum(x)})

# identical() — Comparar objetos de modo estrito
# A classe de armazenamento importa. Um inteiro e um double podem ter o mesmo valor.
identical(1L, 1)

# all.equal() — Comparar resultados numéricos com tolerância
# Quando encontra diferenças, all.equal pode devolver texto explicativo. Envolva com isTRUE em decisões.
isTRUE(all.equal(0.1 + 0.2, 0.3))

# plot() — Relacionar duas variáveis quantitativas
# Cada ponto é uma viagem. O tempo total já inclui a espera, o que importa para a interpretação.
plot(c(5,10,5,20,15,0), c(25.5,40,35,120,50,30), xlab="Espera (min)", ylab="Total (min)", pch=19, col="#16635f")

# barplot() — Comparar contagens por categoria
# As alturas são fornecidas à função. Para dados individuais, obtenha as contagens com table().
barplot(c(Norte=4,Sul=2), ylab="Viagens", col="#16635f")

# hist() — Examinar a distribuição de tempos
# Por padrão, os intervalos são fechados à direita. Confira onde o valor 40 entra.
hist(c(25.5,40,35,120,50,30), breaks=seq(0,120,20), main="Duração", xlab="Minutos", ylab="Frequência", col="#87bcb0")

# boxplot() — Comparar distribuições de dois grupos
# Com poucos registros, confira também os valores individuais. Um ponto isolado merece investigação.
boxplot(list(Norte=c(25.5,40,120,30), Sul=c(35,50)), ylab="Minutos", col="#87bcb0")

# points() — Acrescentar pontos a um gráfico aberto
# Use o mesmo sistema de coordenadas. A área de desenho não se amplia automaticamente.
{plot(1:4, c(25,40,35,120), xlab="Viagem", ylab="Minutos"); points(4,120,pch=19,col="#a85419",cex=2)}

# abline() — Marcar um corte horizontal no gráfico
# h indica uma altura no eixo vertical. Para uma linha vertical, informe v.
{plot(1:4, c(25,40,35,120), xlab="Viagem", ylab="Minutos"); abline(h=40,col="#a85419",lwd=2,lty=2)}
