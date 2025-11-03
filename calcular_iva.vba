Function CalcularIVA(monto As Double, tasa_iva As Double) As Double
    ' Esta función calcula el IVA basado en un monto y una tasa de IVA
    ' monto: valor sobre el cual se calculará el IVA
    ' tasa_iva: porcentaje de IVA (por ejemplo, 0.19 para 19%)
    
    Dim iva As Double
    iva = monto * tasa_iva
    CalcularIVA = iva
End Function

Function CalcularTotalConIVA(monto As Double, tasa_iva As Double) As Double
    ' Esta función calcula el total incluyendo el IVA
    Dim iva As Double
    iva = CalcularIVA(monto, tasa_iva)
    CalcularTotalConIVA = monto + iva
End Function