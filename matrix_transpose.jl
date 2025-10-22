# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 执行转置操作
transposed_matrix = transpose(matrix)

println("转置后的矩阵:")
println(transposed_matrix)

# 使用 ' operator as an alternative to transpose
also_transposed = matrix'
println("使用 ' 操作符转置的矩阵:")
println(also_transposed)