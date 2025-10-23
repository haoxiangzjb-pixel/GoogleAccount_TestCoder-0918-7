// F# program to process a list of numbers and save to a file with a random name

open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    let randomPart = 
        [1..8] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)]) 
        |> System.String.Concat
    sprintf "output_%s%s" randomPart extension

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = (float (List.sum numbers)) / (float (List.length numbers))
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let evenCount = List.filter (fun x -> x % 2 = 0) numbers |> List.length
    let oddCount = List.length numbers - evenCount
    
    (sum, average, max, min, squared, evenCount, oddCount)

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25]

let (sum, average, maxVal, minVal, squared, evenCount, oddCount) = processNumbers numbers

let outputContent = 
    sprintf "Original numbers: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared values: %A\nEven numbers count: %d\nOdd numbers count: %d\n" numbers sum average maxVal minVal squared evenCount oddCount

// Generate a random filename with .txt extension
let fileName = generateRandomFileName ".txt"

// Write the processed data to the file
File.WriteAllText(fileName, outputContent)

printfn "Processed numbers and saved to file: %s" fileName
printfn "%s" outputContent