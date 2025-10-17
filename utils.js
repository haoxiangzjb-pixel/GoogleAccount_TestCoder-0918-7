/**
 * A simple utility function to add two numbers
 * @param {number} a - First number
 * @param {number} b - Second number
 * @returns {number} Sum of a and b
 */
function addNumbers(a, b) {
    if (typeof a !== 'number' || typeof b !== 'number') {
        throw new Error('Both arguments must be numbers');
    }
    return a + b;
}

/**
 * A function that returns the length of a string
 * @param {string} str - Input string
 * @returns {number} Length of the string
 */
function getStringLength(str) {
    if (typeof str !== 'string') {
        throw new Error('Input must be a string');
    }
    return str.length;
}

module.exports = {
    addNumbers,
    getStringLength
};