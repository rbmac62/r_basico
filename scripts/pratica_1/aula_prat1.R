#########################################
##  Programa de PG em Ecologia - UnB   ##
##  Disciplina: Ecologia de Paisagens  ##
##  Prof. Ricardo B. Machado           ##
##  www.conservacao.bio.br             ##
##  PRATICAS COM O USO DO R            ##
#########################################

# Pratica 1 - Sintaxe basica no R
# Primeira parte
# organizar diretorios e arquivos das praticas

ls()
dir()
setwd("C:/eco_pais/pratica_1")
setwd("~/Documents/analises/eco_pais/pratica_1")
? setwd()
area1 = "cerrado"
area2 = "mata"
area1 == area2
area2 != "cerrado"
y = 1:500
x = 2:10000
y
x
v1 = c(1,2,3)
v2 = c(4,5,6)
v1
v2
v1 + v2
sum(v1)
v2 = mean(c(4,5,6,7,8,9,10))
mean(v2)
v2
mean(c(4,5,6,7,8,9,10)) -> v2

library(dplyr)
c(4:10) %>% mean() -> v3
v3

### Listas no R
l1 = c(1:8) ; l1
l1 = c(1,2,3,4,5,6,7,8)
l1 = seq(1,8)
l1
str(l1)
l1[5]
l1[c(2,6)]
l1[c(6,2)]
class(l1)

l2 = c("g","f","e", "d", "c","b","a")
l2 
l3 = c("m","m","c","m","c")
listas = list(l1,l2,l3) # cria uma lista de objetos/lista
listas
class(listas)
listas[2]
listas[3]
listas[c(3,1)]
listas[[3]][3]
listas[[1]] > 5

l1 = seq(10,30, by = 2)
l1
l3 = trunc(runif(8,min=1,max=20))
l3
mean(l1)
listas
lapply(listas,mean) # aplica uma funcao para um conjunto de listas

### Matrizes no R
m = matrix(l1, byrow = T, ncol = 2)
m
m[3,2]
m[c(3,1),1]
m[3,c(2,1)]
sum(m)
mean(m[,1])
rowSums(m)
colSums(m)
m1 = t(m)
l1
l1 = c(l1,33)
m2 = matrix(l1, byrow = F, ncol = 2)
m2
?matrix
barplot(m)
barplot(m1, xlab="Classes",ylab="Frequencia")
m1

### Data.frames no R
?paste
paste("Ecologia","de","Paisagens")
paste("Ecologia","de","Paisagens", sep="")
tab = "~/Documents/analises/eco_pais/tabelas/"
img =   "~/Documents/analises/eco_pais/img/"
shp =   "~/Documents/analises/eco_pais/shp/"
tab
dir(img)
dir(img,pattern="asc")     

# leitura local
tabela = read.csv(paste(tab,"protecao_paises.csv",sep=""),h=T, stringsAsFactors = F)

# leitura no servidor do Laboratorio
local = "http://conservacao.bio.br/download/"
arquivo = "protecao_paises.csv"
tabela <- read.csv(paste(local,arquivo,sep=""), h=T)


View(tabela)


### Data.frame no R
tabela = read.csv(paste(tab,"protecao_paises.csv", sep=""), h=T)
names(tabela)
summary(tabela)
tabela
head(tabela)
tail(tabela, 4)
tabela[]
tabela[8:13,]
tabela[,1]
tabela$Country
tabela[,c(1,2,12)] 
tabela$Population / tabela$Area
options(scipen = 9999) # elimina a notacao cientifica
options(scipen = -1)   # volta ao padrao do R

plot(tabela$HDI,tabela$Protected_areas, pch = 20)
HDI
attach(tabela)
HDI

# Consultas
names(tabela)
x = which(Protected_areas == max(Protected_areas))
tabela[x,c(1,5)]

x = which(Terrestrial_porc == max(Terrestrial_porc))
tabela[x,c(1,6)]

x = which(Terrestrial_porc == min(Terrestrial_porc))
tabela[x,c(1,6)]

x = which(Marine_porc == max(Marine_porc))
tabela[x,c(1,7)]

x = which(All_protection == max(All_protection))
tabela[x,c(1,10)]

x = which(Area_prot == max(Area_prot))
tabela[x,]

range(Population)
log.pop = log(Population)
pop = ifelse(log.pop >= mean(log.pop),"darkred","darksalmon")
pop

plot(HDI,Protected_areas,pch=20,xlab="IDH",
     ylab="No. areas protegidas", col=pop, cex=1.1, cex.axis=0.7)
text(HDI,Protected_areas,Country,cex=0.65, pos = 3, offset = 0.45) 
abline(v=mean(HDI), lty=2, col="gray70")
abline(h=mean(Protected_areas),lty=2,col="gray70")
legend("topleft",c("populosos","não-populosos"), pch=20,col=c("darkred","darksalmon"), cex=0.8, bty="n")

library(mgcv)
mod = gam(Protected_areas~s(HDI), method = "REML", family="gaussian")
summary(mod)
plot(mod, se=T)

x_new <- seq(min(HDI), max(HDI), length.out = 100)
y_pred <- predict(mod, data.frame(HDI = x_new))
# voltar para o plot do grafico dos paises
lines(x_new,y_pred, col="red", lwd=1.5)
text(0.45,32000,"F=9.469, p<0.001", cex=0.7, font=3, pos=4)

# Comparacao pelo percentual de area protegida em cada pais
pib = ifelse(GDP >= median(GDP),1,2)
shapiro.test(GDP)
boxplot(Terrestrial_porc ~ pib, col = c("darkseagreen4", "darkseagreen2"), outline=F,
        xlab="PIB paises", ylab="% proteção do território", 
        names = c("alto", "baixo"), cex.axis=0.8, main="Proporção da proteção terrestre")

kruskal.test(Terrestrial_porc ~ pib)
text(1.5, 55, "KW chi-squared = 1.7016, p = 0.1921", cex=0.7)

boxplot(Marine_porc ~ pib, col = c("cadetblue4", "cadetblue1"), outline=F,
        xlab="PIB paises", ylab="% proteção marinha", 
        names = c("alto", "baixo"), cex.axis=0.8, main="Proporção da proteção marinha")

kruskal.test(Marine_porc ~ pib)
text(1.5, 48, "KW chi-squared = 7.8797, p = 0.0049", cex=0.7)

boxplot(Protection_total ~ pib, col = c("antiquewhite4", "antiquewhite2"), outline=F,
        xlab="PIB paises", ylab="% proteção total", 
        names = c("alto", "baixo"), cex.axis=0.8, main="Proporção da proteção total")

kruskal.test(Protection_total ~ pib)
text(1.5, 81, "KW chi-squared = 4.225, p = 0.0398", cex=0.7)

## mostrar a exportacao da figura
## formatos EPS, PNG, JPG
detach(tabela)


### Gravacao de arquivos
# Diferentes tipos de tabela
write.csv(tabela,"tabela1.csv", row.names = F)
write.csv(tabela,paste(tab,"tabela1.csv",sep=""), row.names = F)
dir(tab,pattern="tab")
dir()
write.table(tabela,"tabela1.txt", sep="\t", row.names = F)
file.show("tabela1.txt")
saveRDS(tabela,"tabela.rds")
saveRDS(tabela,"tabela.tab")
t = readRDS("tabela.rds")
View(t)
