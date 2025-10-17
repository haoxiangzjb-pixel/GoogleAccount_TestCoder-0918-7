// F# program to process a list of numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to process the list (example: calculate sum, find even numbers, etc.)
let processNumbers nums =
    let sum = List.sum nums
    let evens = List.filter (fun x -> x % 2 = 0) nums
    let odds = List.filter (fun x -> x % 2 <> 0) nums
    let squared = List.map (fun x -> x * x) nums
    
    (sum, evens, odds, squared)

// Process the numbers
let (total, evenNumbers, oddNumbers, squaredNumbers) = processNumbers numbers

// Print results
printfn "Original numbers: %A" numbers
printfn "Sum of all numbers: %d" total
printfn "Even numbers: %A" evenNumbers
printfn "Odd numbers: %A" oddNumbers
printfn "Squared numbers: %A" squaredNumbers

// Additional processing: Calculate average
let average = (float (List.sum numbers)) / (float (List.length numbers))
printfn "Average: %.2f" average