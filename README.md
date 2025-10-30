# Macro VBA para Armazenar Dados em Array e Salvar com Nome Aleatório

Este projeto contém uma macro VBA que demonstra como:

1. Armazenar dados de uma planilha Excel em um array
2. Salvar esses dados em um novo arquivo com nome aleatório

## Arquivos

- `SaveSheetDataToArray.bas`: Contém a macro VBA principal
- `planilha_teste.xlsx`: Arquivo de exemplo para testar a macro
- `README.md`: Este arquivo

## Como usar a macro

1. Abra o Excel e pressione `ALT + F11` para abrir o editor VBA
2. No editor VBA, vá em `Inserir > Módulo`
3. Cole o conteúdo do arquivo `SaveSheetDataToArray.bas` no módulo
4. Execute a macro `SaveSheetDataToArray()` pressionando `F5` ou através do menu de execução

## Funcionamento da macro

A macro faz o seguinte:

1. Lê todos os dados da planilha ativa
2. Armazena esses dados em um array bidimensional
3. Gera um nome de arquivo aleatório baseado na data/hora atual e um número aleatório
4. Cria um novo workbook e cola os dados do array
5. Salva o novo workbook com o nome gerado aleatoriamente
6. Exibe uma mensagem confirmando o nome do arquivo salvo

## Observações

- A macro salva o novo arquivo no mesmo diretório do workbook atual
- O nome do arquivo gerado inclui data, hora e um número aleatório para evitar conflitos
- A macro processa todas as células com dados na planilha ativa