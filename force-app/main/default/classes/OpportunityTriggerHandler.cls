public class OpportunityTriggerHandler {
    
        public static void CopyChehklist(List<Opportunity > opLine){
        List<id> listIds = new List<id>(); 
        List<Checklist_Master__c> CMValueList = new List<Checklist_Master__c>();
        List<Enquiry_Checklist__c> ECValueList = new List<Enquiry_Checklist__c>();
        CMValueList = [SELECT id,name,Type__c,Active__c from Checklist_Master__c WHERE Active__c = True];
        for(Opportunity  opp: opLine){
            listIds.Add(opp.id);
            for (Checklist_Master__c CMValue : CMValueList) {
            Enquiry_Checklist__c ec  =new Enquiry_Checklist__c();
            ec.Checklist_Master__c=CMValue.Id;
            ec.Name= CMValue.name;
            ec.Type__c= CMValue.Type__c;
            ec.Active__c= CMValue.Active__c;
            ec.Enquiry__c = opp.id;
            ECValueList.add(ec);
        }
        }
        Insert ECValueList;
    }
}