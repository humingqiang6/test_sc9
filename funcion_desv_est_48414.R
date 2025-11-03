# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Verificar que la entrada no esté vacía
  if (length(datos) == 0) {
    stop("El vector de datos está vacío")
  }
  
  # Calcular la desviación estándar
  desviacion <- sd(datos, na.rm = TRUE)
  
  return(desviacion)
}