# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  # Verificar que la entrada no esté vacía
  if (length(datos) == 0) {
    stop("El vector de datos está vacío")
  }
  
  # Calcular la media
  media <- mean(datos)
  
  # Calcular las diferencias al cuadrado
  diferencias_cuadrado <- (datos - media)^2
  
  # Calcular la varianza (promedio de diferencias al cuadrado)
  varianza <- sum(diferencias_cuadrado) / (length(datos) - 1)  # Usando n-1 para muestra
  
  # Calcular la desviación estándar (raíz cuadrada de la varianza)
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Ejemplo de uso
datos_ejemplo <- c(2, 4, 4, 4, 5, 5, 7, 9)
resultado <- calcular_desviacion_estandar(datos_ejemplo)
print(paste("La desviación estándar es:", resultado))

# También se puede usar la función integrada de R para verificar
print(paste("La desviación estándar con sd() es:", sd(datos_ejemplo)))