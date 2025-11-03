// F# program to process a list of numbers and save to a file with a random name

open System
open System.IO

// Function to process the list of numbers
let processNumbers numbers =
    // Example processing: square each number and filter out even results
    numbers
    |> List.map (fun x -> x * x)
    |> List.filter (fun x -> x % 2 <> 0)  // Keep only odd squares

// Generate a random filename
let generateRandomFileName extension =
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let random = Random()
    let randomString = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomString extension

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let processedNumbers = processNumbers numbers

let fileName = generateRandomFileName ".txt"

// Save to file
File.WriteAllText(fileName, (sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers))

printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" fileName