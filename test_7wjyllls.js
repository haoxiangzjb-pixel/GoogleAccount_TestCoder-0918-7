const assert = require('assert');
const addNumbers = require('./addNumbers');

describe('addNumbers Function', function() {
    describe('Valid inputs', function() {
        it('should return the sum of two positive numbers', function() {
            const result = addNumbers(2, 3);
            assert.strictEqual(result, 5);
        });

        it('should return the sum of two negative numbers', function() {
            const result = addNumbers(-2, -3);
            assert.strictEqual(result, -5);
        });

        it('should return the sum of a positive and negative number', function() {
            const result = addNumbers(5, -3);
            assert.strictEqual(result, 2);
        });

        it('should handle decimal numbers correctly', function() {
            const result = addNumbers(2.5, 3.7);
            assert.strictEqual(result, 6.2);
        });
    });

    describe('Invalid inputs', function() {
        it('should throw an error when first argument is not a number', function() {
            assert.throws(() => addNumbers('a', 3), Error);
        });

        it('should throw an error when second argument is not a number', function() {
            assert.throws(() => addNumbers(2, 'b'), Error);
        });

        it('should throw an error when both arguments are not numbers', function() {
            assert.throws(() => addNumbers('a', 'b'), Error);
        });
    });
});