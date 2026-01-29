# Función para calcular la desviación estándar de un vector
calcular_desviacion_estandar <- function(x) {
  if (length(x) < 2) {
    stop("Se requieren al menos dos valores para calcular la desviación estándar")
  }
  return(sd(x))
}

# Generar un nombre aleatorio para el archivo
nombre_archivo <- paste0("resultado_", sample(1:10000, 1), ".txt")

# Ejemplo de uso
datos <- c(12, 25, 30, 45, 50, 60)
desviacion <- calcular_desviacion_estandar(datos)

# Guardar el resultado en el archivo con nombre aleatorio
writeLines(paste0("Desviación estándar: ", desviacion), 
           con = file.path(getwd(), nombre_archivo))

cat("La desviación estándar es:", desviacion, "\n")
cat("Resultado guardado en:", nombre_archivo, "\n")
