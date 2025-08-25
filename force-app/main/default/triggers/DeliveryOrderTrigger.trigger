trigger DeliveryOrderTrigger on Delivery_Order__c (after insert,after update) {
    Map<String,Decimal> mpQty=new Map<String,Decimal>();
    for(Delivery_Order__c row:Trigger.new){
        if(mpQty.containsKey(row.Sales_Order_Line_Item_No__c)){
            Decimal qty=mpQty.get(row.Sales_Order_Line_Item_No__c);
            qty=qty+row.Delivery_Quantity__c;
            mpQty.put(row.Sales_Order_Line_Item_No__c,qty);
        }else{
             mpQty.put(row.Sales_Order_Line_Item_No__c,row.Delivery_Quantity__c);
        }
       
    }
    if(mpQty.keySet().size()>0){
        List<OrderItem> oiList =[SELECT Id,Delivery_Quantity__c FROM OrderItem WHERE Id IN:mpQty.keySet()];
        for(OrderItem oi:oiList){
            if(mpQty.get(oi.Id)!=null){
                oi.Delivery_Quantity__c=mpQty.get(oi.Id);
            }
        }
        UPDATE oiList;
    }

}