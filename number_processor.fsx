// F# Program to process a list of numbers

open System

// Sample list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate the sum of the list
let sum = List.sum numbers

// Function to calculate the average of the list
let average = 
    if List.length numbers > 0 then
        (float sum) / (float (List.length numbers))
    else
        0.0

// Function to get the maximum value
let max = List.max numbers

// Function to get the minimum value
let min = List.min numbers

// Function to square each number in the list
let squaredNumbers = List.map (fun x -> x * x) numbers

// Function to filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Display results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Squared numbers: %A" squaredNumbers
printfn "Even numbers: %A" evenNumbers

// Additional processing: calculate factorial of each number (for smaller numbers)
let factorial n = 
    let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
    fact 1 n

// Calculate factorial for numbers <= 10 to avoid overflow
let factorials = 
    numbers 
    |> List.filter (fun x -> x <= 10) 
    |> List.map (fun x -> (x, factorial x))

printfn "Factorials (for numbers <= 10): %A" factorials