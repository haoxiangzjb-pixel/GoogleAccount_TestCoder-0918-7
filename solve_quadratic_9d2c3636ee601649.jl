"""
    solve_quadratic(a, b, c)

Решает квадратное уравнение ax² + bx + c = 0.

Возвращает:
- (2, x1, x2) — два различных действительных корня
- (1, x) — один действительный корень (кратности 2)
- (0,) — нет действительных корней

Примеры:
```julia
solve_quadratic(1, -3, 2)  # (2, 2.0, 1.0)
solve_quadratic(1, -2, 1)  # (1, 1.0)
solve_quadratic(1, 0, 1)   # (0,)
```
"""
function solve_quadratic(a::Real, b::Real, c::Real)
    if a == 0
        error("Коэффициент 'a' не должен быть равен нулю для квадратного уравнения")
    end
    
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (2, x1, x2)
    elseif discriminant == 0
        x = -b / (2*a)
        return (1, x)
    else
        return (0,)
    end
end
