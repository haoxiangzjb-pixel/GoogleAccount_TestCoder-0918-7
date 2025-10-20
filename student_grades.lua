-- Lua表存储学生成绩并计算平均分

-- 创建学生成绩表
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- 计算平均分
local total = 0
local count = 0

for name, grade in pairs(student_grades) do
    total = total + grade
    count = count + 1
    print("学生: " .. name .. ", 成绩: " .. grade)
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

-- 打印结果表
print("\n结果表:")
for key, value in pairs(result) do
    if type(value) == "table" then
        print(key .. ": ")
        for k, v in pairs(value) do
            print("  " .. tostring(k) .. " = " .. tostring(v))
        end
    else
        print(key .. " = " .. tostring(value))
    end
end