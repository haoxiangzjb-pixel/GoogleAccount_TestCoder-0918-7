-- 学生成绩表和平均分计算
local student_grades = {
    {name = "Alice", score = 85 },
    {name = "Bob", score = 92 },
    {name = "Charlie", score = 78 },
    {name = "Diana", score = 96 },
    {name = "Eve", score = 88 },
}

-- 计算平均分
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.score
end

local average = total / #student_grades
print("平均分: " .. string.format("%.2f", average))

return {students = student_grades, average = average}
