' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in columns with currency or number formatting
    Dim rng As Range
    Dim cell As Range
    
    For Each rng In ws.UsedRange.Areas
        For Each cell In rng.Cells
            If IsNumeric(cell.Value) And cell.Value <> "" Then
                If cell.Value > 1000 Then
                    cell.NumberFormat = "$#,##0.00"
                Else
                    cell.NumberFormat = "#,##0.00"
                End If
            End If
        Next cell
    Next rng
    
    ' Add alternating row colors
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub