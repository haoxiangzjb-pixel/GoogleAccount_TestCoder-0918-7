-module(power).
-export([power/2]).

% Base case: any number to the power of 0 is 1
power(_, 0) ->
    1;
% Base case: any number to the power of 1 is itself
power(Base, 1) ->
    Base;
% Recursive case: Base^Exp = Base * Base^(Exp-1)
power(Base, Exp) when Exp > 1 ->
    Base * power(Base, Exp - 1);
% Handle negative exponents: Base^(-Exp) = 1 / Base^Exp
power(Base, Exp) when Exp < 0 ->
    1 / power(Base, -Exp).