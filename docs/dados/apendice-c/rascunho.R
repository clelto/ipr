# Versão inicial para revisão. Use a raiz do projeto como diretório de trabalho.
d=read.csv2("dados/apendice-c/atendimentos.csv")
x=d[,3]
p=100*mean(x<10,na.rm=TRUE)
print(p)
