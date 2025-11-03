Sub SaveArrayToFile()
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim arquivoNome As String
    Dim caminhoArquivo As String
    Dim i As Long, j As Long
    Dim fileNum As Integer
    
    ' Lê os dados da planilha ativa (supondo que os dados estejam na Plan1)
    With ActiveSheet
        ultimaLinha = .Cells(.Rows.Count, 1).End(xlUp).Row
        ultimaColuna = .Cells(1, .Columns.Count).End(xlToLeft).Column
        
        ' Carrega os dados em um array
        dados = .Range(.Cells(1, 1), .Cells(ultimaLinha, ultimaColuna)).Value
    End With
    
    ' Gera um nome de arquivo aleatório
    arquivoNome = "dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & arquivoNome
    
    ' Abre o arquivo para escrita
    fileNum = FreeFile
    Open caminhoArquivo For Output As #fileNum
    
    ' Escreve os dados do array no arquivo
    For i = 1 To UBound(dados, 1)
        Dim linha As String
        linha = ""
        For j = 1 To UBound(dados, 2)
            If j = 1 Then
                linha = dados(i, j)
            Else
                linha = linha & vbTab & dados(i, j)
            End If
        Next j
        Print #fileNum, linha
    Next i
    
    ' Fecha o arquivo
    Close #fileNum
    
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub