# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Verificar que la entrada no esté vacía
  if (length(datos) == 0) {
    stop("El vector de datos está vacío")
  }
  
  # Calcular la desviación estándar
  desviacion_estandar <- sqrt(var(datos))
  
  return(desviacion_estandar)
}

# Alternativamente, usando la fórmula directa
calcular_desviacion_estandar_manual <- function(datos) {
  # Verificar que la entrada no esté vacía
  if (length(datos) == 0) {
    stop("El vector de datos está vacío")
  }
  
  # Calcular la media
  media <- mean(datos)
  
  # Calcular la varianza
  varianza <- sum((datos - media)^2) / (length(datos) - 1)
  
  # Calcular la desviación estándar
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Función principal que puede usar cualquiera de las dos implementaciones
std_dev <- function(datos, metodo = "var") {
  if (metodo == "var") {
    return(calcular_desviacion_estandar(datos))
  } else if (metodo == "manual") {
    return(calcular_desviacion_estandar_manual(datos))
  } else {
    stop("Método no reconocido. Use 'var' o 'manual'.")
  }
}

# Ejemplo de uso:
# datos_ejemplo <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
# resultado <- std_dev(datos_ejemplo)
# print(resultado)