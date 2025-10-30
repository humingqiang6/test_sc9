Sub ArmazenarDadosEmArray()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Encontrar a última linha e coluna com dados na planilha ativa
    ultimaLinha = Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Redimensionar o array para conter os dados
    ReDim dados(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dados(i, j) = Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar os dados do array em um arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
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
    Close #fileNum
    
    ' Mostrar mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub

Sub ExemploPreenchimentoPlanilha()
    ' Esta sub é apenas para demonstração - preenche a planilha com dados de exemplo
    Dim i As Long, j As Long
    
    ' Limpar dados antigos
    Cells.Clear
    
    ' Preencher cabeçalhos
    Cells(1, 1) = "Nome"
    Cells(1, 2) = "Idade"
    Cells(1, 3) = "Cidade"
    
    ' Preencher dados de exemplo
    For i = 2 To 6
        Cells(i, 1) = "Pessoa" & (i - 1)
        Cells(i, 2) = 20 + (i * 3)
        Cells(i, 3) = "Cidade" & (i - 1)
    Next i
    
    MsgBox "Dados de exemplo preenchidos na planilha"
End Sub