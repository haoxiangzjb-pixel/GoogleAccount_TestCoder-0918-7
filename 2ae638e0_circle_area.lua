-- Function to calculate the area of a circle
function circleArea(radius)
    if radius < 0 then
        error("Radius cannot be negative")
    end
    local pi = math.pi
    return pi * radius * radius
end

-- Example usage:
-- print(circleArea(5))