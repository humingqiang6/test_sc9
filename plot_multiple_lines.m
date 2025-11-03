% Script MATLAB para plotar múltiplas linhas e salvar em arquivo com nome aleatório

% Gerar dados de exemplo para múltiplas linhas
x = 0:0.1:10;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x) .* cos(x);
y4 = sin(x).^2;

% Plotar múltiplas linhas
figure;
plot(x, y1, 'r-', 'LineWidth', 2); % linha vermelha
hold on;
plot(x, y2, 'b--', 'LineWidth', 2); % linha azul tracejada
plot(x, y3, 'g:', 'LineWidth', 2); % linha verde pontilhada
plot(x, y4, 'm-', 'LineWidth', 2); % linha magenta
hold off;

% Adicionar legendas, títulos e rótulos
title('Gráfico com Múltiplas Linhas');
xlabel('Eixo X');
ylabel('Eixo Y');
legend('sin(x)', 'cos(x)', 'sin(x)cos(x)', 'sin^2(x)', 'Location', 'best');
grid on;

% Gerar nome aleatório para o arquivo
random_num = randi(1000000); % número aleatório entre 1 e 1.000.000
filename = sprintf('grafico_aleatorio_%d.png', random_num);

% Salvar o gráfico em arquivo PNG
saveas(gcf, filename);

fprintf('Gráfico salvo como %s\n', filename);