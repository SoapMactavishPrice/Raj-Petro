public class ProductTriggerHandler {
    
   public static void DuplicateProduct(List<Product2> listProduct){
    Map<String, Product2 > Product2Map =  new Map<String, Product2 >();

        Set<String> productCode= new Set<String>();
        for(Product2 productVar : listProduct){
            productCode.add(productVar.ProductCode);
        }
        List<Product2> duplicateProducts = [SELECT Id,Name,ProductCode
                                             FROM Product2 
                                             WHERE ProductCode IN :productCode ]; 
        
        for(Product2 p : listProduct){ // Use Trigger.new records
            for(Product2 prodInList : duplicateProducts){
            if(p.productCode == prodInList.productCode){
                p.ProductCode.addError('Duplicate Product Found Cannot Be Inserted!!!!');
            }
         }
        }
    }
}