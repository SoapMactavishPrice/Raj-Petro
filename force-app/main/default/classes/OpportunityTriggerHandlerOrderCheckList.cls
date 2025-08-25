public class OpportunityTriggerHandlerOrderCheckList {
    
    //This Code Not For Used
    
     /*public static void CopyChehklist(List<Order > opLine){
        List<id> listIds = new List<id>(); 
        List<Checklist_Master__c> CMValueList = new List<Checklist_Master__c>();
        List<Order_Checklist__c> ECValueList = new List<Order_Checklist__c>();
        CMValueList = [SELECT id,name,Type__c,Active__c from Checklist_Master__c WHERE Active__c = True];
        for(Order  opp: opLine){
            listIds.Add(opp.id);
            for (Checklist_Master__c CMValue : CMValueList) {
            Order_Checklist__c ec  =new Order_Checklist__c();
            ec.Name= CMValue.name;
            ec.Type__c= CMValue.Type__c;
            ec.Active__c= CMValue.Active__c;
            ec.Order__c = opp.id;
            ECValueList.add(ec);
        }
        }
        Insert ECValueList;
    }*/

}