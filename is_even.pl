% Prolog predicate to check if a number is even
is_even(Number) :-
    integer(Number),           % Ensure the input is an integer
    Number mod 2 =:= 0.        % Check if the number is divisible by 2

% Alternative implementation using recursion for educational purposes
is_even_recursive(0).
is_even_recursive(N) :-
    N > 0,
    N1 is N - 2,
    is_even_recursive(N1).
is_even_recursive(N) :-
    N < 0,
    N1 is N + 2,
    is_even_recursive(N1).

% Test cases
% ?- is_even(4).    % true
% ?- is_even(5).    % false
% ?- is_even(-2).   % true
% ?- is_even(0).    % true