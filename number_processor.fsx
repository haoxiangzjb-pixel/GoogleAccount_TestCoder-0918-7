// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)  // Convert to float for average calculation
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let positiveCount = List.filter (fun x -> x > 0) numbers |> List.length
    
    (sum, average, max, min, squared, positiveCount)

// Example list of numbers
let numbers = [1; -2; 3; 4; -5; 6; 7; -8; 9; 10]

// Process the numbers
let (sum, average, max, min, squared, positiveCount) = processNumbers numbers

// Print results
printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Squared numbers: %A" squared
printfn "Count of positive numbers: %d" positiveCount

// Save results to a text file
let results = sprintf """Original numbers: %A
Sum: %d
Average: %.2f
Maximum: %d
Minimum: %d
Squared numbers: %A
Count of positive numbers: %d""" numbers sum average max min squared positiveCount

System.IO.File.WriteAllText("number_processing_results.txt", results)
printfn "\nResults saved to number_processing_results.txt"