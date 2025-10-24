import random
import string

# 生成随机文件名
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_name}.lua"

# 学生成绩数据
student_data = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "钱七", "score": 95}
]

# 计算平均分
total_score = sum(student["score"] for student in student_data)
student_count = len(student_data)
average_score = total_score / student_count

# 将数据写入随机命名的Lua文件
with open(filename, 'w', encoding='utf-8') as file:
    file.write("-- 学生成绩数据文件\n")
    file.write("local student_grades = {\n")
    
    for student in student_data:
        file.write(f'    {{"name": "{student["name"]}", "score": {student["score"]}}},\n')
    
    file.write("}\n\n")
    file.write(f"-- 平均分: {average_score:.2f}\n")
    file.write(f"local average_score = {average_score:.2f}\n")
    file.write("return {\n")
    file.write("    students = student_grades,\n")
    file.write(f"    average = {average_score:.2f},\n")
    file.write(f"    total = {total_score},\n")
    file.write(f"    count = {student_count}\n")
    file.write("}\n")

print(f"学生成绩数据已保存到文件: {filename}")
print(f"平均分: {average_score:.2f}")