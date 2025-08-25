public class OpportunityProductTriggerHandler {

    
    public void addConditions(List<OpportunityLineItem> opLine)
    {
        List<Enquiry_Condition__c> opCondition=new list<Enquiry_Condition__c>();
        try
        {
        ConditionsUtility cu=new ConditionsUtility();
        opCondition=cu.getConditions(opLine);
        upsert opCondition;
        }
        catch(exception e)
        {
            
        }
        
    }
}