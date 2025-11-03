"""
solve_quadratic(a, b, c)

Solves the quadratic equation ax^2 + bx + c = 0
Returns a tuple of the two solutions (x1, x2) or appropriate values for edge cases.
"""
function solve_quadratic(a::Number, b::Number, c::Number)
    # Handle the case where a is 0 (not a quadratic equation)
    if a == 0
        if b == 0
            # Both a and b are 0, so either no solution (if c ≠ 0) or infinite solutions (if c = 0)
            if c == 0
                return (0, 0)  # Any value is a solution
            else
                return (NaN, NaN)  # No solution
            end
        else
            # Linear equation bx + c = 0
            x = -c / b
            return (x, x)
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Example usage
println("Example: Solving x^2 - 5x + 6 = 0")
a, b, c = 1, -5, 6
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)

println("\nExample: Solving x^2 - 2x + 1 = 0 (repeated root)")
a, b, c = 1, -2, 1
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)

println("\nExample: Solving x^2 + 1 = 0 (complex roots)")
a, b, c = 1, 0, 1
x1, x2 = solve_quadratic(a, b, c)
println("x1 = ", x1)
println("x2 = ", x2)