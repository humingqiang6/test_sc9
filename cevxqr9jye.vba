' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns.AutoFit
    
    ' Add borders
    With Range("A1:Z100").Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format date columns (if any)
    Dim cell As Range
    For Each cell In Range("A1:Z1")
        If InStr(LCase(cell.Value), "date") > 0 Then
            Columns(cell.Column).NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format currency columns (if any)
    For Each cell In Range("A1:Z1")
        If InStr(LCase(cell.Value), "price") > 0 Or InStr(LCase(cell.Value), "cost") > 0 Or InStr(LCase(cell.Value), "amount") > 0 Then
            Columns(cell.Column).NumberFormat = "$#,##0.00"
        End If
    Next cell
    
    ' Add alternating row colors
    Dim i As Long
    For i = 2 To 100
        If i Mod 2 = 0 Then
            Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
        End If
    Next i
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub