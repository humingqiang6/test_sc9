function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('矩阵A的行数必须与向量b的长度相同');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的条件数
    cond_num = cond(A);
    if cond_num > 1e12
        warning('矩阵条件数很大，可能病态');
    end
    
    % 求解线性方程组
    x = A \ b;
    
    % 验证解的正确性
    residual = norm(A * x - b);
    if residual > 1e-10
        warning('解的残差较大: %e', residual);
    end
    
    fprintf('线性方程组求解完成，残差为: %e\n', residual);
end