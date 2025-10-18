% 示例：使用 solve_linear_system 函数求解线性方程组

% 示例1：求解 2x2 线性方程组
% 2x + y = 3
% x - y = 0
A1 = [2, 1; 1, -1];
b1 = [3; 0];
x1 = solve_linear_system(A1, b1);
fprintf('示例1解：x = [%.2f, %.2f]^T\n', x1(1), x1(2));

% 验证解
residual1 = A1 * x1 - b1;
fprintf('验证 (A*x - b): [%.2e, %.2e]^T\n', residual1(1), residual1(2));

% 示例2：求解 3x3 线性方程组
% 3x + 2y - z = 1
% 2x - 2y + 4z = -2
% -x + 0.5y - z = 0
A2 = [3, 2, -1; 2, -2, 4; -1, 0.5, -1];
b2 = [1; -2; 0];
x2 = solve_linear_system(A2, b2);
fprintf('\n示例2解：x = [%.2f, %.2f, %.2f]^T\n', x2(1), x2(2), x2(3));

% 验证解
residual2 = A2 * x2 - b2;
fprintf('验证 (A*x - b): [%.2e, %.2e, %.2e]^T\n', residual2(1), residual2(2), residual2(3));

% 示例3：奇异矩阵情况
fprintf('\n示例3：奇异矩阵\n');
A3 = [1, 2; 2, 4];  % 奇异矩阵 (行列式为0)
b3 = [3; 6];
x3 = solve_linear_system(A3, b3);
fprintf('奇异矩阵解：x = [%.2f, %.2f]^T\n', x3(1), x3(2));