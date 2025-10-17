const { expect } = require('chai');
const { addNumbers, getStringLength } = require('./utils');

describe('Utility Functions Test Suite', function() {
    describe('addNumbers function', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should throw an error when first argument is not a number', function() {
            expect(() => addNumbers('2', 3)).to.throw('Both arguments must be numbers');
        });

        it('should throw an error when second argument is not a number', function() {
            expect(() => addNumbers(2, '3')).to.throw('Both arguments must be numbers');
        });

        it('should handle decimal numbers correctly', function() {
            const result = addNumbers(2.5, 3.7);
            expect(result).to.equal(6.2);
        });
    });

    describe('getStringLength function', function() {
        it('should return the correct length of a string', function() {
            const result = getStringLength('hello');
            expect(result).to.equal(5);
        });

        it('should return 0 for an empty string', function() {
            const result = getStringLength('');
            expect(result).to.equal(0);
        });

        it('should throw an error when input is not a string', function() {
            expect(() => getStringLength(123)).to.throw('Input must be a string');
        });

        it('should handle special characters correctly', function() {
            const result = getStringLength('hello world!');
            expect(result).to.equal(12);
        });
    });
});