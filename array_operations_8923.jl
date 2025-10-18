# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = sum(arr) / length(arr)  # Manual calculation
println("Mean of array elements (manual): ", mean_result)

# Using built-in mean function (requires Statistics package)
using Statistics
mean_builtin = mean(arr)
println("Mean of array elements (using Statistics.mean): ", mean_builtin)

# Additional array operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))
println("Sorted array: ", sort(arr))

# Create another array for demonstration
arr2 = [2.5, 4.7, 1.3, 8.9, 5.1]
println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Perform element-wise operations
squared_arr = arr .^ 2
println("\nOriginal array squared: ", squared_arr)
println("Sum of squared elements: ", sum(squared_arr))