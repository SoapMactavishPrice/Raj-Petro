trigger OrderChecklistTrigger on Order_Checklist__c (after insert, after update) {

    if(Trigger.isAfter && (Trigger.isInsert || Trigger.isUpdate)) {
        Set<Id> orderIds = new Set<Id>();
        for(Order_Checklist__c checklist : Trigger.New) {
            if(checklist.Name == 'CUSTOMER VEHICLE') {
                orderIds.add(checklist.Order__c);
            }
            if(checklist.Name == 'INSPECTION REQUIRED') {
                orderIds.add(checklist.Order__c);
            }
        }

        if(orderIds.size() > 0) {
            Map<Id, Order> orderMap = new Map<Id, Order>([SELECT Id, Inspection_Required__c, Customer_Raj_Petro_Vehical__c FROM Order WHERE Id IN :orderIds]);

            Map<Id, Order> orderListToUpdate = new Map<Id, Order>();
            for(Order_Checklist__c checklist : Trigger.New) {
                if(orderMap.containsKey(checklist.Order__c)) {
                    Order ord = orderMap.get(checklist.Order__c);

                    if(checklist.Name == 'CUSTOMER VEHICLE') {
                        if(checklist.Checked__c == true && (ord.Customer_Raj_Petro_Vehical__c == 'Raj Petro' || String.isBlank(ord.Customer_Raj_Petro_Vehical__c))) {
                            ord.Customer_Raj_Petro_Vehical__c = 'Customer';
                            orderListToUpdate.put(ord.Id, ord);
                        }
                        else if(checklist.Checked__c == false && (ord.Customer_Raj_Petro_Vehical__c == 'Customer' || String.isBlank(ord.Customer_Raj_Petro_Vehical__c))) {
                            ord.Customer_Raj_Petro_Vehical__c = 'Raj Petro';
                            orderListToUpdate.put(ord.Id, ord);
                        }
                    }
                    else if(checklist.Name == 'INSPECTION REQUIRED') {
                        if(checklist.Checked__c == true && ord.Inspection_Required__c == false) {
                            ord.Inspection_Required__c = true;
                            orderListToUpdate.put(ord.Id, ord);
                        }
                        else if(checklist.Checked__c == false && ord.Inspection_Required__c == true) {
                            ord.Inspection_Required__c = false;
                            orderListToUpdate.put(ord.Id, ord);
                        }
                    }
                }
            }

            if(orderListToUpdate.keySet().size() > 0) {
                update orderListToUpdate.values();
            }

        }
    }

}