import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class TestCalculatorAddMethod_78945 {
    
    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals("2 + 3 should equal 5", 5, result);
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-2, -3);
        assertEquals("-2 + (-3) should equal -5", -5, result);
    }
    
    @Test
    public void testAddPositiveAndNegativeNumber() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, -3);
        assertEquals("5 + (-3) should equal 2", 2, result);
    }
    
    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 5);
        assertEquals("0 + 5 should equal 5", 5, result);
    }
    
    @Test
    public void testAddTwoZeros() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 0);
        assertEquals("0 + 0 should equal 0", 0, result);
    }
}