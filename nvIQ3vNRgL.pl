% Prolog predicate to check if a number is even
is_even(X) :- 
    integer(X),           % Ensure X is an integer
    X mod 2 =:= 0.        % Check if X modulo 2 equals 0