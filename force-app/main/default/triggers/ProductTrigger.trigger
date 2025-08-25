trigger ProductTrigger on Product2 (before insert) {
    if(Trigger.isBefore){
        if(Trigger.isInsert){
            ProductTriggerHandler.DuplicateProduct(Trigger.new);
        }
              
    }
}