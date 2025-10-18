% 示例：使用solve_linear_system函数求解线性方程组
% 方程组：
% 2x + 3y + z = 1
% x - y + 2z = 4
% 3x + y - z = 2

% 定义系数矩阵A和常数向量b
A = [2, 3, 1;
     1, -1, 2;
     3, 1, -1];
     
b = [1; 4; 2];

% 调用函数求解
x = solve_linear_system(A, b);

% 验证解
fprintf('验证: A*x = \n');
disp(A*x);
fprintf('原始b向量 = \n');
disp(b);