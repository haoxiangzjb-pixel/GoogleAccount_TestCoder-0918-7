# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate sum
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate mean
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional operations
max_val = maximum(arr)
min_val = minimum(arr)
println("Maximum value: ", max_val)
println("Minimum value: ", min_val)

# Calculate standard deviation
std_dev = std(arr)
println("Standard deviation: ", std_dev)

# Calculate median
median_val = median(arr)
println("Median: ", median_val)

# Square each element
squared_arr = arr .^ 2
println("Squared array: ", squared_arr)

# Filter even numbers
even_nums = filter(x -> x % 2 == 0, arr)
println("Even numbers: ", even_nums)

using Statistics