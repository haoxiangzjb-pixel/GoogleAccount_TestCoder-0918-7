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
math.randomseed(os.time())
local randomName = string.format("grades_%d", math.random(10000, 99999))
local filename = randomName .. ".lua"

-- 计算平均分
local average = calculateAverage(students)

-- 创建输出内容
local output = [[
-- 学生成绩数据文件
-- 自动生成于: ]] .. os.date("%Y-%m-%d %H:%M:%S") .. [[

local student_grades = {
]]

for _, student in ipairs(students) do
    output = output .. string.format('    {name = "%s", score = %d},\n', student.name, student.score)
end

output = output .. string.format([[
}

-- 平均分: %.2f
]], average)

-- 写入文件
local file = io.open(filename, "w")
if file then
    file:write(output)
    file:close()
    print("学生成绩表:")
    for _, student in ipairs(students) do
        print(string.format("  %s: %d分", student.name, student.score))
    end
    print(string.format("\n平均分: %.2f", average))
    print(string.format("\n已保存到文件: %s", filename))
else
    print("错误：无法创建文件")
end
