# Script MATLAB para Gráfico com Múltiplas Linhas

Este repositório contém um script MATLAB que plota um gráfico com múltiplas linhas e o salva em um arquivo com nome aleatório.

## Arquivos

- `plot_multiple_lines.m`: Script MATLAB que gera o gráfico com múltiplas linhas e o salva em arquivo PNG com nome aleatório.

## Como executar

Para executar este script, você precisa ter o MATLAB instalado em seu sistema:

1. Abra o MATLAB
2. Navegue até o diretório `/workspace`
3. Execute o comando:
   ```matlab
   plot_multiple_lines
   ```

Ou execute diretamente no MATLAB:
```matlab
run('plot_multiple_lines.m')
```

## Funcionalidades do script

- Gera dados de exemplo para 4 diferentes funções matemáticas
- Plota múltiplas linhas com diferentes estilos:
  - Linha vermelha contínua: sin(x)
  - Linha azul tracejada: cos(x)
  - Linha verde pontilhada: sin(x)cos(x)
  - Linha magenta contínua: sin²(x)
- Adiciona legendas, títulos e rótulos
- Gera um nome aleatório para o arquivo de saída
- Salva o gráfico como arquivo PNG