function x = solveLinearSystem(A, b)
% SOLVELINEARSYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2, 1; 1, -1];
%   b = [3; 0];
%   x = solveLinearSystem(A, b);
%   % 结果: x = [1; 1]

    % 检查输入矩阵的维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('矩阵A不是方阵，将使用最小二乘法求解');
    end
    
    % 检查矩阵的条件数，判断是否接近奇异
    cond_A = cond(A);
    if cond_A > 1e12
        warning('矩阵A接近奇异，解可能不准确');
    end
    
    % 求解线性方程组
    if m == n
        % 方阵情况，直接求解
        x = A \ b;
    else
        % 非方阵情况，使用最小二乘法
        x = A \ b;
    end
    
    % 验证解的正确性
    residual = norm(A * x - b);
    fprintf('解的残差范数: %.2e\n', residual);
    
    if residual > 1e-6
        warning('解的精度可能较低');
    end
end