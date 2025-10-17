// Define a closure that filters even numbers from a list
def filterEvenNumbers = { list ->
    return list.findAll { it % 2 == 0 }
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterEvenNumbers(numbers)
println "Original list: ${numbers}"
println "Filtered (even numbers only): ${evenNumbers}"

// The closure can be reused for any list of numbers
def moreNumbers = [11, 12, 13, 14, 15, 16]
def moreEvenNumbers = filterEvenNumbers(moreNumbers)
println "Another list: ${moreNumbers}"
println "Filtered (even numbers only): ${moreEvenNumbers}"