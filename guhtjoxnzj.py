# Demonstrating iteration through lists similar to Ruby blocks

fruits = ['apple', 'banana', 'cherry', 'date']
for element in fruits:
    print(element)

print()  # Empty line

# Similar to Ruby's select block
even_numbers = [n for n in range(1, 11) if n % 2 == 0]
for num in even_numbers:
    print(num)

print()  # Empty line

# Similar to Ruby's map block
doubled = [n * 2 for n in [1, 2, 3, 4]]
for num in doubled:
    print(num)
