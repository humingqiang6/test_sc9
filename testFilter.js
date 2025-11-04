// Import the function from the other file
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Test the function with a sample array
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];

console.log("Original array:", numbers);

// Call the function to filter even numbers and save them
const savedFilePath = filterAndSaveEvenNumbers(numbers);

console.log("File saved at:", savedFilePath);