"""
Решение квадратного уравнения ax² + bx + c = 0

Возвращает кортеж с количеством корней и их значениями:
- (2, x1, x2) — два различных корня
- (1, x) — один корень (дискриминант равен нулю)
- (0,) — нет действительных корней
"""
function solve_quadratic(a::Real, b::Real, c::Real)
    if a == 0
        error("Коэффициент a не может быть равен 0")
    end
    
    d = b^2 - 4*a*c  # дискриминант
    
    if d > 0
        x1 = (-b + sqrt(d)) / (2*a)
        x2 = (-b - sqrt(d)) / (2*a)
        return (2, x1, x2)
    elseif d == 0
        x = -b / (2*a)
        return (1, x)
    else
        return (0,)
    end
end

# Примеры использования:
# println(solve_quadratic(1, -5, 6))  # (2, 3.0, 2.0)
# println(solve_quadratic(1, -4, 4))  # (1, 2.0)
# println(solve_quadratic(1, 0, 1))   # (0,)
