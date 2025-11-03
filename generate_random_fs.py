import random
import string

def generate_random_filename():
    """Generate a random filename with .fs extension"""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(10))
    return f"{random_part}.fs"

def create_fsharp_square_function():
    """Create an F# function to compute square of a number"""
    fsharp_code = '''// F# function to compute the square of a number
let square x = x * x

// Example usage
let result = square 5
printfn "The square of 5 is %d" result
'''
    return fsharp_code

# Generate random filename
filename = generate_random_filename()

# Write the F# code to the file
with open(filename, 'w') as f:
    f.write(create_fsharp_square_function())

print(f"Created F# file: {filename}")