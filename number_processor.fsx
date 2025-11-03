open System
open System.IO

// Function to process a list of numbers (example: square each number and filter even results)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even results
    |> List.sort  // Sort the results

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [|1..10|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)])
        |> System.String
    sprintf "%s%s" randomString extension

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let processedNumbers = processNumbers numbers

// Generate random filename and save results
let fileName = generateRandomFileName ".txt"
let content = sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers

File.WriteAllText(fileName, content)

printfn "Processed numbers saved to file: %s" fileName
printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers