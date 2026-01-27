Option Explicit

' Main subroutine to format Excel sheet and save as .vba file
Sub FormatAndSaveExcel()
    Dim ws As Worksheet
    Dim fileName As String
    Dim filePath As String
    Dim randomName As String
    
    ' Create a new worksheet or use the active one
    Set ws = ThisWorkbook.ActiveSheet
    
    ' Apply formatting to the worksheet
    Call FormatWorksheet(ws)
    
    ' Generate a random file name
    randomName = "formatted_sheet_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd * 10000)
    
    ' Set the file path (same directory as this workbook)
    filePath = ThisWorkbook.Path & "\"
    
    ' Check if path is empty (workbook not saved yet)
    If filePath = "\" Then
        filePath = Environ("TEMP") & "\"
    End If
    
    ' Create the full file path with .vba extension
    fileName = filePath & randomName & ".vba"
    
    ' Save the workbook as text file with .vba extension
    Call SaveAsVBAFile(ws, fileName)
    
    MsgBox "Sheet formatted and saved successfully!" & vbCrLf & _
           "File location: " & fileName, vbInformation
End Sub

' Function to format the worksheet
Sub FormatWorksheet(ws As Worksheet)
    With ws
        ' Set column widths
        .Columns("A:Z").ColumnWidth = 15
        
        ' Format header row (assuming row 1 is header)
        With .Range("A1:Z1")
            .Font.Bold = True
            .Font.Size = 12
            .Interior.Color = RGB(68, 114, 196) ' Excel blue
            .Font.Color = RGB(255, 255, 255) ' White text
            .HorizontalAlignment = xlCenter
            .VerticalAlignment = xlCenter
        End With
        
        ' Add borders to used range
        With .UsedRange.Borders
            .LineStyle = xlContinuous
            .Weight = xlThin
            .ColorIndex = 0
        End With
        
        ' Auto-fit columns
        .Columns.AutoFit
        
        ' Freeze panes at row 2 (below header)
        .Rows("2:2").Select
        ActiveWindow.FreezePanes = True
        
        ' Add conditional formatting for alternating rows
        With .UsedRange
            .FormatConditions.Add Type:=xlExpression, Formula1:="=MOD(ROW(),2)=0"
            .FormatConditions(.FormatConditions.Count).Interior.Color = RGB(242, 242, 242)
        End With
        
        ' Set number format for numeric columns
        On Error Resume Next
        .Cells.NumberFormat = "General"
        On Error GoTo 0
    End With
End Sub

' Function to save the workbook as a .vba file
Sub SaveAsVBAFile(ws As Worksheet, fileName As String)
    Dim fileNum As Integer
    Dim codeString As String
    Dim cellValue As String
    Dim i As Long, j As Long
    
    ' Get available file number
    fileNum = FreeFile
    
    ' Open file for output
    Open fileName For Output As #fileNum
    
    ' Write header information
    Print #fileNum, "' Generated VBA Formatting Script"
    Print #fileNum, "' Created: " & Now
    Print #fileNum, ""
    
    ' Write code to recreate formatting
    Print #fileNum, "Sub ApplyFormatting()"
    Print #fileNum, "    Dim ws As Worksheet"
    Print #fileNum, "    Set ws = ActiveSheet"
    Print #fileNum, ""
    Print #fileNum, "    ' Format header row"
    Print #fileNum, "    With ws.Range(""A1:Z1"")"
    Print #fileNum, "        .Font.Bold = True"
    Print #fileNum, "        .Font.Size = 12"
    Print #fileNum, "        .Interior.Color = RGB(68, 114, 196)"
    Print #fileNum, "        .Font.Color = RGB(255, 255, 255)"
    Print #fileNum, "        .HorizontalAlignment = xlCenter"
    Print #fileNum, "        .VerticalAlignment = xlCenter"
    Print #fileNum, "    End With"
    Print #fileNum, ""
    Print #fileNum, "    ' Add borders"
    Print #fileNum, "    With ws.UsedRange.Borders"
    Print #fileNum, "        .LineStyle = xlContinuous"
    Print #fileNum, "        .Weight = xlThin"
    Print #fileNum, "    End With"
    Print #fileNum, ""
    Print #fileNum, "    ' Auto-fit columns"
    Print #fileNum, "    ws.Columns.AutoFit"
    Print #fileNum, "End Sub"
    Print #fileNum, ""
    
    ' Write data from the worksheet
    Print #fileNum, "' Worksheet Data:"
    Print #fileNum, "Sub WriteData()"
    Print #fileNum, "    Dim ws As Worksheet"
    Print #fileNum, "    Set ws = ActiveSheet"
    Print #fileNum, ""
    
    ' Write cell values
    For i = 1 To ws.UsedRange.Rows.Count
        For j = 1 To ws.UsedRange.Columns.Count
            cellValue = ws.Cells(i, j).Value
            If cellValue <> "" Then
                Print #fileNum, "    ws.Cells(" & i & ", " & j & ").Value = """ & Replace(cellValue, """", """""") & """"
            End If
        Next j
    Next i
    
    Print #fileNum, "End Sub"
    Print #fileNum, ""
    
    ' Close the file
    Close #fileNum
End Sub