// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        // Check if the element is a number and is even
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, fileExtension = '.json') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFilename = generateRandomFilename(fileExtension);
    
    // Using Node.js fs module to write the file
    const fs = require('fs');
    
    // Convert the array to JSON string
    const data = JSON.stringify(evenNumbers, null, 2);
    
    // Write the data to the randomly named file
    fs.writeFileSync(randomFilename, data);
    
    console.log(`Filtered even numbers saved to: ${randomFilename}`);
    console.log(`Even numbers: [${evenNumbers.join(', ')}]`);
    
    return randomFilename;
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
// saveEvenNumbersToFile(numbers);

module.exports = { filterEvenNumbers, saveEvenNumbersToFile, generateRandomFilename };