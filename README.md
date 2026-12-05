# Reporte-Modelo-Glucosa
Análisis estadístico y modelado predictivo de datos clínicos

# Informe de Ajuste de Modelo

## Objetivo
Ajustar un modelo de regresión para predecir la probabilidad de presentar síndrome metabólico a partir de variables clínicas.

## Base de datos
Los datos utilizados corresponden a una muestra clínica simulada de 200 pacientes. La variable objetivo es `sindrom_metabolico` (si/no).

## Estructura del proyecto
- `datos/`: Contiene el archivo CSV original.
- `analisis.R`: Script principal que limpia los datos, ajusta el modelo y genera las salidas.
- `resultados/`: Carpeta generada automáticamente por el script.
- `README.md`: Este informe.

## Manejo de faltantes
Se aplicó una eliminación por lista mediante `na.omit()`, excluyendo registros con valores faltantes en las variables de interés. El análisis final se realizó con 157 pacientes.

## Resultados del Modelo
- Variables significativas: Las variables edad (p = 0.012), glucosa (p = 0.001) y triglicéridos (p < 0.001) resultaron ser estadísticamente significativas (p-valor < 0.05) para predecir la probabilidad de síndrome metabólico. Por otro lado, la circunferencia de cintura (p = 0.115) y el IMC (p = 0.417) no mostraron significancia estadística.
- Ajuste: El modelo obtuvo un AIC de 121.63. La desviación es de 109.63 en 151 grados de libertad.