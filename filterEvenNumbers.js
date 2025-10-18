// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const length = 10; // Length of random string
    
    for (let i = 0; i < length; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    
    return result + extension;
}

// Function to save array to a randomly named file
function saveFilteredEvensToFile(inputArray, callback) {
    const filteredEvens = filterEvenNumbers(inputArray);
    const randomFilename = generateRandomFilename('.json'); // Using .json to store array data
    
    // Convert to JSON string
    const dataToSave = JSON.stringify(filteredEvens, null, 2);
    
    // Write to file using Node.js fs module
    const fs = require('fs');
    const path = require('path');
    
    const filepath = path.join('/workspace', randomFilename);
    
    fs.writeFile(filepath, dataToSave, (err) => {
        if (err) {
            console.error('Error writing file:', err);
            if (callback) callback(err, null);
        } else {
            console.log(`Filtered even numbers saved to: ${filepath}`);
            if (callback) callback(null, { filename: randomFilename, filepath, data: filteredEvens });
        }
    });
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('Original array:', numbers);
console.log('Even numbers:', filterEvenNumbers(numbers));

// Save to random file
saveFilteredEvensToFile(numbers, (err, result) => {
    if (err) {
        console.error('Failed to save file:', err);
    } else {
        console.log('Successfully saved to:', result.filename);
    }
});

// Export functions for use in other modules
module.exports = {
    filterEvenNumbers,
    generateRandomFilename,
    saveFilteredEvensToFile
};