' VBA Function to calculate the sum of cells in a range
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative simpler version using Excel's built-in SUM function
Function SimpleSum(rng As Range) As Double
    SimpleSum = Application.WorksheetFunction.Sum(rng)
End Function