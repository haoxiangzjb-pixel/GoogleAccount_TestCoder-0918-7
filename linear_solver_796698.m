function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵A不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的条件数，判断是否为病态矩阵
    cond_num = cond(A);
    if cond_num > 1e12
        warning('矩阵A接近奇异，解可能不准确');
    end
    
    % 求解线性方程组
    try
        solution = A \ b;  % 使用MATLAB的左除运算符求解
    catch ME
        if strcmp(ME.identifier, 'MATLAB:MatrixSingular')
            error('矩阵A是奇异矩阵，方程组无唯一解');
        else
            rethrow(ME);
        end
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    if residual > 1e-10
        warning('解的精度可能不高，残差为: %e', residual);
    end
end

% 示例用法
function example_usage()
    % 示例1: 三元线性方程组
    % 2x + 3y + z = 1
    % x - y + 2z = 4
    % 3x + y - z = 2
    A1 = [2, 3, 1;
          1, -1, 2;
          3, 1, -1];
    b1 = [1; 4; 2];
    
    fprintf('示例1 - 三元线性方程组:\n');
    disp('系数矩阵A:');
    disp(A1);
    disp('常数向量b:');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解为: x = [%f, %f, %f]^T\n', x1(1), x1(2), x1(3));
    fprintf('验证: A*x = [%f, %f, %f]^T\n', (A1*x1)(1), (A1*x1)(2), (A1*x1)(3));
    fprintf('验证: A*x - b = [%f, %f, %f]^T\n', (A1*x1-b1)(1), (A1*x1-b1)(2), (A1*x1-b1)(3));
    fprintf('\n');
    
    % 示例2: 二元线性方程组
    % 3x + 2y = 7
    % x - y = 1
    A2 = [3, 2;
          1, -1];
    b2 = [7; 1];
    
    fprintf('示例2 - 二元线性方程组:\n');
    disp('系数矩阵A:');
    disp(A2);
    disp('常数向量b:');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
    fprintf('解为: x = [%f, %f]^T\n', x2(1), x2(2));
    fprintf('验证: A*x = [%f, %f]^T\n', (A2*x2)(1), (A2*x2)(2));
    fprintf('验证: A*x - b = [%f, %f]^T\n', (A2*x2-b2)(1), (A2*x2-b2)(2));
end