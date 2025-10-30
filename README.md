# Armazenar Dados de Planilha em Array VBA

Este projeto contém um exemplo de código VBA que demonstra como:

1. Ler dados de uma planilha Excel
2. Armazenar esses dados em um array
3. Salvar os dados em um arquivo com nome aleatório

## Arquivos

- `ArmazenarDadosEmArray.bas`: Código VBA com as macros
- `ExemploVBA.xlsm`: Arquivo Excel com macro ativada (modelo)

## Como usar

1. Abra o Excel e pressione `ALT + F11` para abrir o editor VBA
2. Crie um novo módulo (`Inserir > Módulo`)
3. Cole o código da função `ArmazenarDadosEmArray()` no módulo
4. Execute a macro `ExemploPreenchimentoPlanilha()` para preencher dados de exemplo
5. Execute a macro `ArmazenarDadosEmArray()` para salvar os dados em um arquivo com nome aleatório

## Funcionalidades

- A macro detecta automaticamente o intervalo de dados na planilha ativa
- Armazena todos os dados em um array bidimensional
- Gera um nome de arquivo aleatório no formato: `Dados_ddmmyyyy_hhmmss_numeroaleatorio.txt`
- Salva os dados em formato de texto separado por tabulações

O arquivo será salvo na mesma pasta do arquivo Excel ativo.