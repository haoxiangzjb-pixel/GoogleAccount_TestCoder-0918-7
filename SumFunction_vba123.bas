' Функция VBA для вычисления суммы ячеек
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Перебираем все ячейки в заданном диапазоне
    For Each cell In rng
        ' Проверяем, является ли значение числовым
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    ' Возвращаем сумму
    SumCells = total
End Function

' Альтернативная функция для суммирования с проверкой на ошибки
Function SafeSumCells(rng As Range) As Variant
    On Error GoTo ErrorHandler
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) And Not IsError(cell.Value) Then
            total = total + CDbl(cell.Value)
        End If
    Next cell
    
    SafeSumCells = total
    Exit Function
    
ErrorHandler:
    SafeSumCells = CVErr(xlErrValue)
End Function