import random
import string

# Create a dictionary to store student grades (equivalent to Lua table)
student_grades = [
    {"name": "Alice", "grade": 85},
    {"name": "Bob", "grade": 92},
    {"name": "Charlie", "grade": 78},
    {"name": "Diana", "grade": 96},
    {"name": "Eve", "grade": 88}
]

# Calculate the average grade
total = sum(student["grade"] for student in student_grades)
count = len(student_grades)
average = total / count

# Print the results
print("Student Grades:")
for student in student_grades:
    print(f"{student['name']}: {student['grade']}")

print(f"\nAverage Grade: {average:.2f}")

# Generate a random filename
def generate_random_filename(length=10):
    random_string = ''.join(random.choices(string.ascii_lowercase, k=length))
    return f"{random_string}.lua"

random_name = generate_random_filename()

# Write the data to the randomly named file in Lua format
with open(random_name, "w") as file:
    file.write("-- Student grades data and average\n")
    file.write("local student_grades = {\n")
    for student in student_grades:
        file.write(f'    {{name = "{student["name"]}", grade = {student["grade"]}}},\n')
    file.write("}\n\n")
    file.write(f"local average_grade = {average:.2f}\n")
    file.write("return {grades = student_grades, average = average_grade}\n")

print(f"\nData saved to: {random_name}")