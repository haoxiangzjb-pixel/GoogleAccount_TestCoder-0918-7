-- 随机生成的学生成绩文件
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88},
}

-- 计算的平均分
local average = 87.80

print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\n平均分: " .. average)

-- 返回表和平均分
return {
    students = studentGrades,
    average = average
}
