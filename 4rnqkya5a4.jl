# Julia program to create a matrix and perform transpose operation

# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)
# Alternative: transposed_matrix = matrix'

println("\nTransposed Matrix:")
display(transposed_matrix)

# Create another example with a non-square matrix
matrix2 = [1 2 3 4; 5 6 7 8]

println("\nOriginal Matrix 2:")
display(matrix2)

transposed_matrix2 = matrix2'
println("\nTransposed Matrix 2:")
display(transposed_matrix2)