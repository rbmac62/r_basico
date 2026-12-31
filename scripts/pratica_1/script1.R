## Disciplina Ecologia de Paisagens ##
## Pos Graduação em Ecologia        ##
## Aulas práticas                   ##
######################################

library(dplyr)
## Prática 1
setwd("/Volumes/dados/analises/eco_pais/pratica_1")

x <- 2
x = 2
x + 1
x
y = x ^ 5
y
area1 = "mata"
area2 = "cerrado"

area2 == "mata"
area2 != "cerrado" # testa se a variavel é diferente de "cerrado'
area2
y > 2
y == 1

v1 = c(1,2,3)
v2 = c(4,5,6)

v1 + v2
v3 = c(v1, v2)
v3

v2 = mean(c(4,5,6,7,10))
c(4,5,6,7,10) %>% mean() -> v3
v2
v3

### Listas no R
l1 = c(1,2,3,4,5,6,7,8)
l1
l1 = 1:8
l1 = seq(1,8)
str(l1)
l1[5]
l1[c(6,3)]
class(l1)
ls()
l2 = c("g","f","e","d","c","b","a")
l3 = c("m","m","c","m","c")
class(l2)
listas = list(l1,l2,l3) # junta os tres objetos em um objeto tipo lista
listas
class(listas)
listas[2]
listas[c(1,3)]
listas[[3]][2]
listas[[1]]>5

l1 = 1:10
l2 = seq(10,20, by=2)
l1
l2
l3 = trunc(runif(8,min=1,max=20))
l3
listas = list(l1,l2,l3)
listas
lapply(listas,mean) # aplica uma funcao (mean) para todas as listas
lapply(listas,sd)
mean(listas[[1]])
mean(listas[[2]])
mean(listas[[3]])

### Matrizes
m = matrix(l1,byrow=T,ncol=2)
m
m1 = matrix(l1,ncol=2);m1
m[4,2]
m[]
m
m[,2]
m[c(4,5,1),2]
m1 = m1 * 3
m1
rowSums(m)
m
colSums(m)
colMeans(m)
m1=t(m1)
m1
barplot(m1)
barplot(m1,col=c("orange","brown"), dens=20,names.arg = 1:5,
        xlab="Colunas da matriz", ylab="Valores")

## Data frames
a = c(5,8,3,5,3,6,4,4,2,9,8,8,5,4,6)
b = c(2,1,1,1,2,2,2,1,1,1,1,1,2,1,1)
length(b)
tabela = cbind(a,b);tabela # combina objetos pela coluna
tabela1 = rbind(a,b);tabela1 # combina objetos pela linha
str(tabela)
class(tabela)
is.data.frame(tabela)
tabela = data.frame(tabela)
names(tabela)
a
rm(a,b)
a
tabela$a
summary(tabela)
View(tabela)
mean(tabela$a)
mean(tabela$a[tabela$b==1])
mean(tabela$a[tabela$b==2])
boxplot(tabela$a,tabela$b)
boxplot(tabela$a~tabela$b)
points(1,mean(tabela$a[tabela$b==1]), pch=21, bg="orange")
points(2,mean(tabela$a[tabela$b==2]), pch=21, bg="orange")

## Importar uma tabela de dados
library(data.table)
tab = "/Volumes/dados/analises/eco_pais/tabelas/"
dir()
dir(tab)
?paste
paste("Hello","world")
paste("Hello","world", sep="")
tabela = fread(paste(tab,"riqueza_aves.csv",sep=""),h=T)
View(tabela)
names(tabela)
plot(tabela$IDH,tabela$Areas)
plot(tabela$IDH,tabela$Areas,pch=20, xlab="IDH", ylab="No. de áreas")
text(tabela$IDH,tabela$Areas+600,tabela$Pais,cex=0.7)
idh = mean(tabela$IDH)
abline(v=idh,col="red", lty=2)
log.pop = log(tabela$Populacao)
pop = ifelse(log.pop >= mean(log.pop),1,2)
pop

plot(tabela$IDH,tabela$Areas,pch=20, xlab="IDH", ylab="No. de áreas", col=pop)
abline(v=idh,col="red", lty=2)
abline(h=mean(tabela$Areas),col="red", lty=2)
text(tabela$IDH,tabela$Areas+500,tabela$Pais,cex=0.65)
legend(0.6,25000,c("Populosos","Não-populosos"), fill=pop,cex=0.8)
