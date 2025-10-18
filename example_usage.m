% 示例：使用线性方程组求解函数

% 示例1：2x2方程组
% 2x + y = 3
% x - y = 0
A1 = [2, 1; 1, -1];
b1 = [3; 0];
fprintf('示例1：2x2方程组\n');
fprintf('系数矩阵 A = \n');
disp(A1);
fprintf('常数向量 b = \n');
disp(b1);
x1 = solveLinearSystem(A1, b1);
fprintf('解向量 x = \n');
disp(x1);
fprintf('\n');

% 示例2：3x3方程组
% x + 2y + 3z = 9
% 2x - y + z = 8
% 3x - z = 3
A2 = [1, 2, 3; 2, -1, 1; 3, 0, -1];
b2 = [9; 8; 3];
fprintf('示例2：3x3方程组\n');
fprintf('系数矩阵 A = \n');
disp(A2);
fprintf('常数向量 b = \n');
disp(b2);
x2 = solveLinearSystem(A2, b2);
fprintf('解向量 x = \n');
disp(x2);
fprintf('\n');

% 示例3：欠定系统（方程少于未知数）
A3 = [1, 2, 3; 4, 5, 6];
b3 = [7; 8];
fprintf('示例3：欠定系统（方程少于未知数）\n');
fprintf('系数矩阵 A = \n');
disp(A3);
fprintf('常数向量 b = \n');
disp(b3);
x3 = solveLinearSystem(A3, b3);
fprintf('解向量 x = \n');
disp(x3);