trigger OpportunityTrigger on Opportunity (after insert) {

if(Trigger.isinsert)
    {
      OpportunityTriggerHandler.CopyChehklist(Trigger.new);
    }
}