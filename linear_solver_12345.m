function x = linear_solver_12345(A, b)
% LINEAR_SOLVER_12345 Solves the linear equation system Ax = b
% 
% Inputs:
%   A - Coefficient matrix (n x n)
%   b - Right-hand side vector (n x 1)
%
% Output:
%   x - Solution vector (n x 1)
%
% Example:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = linear_solver_12345(A, b);
%   % Result: x = [1; 1]

    % Check if inputs are valid
    [m, n] = size(A);
    if m ~= n
        error('Matrix A must be square');
    end
    
    if length(b) ~= m
        error('Dimensions of A and b must be compatible');
    end
    
    % Check if matrix is singular
    if rcond(A) < eps
        warning('Matrix is singular or nearly singular');
        x = A \ b; % Use backslash operator which handles singular matrices better
    else
        % Solve the system using the backslash operator (more numerically stable than inv(A)*b)
        x = A \ b;
    end
end