import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{filename}.py"

# Python code that demonstrates iterating through lists (similar to Ruby blocks)
python_code = '''#!/usr/bin/env python3

# Create a list of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

print("Using for loop to iterate through list:")
for element in elements:
    print(element)

print("\\nUsing enumerate to get index and value:")
for index, element in enumerate(elements):
    print(f"{index}: {element}")

print("\\nUsing list comprehension (similar to Ruby blocks):")
numbers = [1, 2, 3, 4, 5]
doubled = [num * 2 for num in numbers]
print(f"Original: {numbers}")
print(f"Doubled: {doubled}")

print("\\nUsing filter function (similar to Ruby select block):")
long_names = list(filter(lambda x: len(x) > 5, elements))
print(f"Elements with length > 5: {long_names}")
'''

# Generate random filename
random_filename = generate_random_filename()
print(f"Generated random filename: {random_filename}")

# Write the Python code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(python_code)
    
print(f"Python iteration code saved to {random_filename}")

# Execute the generated file to demonstrate it works
print("\\nExecuting the generated file:")
exec(open(random_filename).read())