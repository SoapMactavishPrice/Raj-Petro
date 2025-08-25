public class OrderTriggerHandler {

    public static void CopyChehklist(List<Order > opLine) {
        List<id> listIds = new List<id>();
        List<Checklist_Master__c> CMValueList = new List<Checklist_Master__c>();
        List<Order_Checklist__c> ECValueList = new List<Order_Checklist__c>();
        CMValueList = [SELECT id,name,Type__c,Active__c from Checklist_Master__c WHERE Active__c = True];
        Id directOrderRTId = Schema.SObjectType.Order.getRecordTypeInfosByName().get('Direct').getRecordTypeId();
        for(Order  opp: opLine) {
            if(opp.RecordTypeId == directOrderRTId) {
                listIds.Add(opp.id);
                for (Checklist_Master__c CMValue : CMValueList) {
                    Order_Checklist__c ec  =new Order_Checklist__c();
                    ec.Checklist_Master__c=CMValue.Id;
                    ec.Name= CMValue.name;
                    ec.Type__c= CMValue.Type__c;
                    ec.Active__c= CMValue.Active__c;
                    ec.Order__c = opp.id;
                    ECValueList.add(ec);
                }
            }
        }
        Insert ECValueList;
    }


    public static void getSalesExecutiveForExport(List<Order> newRecords) {
        Boolean isExport = false;
        Set<Id> accIds = new Set<Id>();
        Id exportOrderId = Schema.SObjectType.Order.getRecordTypeInfosByName().get('Export').getRecordTypeId();
        for(Order ord : newRecords) {
            if(ord.RecordTypeId == exportOrderId) {
                isExport = true;
                accIds.add(ord.AccountId);
            }
        }

        if(isExport) {
            Map<Id, Id> mapAccIdSalesExecutive = new Map<Id, Id>();
            for(Address_Information__c add : [SELECT Id, Account__c, Customer_Executive__c FROM Address_Information__c WHERE Address_Type__c = 'ZM' AND Account__c IN : accIds ORDER BY CreatedDate]) {
                mapAccIdSalesExecutive.put(add.Account__c, add.Customer_Executive__c);
            }

            for(Order ord : newRecords) {
                if(mapAccIdSalesExecutive.containsKey(ord.AccountId)) {
                    ord.Sales_Executive__c = mapAccIdSalesExecutive.get(ord.AccountId);
                }
            }
        }
    }

}