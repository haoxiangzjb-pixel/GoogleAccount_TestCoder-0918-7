function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 解向量

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的秩以确定解的存在性和唯一性
    rankA = rank(A);
    augmented_matrix = [A, b];
    rankAug = rank(augmented_matrix);
    
    if rankA ~= rankAug
        error('方程组无解，因为系数矩阵的秩不等于增广矩阵的秩');
    elseif rankA < n
        warning('方程组有无穷多解，返回一个特解');
        x = A \ b;  % 使用MATLAB的最小二乘解
    else
        % 唯一解的情况
        x = A \ b;  % 使用MATLAB的反斜杠运算符求解
    end
end

% 示例用法
function demo()
    % 示例1: 3x3线性方程组
    A1 = [2, 1, 1;
          1, 3, 2;
          1, 0, 0];
    b1 = [4; 5; 1];
    
    fprintf('示例1:\n');
    disp('系数矩阵 A:');
    disp(A1);
    disp('常数向量 b:');
    disp(b1);
    
    x1 = solve_linear_system(A1, b1);
    fprintf('解向量 x:\n');
    disp(x1);
    
    % 验证解
    fprintf('验证 A*x = b:\n');
    disp(A1 * x1);
    
    % 示例2: 2x2线性方程组
    fprintf('\n示例2:\n');
    A2 = [3, 2;
          1, 4];
    b2 = [7; 6];
    
    disp('系数矩阵 A:');
    disp(A2);
    disp('常数向量 b:');
    disp(b2);
    
    x2 = solve_linear_system(A2, b2);
    fprintf('解向量 x:\n');
    disp(x2);
    
    % 验证解
    fprintf('验证 A*x = b:\n');
    disp(A2 * x2);
end