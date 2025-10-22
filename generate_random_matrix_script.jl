using Random

# Function to generate a random string for filename
function generate_random_filename()
    chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    filename = "matrix_"
    for i in 1:8  # Add 8 random characters
        filename *= chars[rand(1:length(chars))]
    end
    filename *= ".jl"
    return filename
end

# Generate the random filename
random_filename = generate_random_filename()

# Create matrix and transpose code content
matrix_transpose_code = """
# Matrix creation and transpose operation
# Original matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original Matrix:")
display(matrix)

# Transpose the matrix
transposed_matrix = transpose(matrix)

println("\\nTransposed Matrix:")
display(transposed_matrix)

# Alternative syntax for transpose
transposed_matrix_alt = matrix'

println("\\nTransposed Matrix (using \\' operator):")
display(transposed_matrix_alt)
"""

# Write the code to the randomly named file
open(random_filename, "w") do io
    write(io, matrix_transpose_code)
end

println("Matrix transpose script saved to: ", random_filename)
println("Running the generated script...")
println()

# Run the generated script
include(random_filename)