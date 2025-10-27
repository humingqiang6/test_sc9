open System
open System.IO

// Function to process a list of numbers (example: square each number and filter even numbers)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even results

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Generate a random file name
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(10000, 99999))

// Save the processed numbers to the file
File.WriteAllText(randomFileName, (String.concat "\n" (List.map string processedNumbers)))

printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" randomFileName