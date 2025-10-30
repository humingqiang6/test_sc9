from openpyxl import Workbook
import random

# Criar um novo workbook
wb = Workbook()
ws = wb.active

# Adicionar cabeçalhos
headers = ['ID', 'Nome', 'Idade', 'Departamento', 'Salário']
for col, header in enumerate(headers, 1):
    ws.cell(row=1, column=col, value=header)

# Adicionar dados de exemplo
nomes = ['Ana Silva', 'Pedro Costa', 'Maria Oliveira', 'João Santos', 'Carla Souza', 'Ricardo Almeida', 'Fernanda Lima']
departamentos = ['RH', 'Financeiro', 'TI', 'Marketing', 'Vendas']

for row in range(2, 11):  # Adicionando 9 linhas de dados
    ws.cell(row=row, column=1, value=row-1)  # ID
    ws.cell(row=row, column=2, value=random.choice(nomes))  # Nome
    ws.cell(row=row, column=3, value=random.randint(22, 65))  # Idade
    ws.cell(row=row, column=4, value=random.choice(departamentos))  # Departamento
    ws.cell(row=row, column=5, value=random.randint(3000, 12000))  # Salário

# Salvar o arquivo
wb.save('/workspace/planilha_teste.xlsx')
print("Planilha de teste criada com sucesso!")