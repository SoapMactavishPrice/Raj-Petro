trigger duplicatecodeProduct on Product2  (before insert, before update) 
{
    
    Map<String, Product2 > Product2Map =  new Map<String, Product2 >();
    
    for (Product2 Product2Item: System.Trigger.new)
    {
        
        // We want to target those new Product2 with a Product Code and 
        // compare them with Product2 already in the system
        
        if ((Product2Item.ProductCode !=null) && (System.Trigger.isInsert || System.Trigger.isUpdate || (Product2Item.ProductCode !=  System.Trigger.oldMap.get(Product2Item.Id).ProductCode )))
        {
            
            //Firing error if we find a Product2 already with same Product Code 
            
            if (Product2Map.containsKey(Product2Item.ProductCode))
            {
                Product2Item.ProductCode.addError('Product Code already Exist.');
                //If not found, we add the lead to our leadMap
            }else{
                Product2Map.put(Product2Item.ProductCode, Product2Item);
            }
        }
    }
    //We query our Product2 and use the ProductCode as the 
    // reference. If found on our map, throw an error 
    for (Product2 Product2LiIt: [SELECT ProductCode FROM Product2 WHERE ProductCode IN :Product2Map.KeySet()])
    {
        
        Product2 newProduct2 = Product2Map.get(Product2LiIt.ProductCode);
        
        // Error needs to be on the field that is causing it, in this case,
        // the ProductCode  field 
        
        newProduct2.ProductCode.addError('Duplicate record found,Product Code already Exist.');
    }
}