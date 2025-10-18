# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate maximum value in an array
function calculate_max(arr)
    return maximum(arr)
end

# Function to calculate minimum value in an array
function calculate_min(arr)
    return minimum(arr)
end

# Function to calculate standard deviation of an array
function calculate_std(arr)
    n = length(arr)
    mean_val = calculate_mean(arr)
    variance = sum((x - mean_val)^2 for x in arr) / n
    return sqrt(variance)
end

# Example usage
println("Basic Array Operations in Julia")
println("="^35)

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate and display results
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Max: ", calculate_max(sample_array))
println("Min: ", calculate_min(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Create another example with random numbers
println("\nAnother example with random numbers:")
random_array = rand(1:100, 10)  # 10 random integers between 1 and 100
println("Random array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))
println("Max: ", calculate_max(random_array))
println("Min: ", calculate_min(random_array))
println("Standard Deviation: ", calculate_std(random_array))