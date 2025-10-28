-- Lua表存储学生成绩并计算平均分
local student_grades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- 计算平均分
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.score
end

local average = total / #student_grades

-- 输出结果
print("学生成绩:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

print("\n平均分: " .. string.format("%.2f", average))

-- 将数据保存到表中
local result = {
    students = student_grades,
    average = average
}

return result