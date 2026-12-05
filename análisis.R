# 1. IMPORTACIÓN Y LIMPIEZA ----------------------------------------------------

datos <- read.csv("datos/s14_glucosa_circun.csv", stringsAsFactors = TRUE)

# Conversión de la variable objetivo a factor
datos$sindrom_metabolico <- as.factor(datos$sindrom_metabolico)

# Eliminación de filas con valores faltantes
datos_limpios <- na.omit(datos)

# Reporte
cat("Registros originales:", nrow(datos), "\n")
cat("Registros analizados tras limpieza:", nrow(datos_limpios), "\n")


# 2. AJUSTE DEL MODELO FINAL ---------------------------------------------------

# Ajuste de una Regresión Logística (GLM binomial)
modelo_final <- glm(sindrom_metabolico ~ edad + circun_cintura + imc + glucosa + trigliceridos, 
                    data = datos_limpios, 
                    family = binomial(link = "logit"))

# Resumen del modelo
resumen_modelo <- summary(modelo_final)
print(resumen_modelo)

# 3. GENERACIÓN DE ARCHIVOS DE SALIDA ------------------------------------------

if (!dir.exists("resultados")) {
  dir.create("resultados")
}

sink("resultados/resumen_modelo.txt")
print(resumen_modelo)
cat("\n--- Odds Ratios (OR) e Intervalos de Confianza ---\n")
# Calcular Odds Ratios (exponencial de los coeficientes)
exp(cbind(OR = coef(modelo_final), confint(modelo_final)))
sink()

write.csv(datos_limpios, "resultados/datos_limpios.csv", row.names = FALSE)

png("resultados/grafico_glucosa.png", width = 800, height = 600)
boxplot(glucosa ~ sindrom_metabolico, data = datos_limpios,
        main = "Niveles de Glucosa según Síndrome Metabólico",
        xlab = "Síndrome Metabólico", ylab = "Glucosa (mg/dL)",
        col = c("lightblue", "salmon"))
dev.off()

capture.output(sessionInfo(), file = "resultados/sesion.txt")

cat("\n¡Análisis completado! Revisa la carpeta 'resultados'.\n")