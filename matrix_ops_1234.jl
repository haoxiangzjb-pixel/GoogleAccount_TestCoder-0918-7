# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 执行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 使用 ' 操作符作为转置的另一种方法
also_transposed = matrix'
println("\n使用 ' 操作符转置的矩阵:")
display(also_transposed)