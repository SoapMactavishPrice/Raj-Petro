@isTest
public class NumberTOWordConvertion_Test {
	@isTest
    private static void testMethod1(){

        NumberTOWordConvertion numWordObject = new NumberTOWordConvertion();
        numWordObject.getNumberTOWordConvertion(1);
        numWordObject.getNumberTOWordConvertion(1.1);
        numWordObject.getNumberTOWordConvertion(1.11);
        numWordObject.getNumberTOWordConvertion(10);
        numWordObject.getNumberTOWordConvertion(10.00);
        numWordObject.getNumberTOWordConvertion(10.01);
        numWordObject.getNumberTOWordConvertion(10.11);
        numWordObject.getNumberTOWordConvertion(111);
        numWordObject.getNumberTOWordConvertion(111.00);
        numWordObject.getNumberTOWordConvertion(111.01);
        numWordObject.getNumberTOWordConvertion(111.11);
        numWordObject.getNumberTOWordConvertion(12345);
        numWordObject.getNumberTOWordConvertion(12345.00);
        numWordObject.getNumberTOWordConvertion(12345.01);
        numWordObject.getNumberTOWordConvertion(12345.11);
        numWordObject.getNumberTOWordConvertion(1);
        numWordObject.getNumberTOWordConvertion(12);
        numWordObject.getNumberTOWordConvertion(123);
        numWordObject.getNumberTOWordConvertion(1234);
        numWordObject.getNumberTOWordConvertion(12345);
        numWordObject.getNumberTOWordConvertion(123456);
        numWordObject.getNumberTOWordConvertion(1234567);
        numWordObject.getNumberTOWordConvertion(12345678);
        numWordObject.getNumberTOWordConvertion(123456789); 
        numWordObject.getNumberTOWordConvertion(1234567890);
        
    }
 
}