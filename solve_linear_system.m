function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 方程组的解向量

    % 检查矩阵维度是否匹配
    if size(A, 1) ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if size(A, 1) ~= size(A, 2)
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的行列式（对于方阵）
    if size(A, 1) == size(A, 2)
        detA = det(A);
        if abs(detA) < 1e-10
            warning('系数矩阵接近奇异，解可能不稳定或不存在');
        end
    end
    
    % 使用左除运算求解线性方程组
    solution = A \ b;
    
    % 验证解的正确性
    residual = A * solution - b;
    residual_norm = norm(residual);
    
    fprintf('解的残差范数: %e\n', residual_norm);
    
    if residual_norm > 1e-10
        warning('解的精度可能较低');
    end
end