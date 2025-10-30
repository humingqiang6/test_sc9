% Definição recursiva do fatorial em Prolog

% Caso base: fatorial de 0 é 1
fatorial(0, 1).

% Caso recursivo: fatorial(N, F) é verdade quando N > 0 e
% F é N vezes o fatorial de (N-1)
fatorial(N, F) :-
    N > 0,
    N1 is N - 1,
    fatorial(N1, F1),
    F is N * F1.

% Exemplo de uso:
% ?- fatorial(5, Resultado).
% Resultado = 120.