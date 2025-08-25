trigger OpportunityProductTrigger on OpportunityLineItem (before delete) {
    if(Trigger.isdelete)
    {
      OpportunityLineItemTriggerHandler.DeleteOpportunityRecord(Trigger.old);
    }
}