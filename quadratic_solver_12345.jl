"""
Function to solve quadratic equations of the form ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2), where x1 and x2 may be real or complex numbers
"""
function solve_quadratic(a, b, c)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate the two solutions using the quadratic formula
    sqrt_discriminant = sqrt(complex(discriminant))  # Use complex to handle negative discriminants
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    
    return x1, x2
end

# Example usage:
println("Example: solving x^2 - 5x + 6 = 0")
a, b, c = 1, -5, 6
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)

println("\nExample: solving x^2 + 2x + 5 = 0 (complex solutions)")
a, b, c = 1, 2, 5
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)

println("\nExample: solving x^2 - 4 = 0 (simple case)")
a, b, c = 1, 0, -4
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)