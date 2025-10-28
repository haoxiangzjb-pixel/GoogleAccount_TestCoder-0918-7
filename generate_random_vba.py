import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .vba extension"""
    # Generate a random string of 10 characters
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.vba"

def create_vba_macro_content():
    """Return the VBA macro content for formatting Excel sheet"""
    vba_content = '''Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim lastRow As Long
    Dim i As Long
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    ' Add borders to the used range
    ws.UsedRange.Borders.LineStyle = xlContinuous
    ws.UsedRange.Borders.Weight = xlThin
    
    ' Format date columns (assuming column with dates is D)
    On Error Resume Next
    ws.Columns("D:D").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub'''
    return vba_content

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the VBA content
    vba_content = create_vba_macro_content()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")

if __name__ == "__main__":
    main()