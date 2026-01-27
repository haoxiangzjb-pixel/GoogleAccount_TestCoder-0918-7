-module(power).
-export([power/2]).

% Función recursiva para calcular base^exponent
power(Base, Exponent) when Exponent >= 0 ->
    power_helper(Base, Exponent, 1).

% Caso base: cualquier número elevado a 0 es 1
power_helper(_Base, 0, Acc) ->
    Acc;

% Caso recursivo: multiplicar acumulador por la base
power_helper(Base, Exponent, Acc) ->
    power_helper(Base, Exponent - 1, Base * Acc).

% Función auxiliar para generar un nombre de archivo aleatorio
random_filename() ->
    lists:flatten(io_lib:format("potencia_~p.txt", [erlang:unique_integer()])).

% Función para calcular la potencia y guardar el resultado en un archivo
calculate_and_save(Base, Exponent) ->
    Result = power(Base, Exponent),
    Filename = random_filename(),
    file:write_file(Filename, io_lib:format("~p^~p = ~p~n", [Base, Exponent, Result])),
    {ok, Filename, Result}.
