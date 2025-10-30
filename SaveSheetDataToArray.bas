Sub SaveSheetDataToArray()
    Dim ws As Worksheet
    Dim dataArray() As Variant
    Dim lastRow As Long, lastCol As Long
    Dim i As Long, j As Long
    Dim fileName As String
    Dim filePath As String
    
    ' Define a planilha ativa (pode ser alterada conforme necessidade)
    Set ws = ActiveSheet
    
    ' Encontra a última linha e coluna com dados
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensiona o array para armazenar os dados
    ReDim dataArray(1 To lastRow, 1 To lastCol)
    
    ' Preenche o array com os dados da planilha
    For i = 1 To lastRow
        For j = 1 To lastCol
            dataArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gera um nome de arquivo aleatório
    fileName = "DadosPlanilha_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".xlsx"
    filePath = ThisWorkbook.Path & "\" & fileName
    
    ' Cria um novo workbook e cola os dados do array
    Dim newWb As Workbook
    Set newWb = Workbooks.Add
    Dim newWs As Worksheet
    Set newWs = newWb.Sheets(1)
    
    ' Cola os dados do array na nova planilha
    For i = 1 To lastRow
        For j = 1 To lastCol
            newWs.Cells(i, j).Value = dataArray(i, j)
        Next j
    Next i
    
    ' Salva o novo workbook com o nome aleatório
    newWb.SaveAs Filename:=filePath
    newWb.Close SaveChanges:=False
    
    MsgBox "Dados salvos com sucesso no arquivo: " & fileName
End Sub