## Curso de Ecologia de Paisagens
## PG Ecologia - UnB
## Ricardo B. Machado
## http://conservacao.bio.br


###### Parte 1 - tipos de elementos no R

### Variaveis no R
x = 1
x = x + 1
x + 1
y = x*5
y
area1 = "mata" # area1 <- "mata" ou "mata" -> area1
area2 = "cerrado"

area1 == area2
area2 != area1


y > x

v1 = c(1,2,3)
v2 = c(4,5,6)
v1 + v2

v3 = c(v2,v1)
v3

## Sintaxe no R
v1 <- trunc(mean(c(4,5,6,7,10))) # sintaxe da direita para a esquerda
v1
trunc(mean(c(4,5,6,7,10))) -> v1 # o mesmo que acima
v1

# usando pipes
install.packages("dplyr")
library(dplyr)

c(4,5,6,7,10) %>% mean() %>% trunc()-> v1
v1


### LISTAS
# Conjunto de numeros ou caracteres armazenadas em um unico elemento
# só podem ser de um tipo

l1 = c(1,2,3,4,5,6,7,8)
l1
l1 = 1:8 # o mesmo que acima
str(l1) # mostra a estrutura do elemento
l1[5] # mostra o 5o elemento 
l1[2:8] # mostra do 2o ao oitavo elemento

l1 = l1 + 1
l2 = c("g","f","e","d","c","b","a"); l2
l2[c(3,5,1)] # mostra o terceiro, quinto e primeiro elementos
l2 = l2 + 1

l3 = c("m","m","c","m","c")

listas = list(l1,l2,l3) # junta as tres listas
listas
listas[2] # mostra a segunda lista de listas
listas[[3]][2] # mostra o segundo elemento da lista 3
listas[[1]][4:7] # mostra do 4o ao 7o elemento da primeira lista
listas[c(1,3)] # mostra a primeira e a terceira lista
listas[[1]][2] = 99 # muda o valor do segundo elemento da primeira lista
listas[1]

listas[[1]] > 5 # testa se cada elemento da lista 1 eh maior que 5

l1 = 1:10
l2 = seq(10,20,by=2)
l3 = trunc(runif(8,min=1,max=20))

listas = list(l1,l2,l3)
listas

lapply(listas,mean) # calcula a média de todas as listas
lapply(listas,sd)

### MATRIZES
# conjunto regular de elementos numéricos ou caracter (ou ou outro)
m = matrix(l1,byrow=T,ncol=2);m
m1 = matrix(l1,ncol=2);m1

m[1,2] # mostra o primeiro elemento da segunda coluna
m[,1]  # mostra todas as linhas da primeira coluna
m[c(1,4,2),] # mosta as linhas 1, 4 e 2 das duas colunas
m1 = m ^2 # eleva os numero da matriz ao quadrado
m1
rowSums(m)
colMeans(m)
colSums(m)

m1 = t(m) # inverte uma matriz
m1
rowSums(m1)
rowMeans(m1)
barplot(m1[2,], horiz=T)
barplot(m1, col=c("orange","yellow"), dens=50, names.arg=1:4, ylim=c(0,20))
abline(h=rowMeans(m1), lty=2, col="red")

### DATA FRAMES

a = c(5,8,3,5,3,6,4,4,2,8,8,8,4,4,6)
b = c(2,1,2,2,2,2,1,1,1,1,1,1,1,1,1)
length(b)
tabela = cbind(a,b);tabela
tabela1 = rbind(a,b);tabela1
tabela[3,2]
tabela[2:8,2]
tabela1[2,2:8]
tabela1[2,c(5,2,7,8)]
tabela[] # eh o mesmo que 
str(tabela)
is.data.frame(tabela)
?data.frame
tabela = data.frame(tabela)
View(tabela) # mostra a tabela como uma planilha
summary(tabela) # sumariza os dados da tabela
names(tabela) = c("tipo","val")
tabela[,1] # mostra os valores da 1a coluna (tipo)
tabela$tipo # mostra os valores da coluna tipo
mean(tabela$tipo)
names(tabela) = c("val", "tipo")
mean(tabela$val[tabela$tipo==2])
mean(tabela$val[tabela$tipo==1])
boxplot(tabela$val,tabela$tipo)
boxplot(tabela$val~tabela$tipo, col='pink') # boxplot dos valores dentro de cada categoria (tipo)
val
tipo
tabela$tipo
with(tabela,mean(val)) # indica onde buscar a variaval val
attach(tabela) # declara as variaveis de tabela como publicas
val
detach(tabela)

### INCLUIR EXEMPLO COM A FUNCAO mutate() - adiciona nova coluna em um data.frame
### funcao eh do pacote dplyr

# Importando uma tabela
tab = "/Volumes/dados/analises/eco_pais/tabelas/"
dir(tab)
getwd()
tabela = read.csv(paste(tab,"riqueza_aves.csv", sep=""),h=T)
class(tabela)
str(tabela)
names(tabela)
head(tabela)
unique(tabela$Pais)
mean(tabela$IDH)
with(tabela,mean(IDH)) # o mesmo que acima


plot(tabela$IDH,tabela$Areas)
plot(tabela$IDH,tabela$Areas, pch=20,col="brown",xlab="IDH",
     ylab="No. de UCs")
text(tabela$IDH,tabela$Areas+600,tabela$Pais,cex=0.7)
abline(h=mean(tabela$Areas))
names(tabela)
hist(log(tabela$Populacao))
mean(log(tabela$Populacao))
pop = ifelse(log(tabela$Populacao)>=mean(log(tabela$Populacao)),1,2)
pop
# copiar a linha 138
plot(tabela$IDH,tabela$Areas, pch=20,col=pop,xlab="IDH",
     ylab="No. de UCs")
legend(0.6,25000,c("Populosos","Não populosos"),fill=pop, cex=0.8)
text(tabela$IDH,tabela$Areas+600,tabela$Pais,cex=0.7)

attach(tabela) # torna as variaveis publicas

# manipulacao de arquivos
getwd()
setwd("/Volumes/dados/analises/eco_pais/pratica_1")
arq = dir(tab, pattern="csv")
arq
arq[3]
arq[7]
tabela = read.csv(paste(tab,arq[7],sep=""),h=T,stringsAsFactors = F)
View(tabela)
names(tabela)
str(tabela) # descreve a estrutura do arquivo

# subset de um data.frame
vu = subset(tabela,IBAMA=="VU")
dim(tabela)
dim(vu)
head(vu)
unique(tabela$FAMILIA)
carnivora=subset(tabela,FAMILIA=="Felidae" | FAMILIA=="Canidae")
unique(carnivora$ORDEM)
aves.cr = subset(tabela,CLASSE=="Aves" & IBAMA=="CR")
unique(aves.cr$CLASSE)

x=which(tabela$UF=="BA");x # mostra os registros da condicao
bahia = tabela[x,]

table(tabela$CLASSE)
table(tabela$TAXON,tabela$IUCN_2006)

# substituir valores
tabela$UF[tabela$UF=="MG"] = "Minas Gerais" 

## juntar dois data.frame
unique(tabela$CLASSE)
aves=subset(tabela,CLASSE=="Aves")
rep =subset(tabela,CLASSE=="Reptilia")

diapsida = rbind(aves,rep)
dim(aves)
dim(rep)
dim(diapsida)

names(aves)
aves=aves[,c(8,5,6,7)]
head(aves)

# gravar em diferentes formatos
getwd()
write.csv(aves,"aves.csv",row.names = F)
write.table(aves,"aves.txt", sep="\t",row.names = T)
saveRDS(aves,"aves.rds")
birds = readRDS('aves.rds')

#### funcao unclass() remove as unidades de um objeto
