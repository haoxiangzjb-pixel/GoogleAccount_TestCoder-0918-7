-- 生成随机命名的Lua文件并保存学生成绩数据
math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名
local random_name = ""
local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
for i = 1, 10 do
    random_name = random_name .. chars:sub(math.random(1, #chars), math.random(1, #chars))
end

local filename = random_name .. ".lua"

-- 学生成绩数据
local student_data = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local total_score = 0
local student_count = #student_data

for i, student in ipairs(student_data) do
    total_score = total_score + student.score
end

local average_score = total_score / student_count

-- 将数据写入随机命名的Lua文件
local file = io.open(filename, "w")
if file then
    file:write("-- 学生成绩数据文件\n")
    file:write("local student_grades = {\n")
    
    for i, student in ipairs(student_data) do
        file:write(string.format('    {name = "%s", score = %d},\n', student.name, student.score))
    end
    
    file:write("}\n\n")
    file:write(string.format("-- 平均分: %.2f\n", average_score))
    file:write(string.format("local average_score = %.2f\n", average_score))
    file:write("return {\n")
    file:write("    students = student_grades,\n")
    file:write("    average = average_score,\n")
    file:write("    total = " .. total_score .. ",\n")
    file:write("    count = " .. student_count .. "\n")
    file:write("}\n")
    
    file:close()
    print("学生成绩数据已保存到文件: " .. filename)
    print("平均分: " .. string.format("%.2f", average_score))
else
    print("无法创建文件: " .. filename)
end