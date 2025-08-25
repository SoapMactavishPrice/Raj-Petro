trigger OrderTrigger on Order (before insert, after insert, after update) {

    if(Trigger.isAfter && Trigger.isinsert) {
        OrderTriggerHandler.CopyChehklist(Trigger.new);
    }

    if(Trigger.isBefore && Trigger.isInsert) {
        OrderTriggerHandler.getSalesExecutiveForExport(Trigger.New);
    }


    if(Trigger.isAfter && Trigger.isUpdate ) {
        Set<String> odLid=new Set<String>();
        Set<String> odLid_L3=new Set<String>();
        for(Order od:Trigger.new) {
            Map<Id,Order> newMap=Trigger.newMap;
            Map<Id,Order> oldMap=Trigger.oldMap;
            System.debug('newMap.get(od.Id).Level_2__c '+newMap.get(od.Id).Level_2__c);
            System.debug('oldMap.get(od.Id).Level_2__c '+oldMap.get(od.Id).Level_2__c);
            if(newMap.get(od.Id).Level_2__c !=oldMap.get(od.Id).Level_2__c) {
                if(newMap.get(od.Id).Level_2__c) {
                    odLid.add(od.Id);
                }
            }
            if(newMap.get(od.Id).Level_3__c !=oldMap.get(od.Id).Level_3__c ) {
                if(newMap.get(od.Id).Level_3__c) {
                    odLid_L3.add(od.Id);
                }
            }
        }
        if(odLid.size()>0) {
            IntegrationHandler.APIcalloutSalesOrder_v1(odLid);
            Order ordList=[Select Id,SAP_Doc_no__c,Account.SAP_Customer_Code__c FROM Order WHERE Id IN :odLid LIMIT 1] ;
            IntegrationHandler.APIcalloutCreditStatus(ordList.Account.SAP_Customer_Code__c, ordList.Id,ordList.SAP_Doc_no__c);
               
        }
        if(odLid_L3.size()>0) {
            IntegrationHandler.APIcalloutSalesOrderCreditRelease(odLid_L3);
        }

    }

}