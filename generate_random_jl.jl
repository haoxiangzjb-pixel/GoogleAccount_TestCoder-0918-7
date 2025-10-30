using Random

# Function to generate a random string for filename
function generate_random_filename()
    chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    random_string = join(rand(chars, 10))  # Generate 10 random characters
    return "/workspace/matrix_transpose_" * random_string * ".jl"
end

# Generate random filename
random_filename = generate_random_filename()

# Content for the Julia file
julia_code = """
# Create a matrix
A = [1 2 3; 4 5 6; 7 8 9]

println(\"Original matrix A:\")
display(A)

# Perform transpose operation
A_transpose = transpose(A)

println(\"\\nTransposed matrix A':\")
display(A_transpose)

# Alternative way to transpose using '
A_transpose_alt = A'

println(\"\\nTransposed matrix A' (using ' operator):\")
display(A_transpose_alt)

# Create another example with a non-square matrix
B = [1 2 3 4; 5 6 7 8]

println(\"\\nOriginal matrix B:\")
display(B)

B_transpose = B'

println(\"\\nTransposed matrix B':\")
display(B_transpose)
"""

# Write the code to the randomly named file
write(random_filename, julia_code)

println("Matrix transpose code saved to: ", random_filename)

# Run the generated file to verify it works
println("\nRunning the generated file:")
include(random_filename)