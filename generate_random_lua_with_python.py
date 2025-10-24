import random
import string
import os

def generate_random_filename(length=10, extension=".lua"):
    """生成随机文件名"""
    characters = string.ascii_lowercase + string.digits
    random_filename = ''.join(random.choice(characters) for _ in range(length)) + extension
    return random_filename

# 学生成绩数据
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# 计算平均分
total = sum(student["grade"] for student in student_grades)
average = total / len(student_grades)

# 生成随机文件名
random_file_name = generate_random_filename()

# 创建Lua文件内容
lua_content = f"""-- 随机生成的学生成绩文件
local studentGrades = {{
"""

for student in student_grades:
    lua_content += f'    {{name = "{student["name"]}", grade = {student["grade"]}}},\n'

lua_content += f"""}}

-- 计算的平均分
local average = {average:.2f}

print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\\n平均分: " .. average)

-- 返回表和平均分
return {{
    students = studentGrades,
    average = average
}}
"""

# 写入文件
with open(random_file_name, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"已创建文件: {random_file_name}")
print(f"平均分: {average:.2f}")