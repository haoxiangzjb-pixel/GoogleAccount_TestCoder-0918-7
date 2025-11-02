import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .lua extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.lua"

def create_lua_file_with_grades():
    # Student grades data
    student_grades = {
        "Alice": 85,
        "Bob": 92,
        "Charlie": 78,
        "Diana": 96,
        "Eve": 88
    }
    
    # Calculate average
    total = sum(student_grades.values())
    count = len(student_grades)
    average = total / count
    
    # Generate random filename
    filename = generate_random_filename()
    
    # Create Lua file content
    lua_content = f"""-- Student grades table
local studentGrades = {{
"""
    
    for name, grade in student_grades.items():
        lua_content += f'    ["{name}"] = {grade},\n'
    
    lua_content += f"""}}

-- Calculate average grade
local total = 0
local count = 0

for name, grade in pairs(studentGrades) do
    total = total + grade
    count = count + 1
end

local average = total / count

print("Student Grades:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end

print("\\nAverage Grade: " .. string.format("%.2f", average))

-- Return the table and average for use
return {{
    grades = studentGrades,
    average = {average}
}}
"""
    
    # Write to file
    filepath = os.path.join("/workspace", filename)
    with open(filepath, 'w') as f:
        f.write(lua_content)
    
    print(f"Created Lua file: {filename}")
    print(f"Student grades: {student_grades}")
    print(f"Average grade: {average:.2f}")
    
    return filepath

if __name__ == "__main__":
    create_lua_file_with_grades()