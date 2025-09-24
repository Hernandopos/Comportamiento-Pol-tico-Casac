#--------------------
# Chi2 
# Comportamiento electoral Casacuaran 2024 
# Base de datos "“Encuesta sobre comportamiento electoral en la comunidad de Casacuarán,  en las elecciones municipales de Yuriria, Guanajuato 2024” (Respuestas)"
#--------------------

library(tidyverse)
library(readxl)
library(ggcorrplot)

datos <- read_excel("Enc_comp_elec_Casac.xlsx")

glimpse(datos)

head(datos)

# (2) Tabla de frecuencias absolutas
tab <- table(datos$Sexo, datos$confianza_candidato)
tab

chisq.test(tab)

#Porcentajes por FILA ()
# 

prop_fila <- prop.table(tab, 1) * 100
prop_fila_df <- as.data.frame.matrix(round(prop_fila, 1))
prop_fila_df

#  Porcentajes por COLUMNA ()
# 
prop_col <- prop.table(tab, 2) * 100
prop_col_df <- as.data.frame.matrix(round(prop_col, 1))
prop_col_df
