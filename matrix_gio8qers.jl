# Matrix creation and transpose operation
# Original matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("\nTransposed Matrix:")
display(transposed_matrix)

# Alternative syntax for transpose
transposed_matrix_alt = matrix'

println("\nTransposed Matrix (using \' operator):")
display(transposed_matrix_alt)
