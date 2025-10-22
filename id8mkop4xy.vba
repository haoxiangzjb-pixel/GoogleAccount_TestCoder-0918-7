' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set the worksheet to work with (using ActiveSheet, but could specify by name)
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming row 1 contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)  ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the entire table with borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1  ' Black
    End With
    
    ' Format numbers in the sheet (if any)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            ' Format numbers with 2 decimal places if they are not dates
            If Not IsDate(cell.Value) Then
                cell.NumberFormat = "#,##0.00"
            End If
        End If
    Next cell
    
    ' Add alternating row colors for better readability
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242)  ' Light gray
    Next i
    
    ' Set the width of the first column if it seems to be a name/description column
    ws.Columns(1).ColumnWidth = 25
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub