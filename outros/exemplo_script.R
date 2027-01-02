################################################
###         Curso de Introdução ao R         ###
###  Uso de scripts para execução de rotinas ###
###   Ricardo B. Machado - rbmac@unb.br      ### 
################################################

setwd("C:/teste") # define o diretório de trabalho

# Ativação das bibliotecas
library(dplyr)
library(datasets)
library(ggplot2)

data(iris)
summary(iris)

# Seleção de dados para espécie setosa
setosa = iris %>% filter(Species == "setosa")

summary(setosa)

# Gráfico 1
plot(iris$Petal.Width, iris$Petal.Length, pch = 20,
col = as.numeric(iris$Species), # define a cor de acordo com a espécie
xlab = "Largura da pétala (mm)", 
ylab = "Comprimento da pétala (mm)")

# Adicionar uma legenda para identificar as espécies
legend("topleft", legend = levels(iris$Species),
       col = 1:3, pch = 19, cex = 0.8)

# Adicionar um texto no gráfico
text(2.4, 2, "(a)", font = 2, cex = 2, col = "grey70")