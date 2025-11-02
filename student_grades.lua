-- Lua script to store student grades in a table and calculate average
local studentGrades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Calculate average grade
local total = 0
local count = 0

for name, grade in pairs(studentGrades) do
    total = total + grade
    count = count + 1
end

local average = total / count

print("Student Grades:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Return the table and average for use
return {
    grades = studentGrades,
    average = average
}