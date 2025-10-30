#!/bin/bash

# Create an array (similar to a vector in Rust)
my_array=()

# Add elements to the array
my_array+=(1)
my_array+=(2)
my_array+=(3)
my_array+=(4)
my_array+=(5)
my_array+=(10)

# Display the elements
echo "Elements in the array:"
for i in "${!my_array[@]}"; do
    echo "Index $i: ${my_array[$i]}"
done

# Show array length
echo "Array length: ${#my_array[@]}"

# Generate a random filename
random_filename="vector_output_$(date +%s%N).txt"

# Write array contents to file
echo "Array contents: [${my_array[*]}]" > "$random_filename"
echo "Array saved to file: $random_filename"

# Show the created file
echo "Contents of $random_filename:"
cat "$random_filename"