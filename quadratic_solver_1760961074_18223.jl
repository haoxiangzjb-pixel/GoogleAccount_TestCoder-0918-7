# Function to solve quadratic equations in Julia
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    """
    Solves quadratic equation ax^2 + bx + c = 0
    Returns a tuple of the two solutions (or the same value twice for repeated roots)
    """
    
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate solutions using quadratic formula
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One repeated real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Two complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Example usage
println("Quadratic Equation Solver")
println("For equation ax^2 + bx + c = 0, enter values:")

# Example 1: x^2 - 5x + 6 = 0 (solutions: x = 2, 3)
a, b, c = 1, -5, 6
println("Example 1: a=$a, b=$b, c=$c")
solutions = solve_quadratic(a, b, c)
println("Solutions: $(solutions[1]), $(solutions[2])")

# Example 2: x^2 - 2x + 1 = 0 (repeated solution: x = 1)
a, b, c = 1, -2, 1
println("\nExample 2: a=$a, b=$b, c=$c")
solutions = solve_quadratic(a, b, c)
println("Solutions: $(solutions[1]), $(solutions[2])")

# Example 3: x^2 + 1 = 0 (complex solutions: x = i, -i)
a, b, c = 1, 0, 1
println("\nExample 3: a=$a, b=$b, c=$c")
solutions = solve_quadratic(a, b, c)
println("Solutions: $(solutions[1]), $(solutions[2])")