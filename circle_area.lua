function calculateCircleArea(radius)
    return math.pi * radius * radius
end

-- Пример использования
local radius = 5
local area = calculateCircleArea(radius)
print("Площадь круга с радиусом " .. radius .. " равна " .. area)