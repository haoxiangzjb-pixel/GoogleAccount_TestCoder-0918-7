// Demo file to test the filterEvenNumbers function
const { saveEvenNumbersToFile } = require('./filterEvenNumbers');

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20];
console.log('Original array:', numbers);

// Save even numbers to a randomly named file
const filename = saveEvenNumbersToFile(numbers);

console.log(`Data saved in file: ${filename}`);