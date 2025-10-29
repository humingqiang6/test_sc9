import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

public class TestCalculatorAdd_12345 {
    
    // Sample Calculator class for demonstration
    public static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
        
        // Test with zero
        assertEquals(7, calculator.add(7, 0), "7 + 0 should equal 7");
        assertEquals(4, calculator.add(0, 4), "0 + 4 should equal 4");
        
        // Test with negative numbers
        assertEquals(-1, calculator.add(-3, 2), "-3 + 2 should equal -1");
        assertEquals(-5, calculator.add(-2, -3), "-2 + -3 should equal -5");
        
        // Test with large numbers
        assertEquals(2000000000, calculator.add(1000000000, 1000000000), "Large numbers addition");
    }
}