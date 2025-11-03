Function CalcularIVA(importe As Double, Optional porcentaje As Double = 0.19) As Double
    ' Esta función calcula el IVA aplicado a un importe
    ' Parámetros:
    ' - importe: El monto base al que se aplicará el IVA
    ' - porcentaje: El porcentaje de IVA (por defecto 19%)
    ' Retorna: El monto del IVA calculado
    
    CalcularIVA = importe * porcentaje
End Function

Function CalcularTotalConIVA(importe As Double, Optional porcentaje As Double = 0.19) As Double
    ' Esta función calcula el total incluyendo el IVA
    ' Parámetros:
    ' - importe: El monto base al que se aplicará el IVA
    ' - porcentaje: El porcentaje de IVA (por defecto 19%)
    ' Retorna: El monto total incluyendo el IVA
    
    CalcularTotalConIVA = importe + (importe * porcentaje)
End Function