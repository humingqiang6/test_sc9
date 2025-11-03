public class SimpleTestRunner {
    public static void main(String[] args) {
        Calculator calculator = new Calculator();
        
        // Test 1: Positive numbers
        int result1 = calculator.add(2, 3);
        System.out.println("Test 1 - add(2, 3): " + result1 + " (Expected: 5) - " + 
                          (result1 == 5 ? "PASS" : "FAIL"));
        
        // Test 2: Negative numbers
        int result2 = calculator.add(-2, -3);
        System.out.println("Test 2 - add(-2, -3): " + result2 + " (Expected: -5) - " + 
                          (result2 == -5 ? "PASS" : "FAIL"));
        
        // Test 3: Positive and negative number
        int result3 = calculator.add(5, -3);
        System.out.println("Test 3 - add(5, -3): " + result3 + " (Expected: 2) - " + 
                          (result3 == 2 ? "PASS" : "FAIL"));
        
        // Test 4: Adding with zero
        int result4 = calculator.add(0, 5);
        System.out.println("Test 4 - add(0, 5): " + result4 + " (Expected: 5) - " + 
                          (result4 == 5 ? "PASS" : "FAIL"));
        
        // Test 5: Adding two zeros
        int result5 = calculator.add(0, 0);
        System.out.println("Test 5 - add(0, 0): " + result5 + " (Expected: 0) - " + 
                          (result5 == 0 ? "PASS" : "FAIL"));
        
        System.out.println("\nAll tests completed!");
    }
}