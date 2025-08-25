trigger AddressInformationTrigger on Address_Information__c (after insert,before update) {
    
    if(Trigger.isBefore){
        if(Trigger.isUpdate){
            //ProductTriggerHandler.DuplicateProduct(Trigger.new);
        }
        
        
              
    }
    
     if(Trigger.isAfter){
        if(Trigger.isInsert){
            //ProductTriggerHandler.DuplicateProduct(Trigger.new);
        }
              
    }


}