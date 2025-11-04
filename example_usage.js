// Import the function
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

console.log("=== JavaScript Function to Filter Even Numbers and Save to Random File ===\n");

// Example 1: Basic usage
console.log("Example 1: Basic usage");
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
console.log("Input array:", numbers1);
const file1 = filterAndSaveEvenNumbers(numbers1);
console.log("Saved to:", file1);
console.log();

// Example 2: Array with negative numbers
console.log("Example 2: Array with negative numbers");
const numbers2 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
console.log("Input array:", numbers2);
const file2 = filterAndSaveEvenNumbers(numbers2);
console.log("Saved to:", file2);
console.log();

// Example 3: Array with no even numbers
console.log("Example 3: Array with no even numbers");
const numbers3 = [1, 3, 5, 7, 9];
console.log("Input array:", numbers3);
const file3 = filterAndSaveEvenNumbers(numbers3);
console.log("Saved to:", file3);
console.log();

// Example 4: Array with only even numbers
console.log("Example 4: Array with only even numbers");
const numbers4 = [2, 4, 6, 8, 10];
console.log("Input array:", numbers4);
const file4 = filterAndSaveEvenNumbers(numbers4);
console.log("Saved to:", file4);
console.log();

console.log("All examples completed successfully!");