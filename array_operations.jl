# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to demonstrate other basic operations
function demonstrate_operations()
    # Create a sample array
    arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    println("Original array: ", arr)
    
    # Calculate sum
    arr_sum = calculate_sum(arr)
    println("Sum of array elements: ", arr_sum)
    
    # Calculate mean
    arr_mean = calculate_mean(arr)
    println("Mean of array elements: ", arr_mean)
    
    # Additional operations
    println("Maximum value: ", maximum(arr))
    println("Minimum value: ", minimum(arr))
    println("Length of array: ", length(arr))
    
    # Create another array to demonstrate more operations
    arr2 = [2, 4, 6, 8, 10]
    println("\nSecond array: ", arr2)
    println("Sum of second array: ", calculate_sum(arr2))
    println("Mean of second array: ", calculate_mean(arr2))
    
    # Element-wise operations
    println("\nElement-wise addition with first array: ", arr + arr2[1:min(length(arr), length(arr2))])
end

# Run the demonstration
demonstrate_operations()