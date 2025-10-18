function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM Solves a linear system of equations Ax = b
% Input:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
% Output:
%   x - solution vector (n x 1)

% Check if A is square
[rows, cols] = size(A);
if rows ~= cols
    error('Matrix A must be square');
end

% Check dimensions compatibility
if length(b) ~= rows
    error('Dimensions of A and b are not compatible');
end

% Check if the system has a unique solution (determinant is not zero)
detA = det(A);
if abs(detA) < eps
    warning('Matrix is singular or nearly singular. Using pseudoinverse.');
    x = pinv(A) * b;
else
    % Solve the system using Gaussian elimination (backslash operator)
    x = A \ b;
end

end