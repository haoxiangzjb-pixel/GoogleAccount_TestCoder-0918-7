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
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const charactersLength = characters.length;
    
    for (let i = 0; i < 10; i++) {
        result += characters.charAt(Math.floor(Math.random() * charactersLength));
    }
    
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, outputDir = '/workspace') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFilename = generateRandomFilename('.json');
    const filePath = `${outputDir}/${randomFilename}`;
    
    const fs = require('fs');
    
    try {
        // Write the filtered even numbers to the file
        fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
        console.log(`Even numbers saved to file: ${filePath}`);
        return filePath;
    } catch (error) {
        console.error('Error saving file:', error);
        throw error;
    }
}

// Example usage:
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('Original array:', sampleArray);
console.log('Filtered even numbers:', filterEvenNumbers(sampleArray));

// Save to file
const savedFilePath = saveEvenNumbersToFile(sampleArray);
console.log('File saved at:', savedFilePath);

// Export functions for use in other modules
module.exports = {
    filterEvenNumbers,
    saveEvenNumbersToFile,
    generateRandomFilename
};