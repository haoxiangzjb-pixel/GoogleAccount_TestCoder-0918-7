-- Lua表存储学生成绩并计算平均分
-- 随机生成的文件名

-- 创建学生成绩表
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88,
    ["Frank"] = 82,
    ["Grace"] = 94
}

-- 计算平均分
local total = 0
local count = 0

print("学生成绩列表:")
for name, grade in pairs(student_grades) do
    print("学生: " .. name .. ", 成绩: " .. grade)
    total = total + grade
    count = count + 1
end

local average = total / count
print("\n总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average))

-- 将结果保存到表中
local result = {
    students = student_grades,
    total_score = total,
    student_count = count,
    average_score = tonumber(string.format("%.2f", average))
}

print("\n结果表已创建，包含 " .. count .. " 个学生成绩")