% Prolog predicate to check if a number is even
% Usage: is_even(Number) succeeds if Number is even, fails otherwise

is_even(Number) :-
    integer(Number),           % Ensure the input is an integer
    0 is Number mod 2.         % Check if the number is divisible by 2

% Alternative implementation using modulo operator
% is_even(Number) :-
%     integer(Number),
%     Number mod 2 =:= 0.