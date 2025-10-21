# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("\n转置后的矩阵:")
println(transposed_matrix)

# 创建另一个示例矩阵
random_matrix = [1 4 7 10; 2 5 8 11]

println("\n另一个示例矩阵:")
println(random_matrix)

println("\n该示例矩阵的转置:")
println(transpose(random_matrix))