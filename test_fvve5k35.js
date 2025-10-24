const { expect } = require('chai');
const { addNumbers, multiplyNumbers } = require('./mathUtils');

describe('Math Utility Functions', function() {
    describe('addNumbers function', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(5, 3);
            expect(result).to.equal(8);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-5, -3);
            expect(result).to.equal(-8);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(10, -3);
            expect(result).to.equal(7);
        });

        it('should throw an error when first argument is not a number', function() {
            expect(() => addNumbers('5', 3)).to.throw('Both arguments must be numbers');
        });

        it('should throw an error when second argument is not a number', function() {
            expect(() => addNumbers(5, '3')).to.throw('Both arguments must be numbers');
        });

        it('should handle decimal numbers correctly', function() {
            const result = addNumbers(3.5, 2.7);
            expect(result).to.be.closeTo(6.2, 0.001);
        });
    });

    describe('multiplyNumbers function', function() {
        it('should multiply two positive numbers correctly', function() {
            const result = multiplyNumbers(5, 3);
            expect(result).to.equal(15);
        });

        it('should multiply two negative numbers correctly', function() {
            const result = multiplyNumbers(-5, -3);
            expect(result).to.equal(15);
        });

        it('should multiply a positive and negative number correctly', function() {
            const result = multiplyNumbers(10, -3);
            expect(result).to.equal(-30);
        });

        it('should throw an error when first argument is not a number', function() {
            expect(() => multiplyNumbers('5', 3)).to.throw('Both arguments must be numbers');
        });

        it('should throw an error when second argument is not a number', function() {
            expect(() => multiplyNumbers(5, '3')).to.throw('Both arguments must be numbers');
        });

        it('should handle decimal numbers correctly', function() {
            const result = multiplyNumbers(2.5, 4);
            expect(result).to.equal(10);
        });
    });
});