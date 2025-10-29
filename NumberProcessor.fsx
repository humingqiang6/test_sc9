// F# program to process a list of numbers

open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = (List.sum numbers |> float) / (numbers |> List.length |> float)
    let max = List.max numbers
    let min = List.min numbers
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    let evenCount = List.length evenNumbers
    let oddCount = List.length numbers - evenCount
    
    (sum, average, max, min, evenCount, oddCount)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, avg, maxVal, minVal, evenCount, oddCount) = processNumbers numbers

// Display results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Maximum: %d" maxVal
printfn "Minimum: %d" minVal
printfn "Even numbers count: %d" evenCount
printfn "Odd numbers count: %d" oddCount

// Additional processing: square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Filter only even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
printfn "Even numbers: %A" evenNumbers