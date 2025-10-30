# Julia script for basic array operations

# Import Statistics module for std function
using Statistics

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate other basic statistics
function basic_stats(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
    println("Length: ", length(arr))
    println("Minimum: ", minimum(arr))
    println("Maximum: ", maximum(arr))
    println("Standard deviation: ", std(arr))
    println()
end

# Create sample arrays for demonstration
arr1 = [1, 2, 3, 4, 5]
arr2 = [10, 20, 30, 40, 50]
arr3 = [2.5, 3.7, 1.2, 8.9, 5.1]

println("Basic Array Operations in Julia")
println("===============================")

# Perform operations on each array
basic_stats(arr1)
basic_stats(arr2)
basic_stats(arr3)

# Additional operations
println("Additional Operations:")
println("Element-wise addition of arr1 and arr2: ", arr1 .+ arr2)
println("Element-wise multiplication of arr1 and arr2: ", arr1 .* arr2)
println("Square of each element in arr1: ", arr1 .^ 2)