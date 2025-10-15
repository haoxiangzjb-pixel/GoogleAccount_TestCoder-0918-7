% 示例：使用solve_linear_system函数求解线性方程组

% 定义线性方程组 Ax = b
% 例如：
% 2x + 3y + z = 1
% 4x + y + 3z = 2
% x + 2y + 5z = 3

A = [2, 3, 1;
     4, 1, 3;
     1, 2, 5];

b = [1; 2; 3];

fprintf('求解线性方程组：\n');
fprintf('2x + 3y + z = 1\n');
fprintf('4x + y + 3z = 2\n');
fprintf('x + 2y + 5z = 3\n\n');

% 调用函数求解
x = solve_linear_system(A, b);

% 验证解
fprintf('\n验证解的正确性：\n');
result = A * x;
fprintf('Ax = \n');
disp(result);
fprintf('b = \n');
disp(b);