Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1).Font
        .Bold = True
        .Color = RGB(255, 255, 255)
    End With
    
    With Rows(1).Interior
        .Color = RGB(0, 100, 150)
    End With
    
    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit
    
    ' Format column A if it exists
    If Columns.Count >= 1 Then
        Columns("A:A").ColumnWidth = 20
    End If
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format any dates in the sheet
    Dim cell As Range
    For Each cell In ActiveSheet.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Apply alternating row colors for better readability
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = ActiveSheet.UsedRange.Rows.Count + ActiveSheet.UsedRange.Row - 1
    lastCol = ActiveSheet.UsedRange.Columns.Count + ActiveSheet.UsedRange.Column - 1
    
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub