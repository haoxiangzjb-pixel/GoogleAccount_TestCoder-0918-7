% Bucle en MATLAB para calcular la suma de una serie
% Calcula la suma de los primeros n números naturales

n = 100;  % Número de términos en la serie
suma = 0;  % Inicializar la suma

for i = 1:n
    suma = suma + i;
end

fprintf('La suma de los primeros %d números naturales es: %d\n', n, suma);
