-- 生成随机字符串的函数
local function randomString(length)
    local result = {}
    for i = 1, length do
        -- 生成随机字符 (字母和数字)
        local randomChar = math.random(1, 36)
        if randomChar <= 26 then
            -- 字母 a-z
            result[i] = string.char(96 + randomChar)
        else
            -- 数字 0-9
            result[i] = string.char(48 + randomChar - 27)
        end
    end
    return table.concat(result)
end

-- 学生成绩表
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- 计算平均分
local total = 0
for i, student in ipairs(studentGrades) do
    total = total + student.grade
end

local average = total / #studentGrades

-- 生成随机文件名
math.randomseed(os.time()) -- 使用当前时间作为随机种子
local randomFileName = randomString(10) .. ".lua"

-- 创建新文件并写入内容
local file = io.open(randomFileName, "w")
if file then
    file:write("-- 随机生成的学生成绩文件\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    file:write("-- 计算的平均分\n")
    file:write("local average = " .. string.format("%.2f", average) .. "\n\n")
    file:write("print(\"学生成绩列表:\")\n")
    file:write("for i, student in ipairs(studentGrades) do\n")
    file:write("    print(\"  \" .. student.name .. \": \" .. student.grade)\n")
    file:write("end\n\n")
    file:write("print(\"\\n平均分: \" .. average)\n\n")
    file:write("-- 返回表和平均分\n")
    file:write("return {\n")
    file:write("    students = studentGrades,\n")
    file:write("    average = average\n")
    file:write("}\n")
    
    file:close()
    print("已创建文件: " .. randomFileName)
    print("平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. randomFileName)
end