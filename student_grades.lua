-- 学生成绩表
local students = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local function calculateAverage(students)
    local total = 0
    for _, student in ipairs(students) do
        total = total + student.score
    end
    return total / #students
end

-- 生成随机文件名
local function generateRandomFilename()
    math.randomseed(os.time())
    local randomNum = math.random(10000, 99999)
    return "grades_" .. randomNum .. ".lua"
end

-- 保存数据到文件
local function saveToFile(filename, students, average)
    local file = io.open(filename, "w")
    if not file then
        error("无法打开文件: " .. filename)
    end
    
    local content = "-- 学生成绩数据\n"
    content = content .. "local students = {\n"
    
    for _, student in ipairs(students) do
        content = content .. string.format('    {name = "%s", score = %d},\n', student.name, student.score)
    end
    
    content = content .. "}\n\n"
    content = content .. string.format("-- 平均分: %.2f\n", average)
    content = content .. "local average = " .. string.format("%.2f", average) .. "\n"
    content = content .. "\nreturn {students = students, average = average}\n"
    
    file:write(content)
    file:close()
    
    return filename
end

-- 主程序
local average = calculateAverage(students)
local filename = generateRandomFilename()
local savedFile = saveToFile(filename, students, average)

print("学生成绩表:")
for _, student in ipairs(students) do
    print(string.format("  %s: %d分", student.name, student.score))
end
print(string.format("\n平均分: %.2f", average))
print(string.format("\n数据已保存到: %s", savedFile))
