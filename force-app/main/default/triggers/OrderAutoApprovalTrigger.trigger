trigger OrderAutoApprovalTrigger on Order (after insert, after update) {
  /*  List<Order> ordersWithLookups = [
        SELECT Id, SBU1__c, Level_1__c, Sales_Organisation__r.Name,Approval_Status__c,Level_2__c,SBU_6_Backend__c
        FROM Order
        WHERE Id IN :Trigger.newMap.keySet()
    ];

    OrderAutoApprovalHandler.autoSubmitAndApprove(ordersWithLookups);*/
}