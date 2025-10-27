# Julia script for basic array operations

using Statistics

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return mean(arr)
end

# Function to calculate other basic statistics
function calculate_min(arr)
    return minimum(arr)
end

function calculate_max(arr)
    return maximum(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Sample array: ", sample_array)

# Calculate sum
array_sum = calculate_sum(sample_array)
println("Sum: ", array_sum)

# Calculate mean
array_mean = calculate_mean(sample_array)
println("Mean: ", array_mean)

# Calculate min and max
array_min = calculate_min(sample_array)
println("Minimum: ", array_min)

array_max = calculate_max(sample_array)
println("Maximum: ", array_max)

# Additional example with a different array
another_array = [5.5, 10.2, 3.8, 7.1, 9.9]
println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Min: ", calculate_min(another_array))
println("Max: ", calculate_max(another_array))