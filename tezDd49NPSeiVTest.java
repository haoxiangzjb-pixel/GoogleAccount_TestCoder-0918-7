import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class tezDd49NPSeiVTest {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result);
        
        // Additional test cases
        assertEquals(0, calculator.add(0, 0));
        assertEquals(-1, calculator.add(-5, 4));
        assertEquals(100, calculator.add(50, 50));
    }
}
