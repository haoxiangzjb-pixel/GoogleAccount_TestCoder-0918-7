import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest_98765 {
    
    // Simple Calculator class for demonstration
    static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }
    
    @Test
    public void testAddMethod() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-4, 3), "-4 + 3 should equal -1");
        
        // Test with zero
        assertEquals(7, calculator.add(7, 0), "7 + 0 should equal 7");
        assertEquals(-3, calculator.add(0, -3), "0 + (-3) should equal -3");
        
        // Test two zeros
        assertEquals(0, calculator.add(0, 0), "0 + 0 should equal 0");
    }
}