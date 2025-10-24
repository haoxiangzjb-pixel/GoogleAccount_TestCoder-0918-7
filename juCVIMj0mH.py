#!/usr/bin/env python3

# Create a list of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

print("Using for loop to iterate through list:")
for element in elements:
    print(element)

print("\nUsing enumerate to get index and value:")
for index, element in enumerate(elements):
    print(f"{index}: {element}")

print("\nUsing list comprehension (similar to Ruby blocks):")
numbers = [1, 2, 3, 4, 5]
doubled = [num * 2 for num in numbers]
print(f"Original: {numbers}")
print(f"Doubled: {doubled}")

print("\nUsing filter function (similar to Ruby select block):")
long_names = list(filter(lambda x: len(x) > 5, elements))
print(f"Elements with length > 5: {long_names}")
