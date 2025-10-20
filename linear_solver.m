function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM Solves the linear system Ax = b
% Inputs:
%   A - coefficient matrix (n x n)
%   b - constant vector (n x 1)
% Output:
%   x - solution vector (n x 1)
%
% Example:
%   A = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
%   b = [1; -2; 0];
%   x = solveLinearSystem(A, b);

    % Check if A is square
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    % Check if dimensions match
    if length(b) ~= n
        error('Dimensions of A and b do not match');
    end
    
    % Check if matrix is singular
    if rcond(A) < eps
        warning('Matrix is singular or nearly singular');
        x = A \ b; % Use backslash operator which handles singular matrices better
    else
        % Solve using backslash operator (most efficient method in MATLAB)
        x = A \ b;
    end
end