Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (A) as an example
    With ws.Columns(1)
        .ColumnWidth = 20
    End With
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any numeric cells in the range
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Format numbers with 2 decimal places
            cell.NumberFormat = "#,##0.00"
        End If
    Next cell
    
    ' Add a title to the sheet if cell A1 is empty
    If ws.Range("A1").Value = "" Then
        ws.Range("A1").Value = "Formatted Data"
        ws.Range("A1").Font.Size = 14
        ws.Range("A1").Font.Bold = True
    End If
    
    MsgBox "Sheet formatting completed successfully!", vbInformation
End Sub