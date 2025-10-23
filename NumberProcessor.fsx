open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Example: square each number
    |> List.filter (fun x -> x > 10) // Example: keep only numbers greater than 10
    |> List.sort

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [| 1..10 |]
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" randomString extension

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Save the processed numbers to the file
let content = 
    processedNumbers
    |> List.map string
    |> String.concat ", "

File.WriteAllText(fileName, content)

printfn "Processed numbers: %A" processedNumbers
printfn "Saved to file: %s" fileName