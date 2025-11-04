/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} [directory="/workspace"] - The directory to save the file in
 * @returns {string} - The path of the file where even numbers were saved
 */
function filterAndSaveEvenNumbers(array, directory = "/workspace") {
  // Filter even numbers from the array
  const evenNumbers = array.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;
  const filePath = `${directory}/${randomFileName}`;
  
  // Convert the even numbers array to a JSON string
  const jsonString = JSON.stringify(evenNumbers, null, 2);
  
  // Write the even numbers to the file
  const fs = require('fs');
  fs.writeFileSync(filePath, jsonString);
  
  console.log(`Even numbers [${evenNumbers.join(', ')}] have been saved to ${filePath}`);
  
  return filePath;
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// filterAndSaveEvenNumbers(numbers);

// Export the function for use in other files
module.exports = { filterAndSaveEvenNumbers };