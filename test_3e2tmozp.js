const { calculateSum } = require('./calculateSum');

describe('calculateSum Function', function() {
    it('should return the sum of two positive numbers', function() {
        const result = calculateSum(2, 3);
        expect(result).to.equal(5);
    });

    it('should return the sum of two negative numbers', function() {
        const result = calculateSum(-2, -3);
        expect(result).to.equal(-5);
    });

    it('should return the sum of a positive and negative number', function() {
        const result = calculateSum(5, -3);
        expect(result).to.equal(2);
    });

    it('should return zero when both inputs are zero', function() {
        const result = calculateSum(0, 0);
        expect(result).to.equal(0);
    });

    it('should handle decimal numbers correctly', function() {
        const result = calculateSum(2.5, 3.7);
        expect(result).to.equal(6.2);
    });
});