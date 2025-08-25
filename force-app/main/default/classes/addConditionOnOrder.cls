public with sharing class addConditionOnOrder {
    public addConditionOnOrder() {

    }

    @AuraEnabled
    public static List<OrderItem> getOrderLine(String qId){
        try {
            return [select id,OrderId,Order.Name,Product2Id,Product2.Name,Description,UnitPrice,Quantity,Sales_UOM__c,TotalPrice,CurrencyIsoCode,Sales_UOM__r.Name  from OrderItem where orderId=:qId ];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    @AuraEnabled
    public static List<Order_Condition__c> getOrderCondition(String qId,String rId){
        try {
            List<Condition__c> cList=new List<Condition__c>();
            Map<Integer,Order_Condition__c> cMap=new Map<Integer,Order_Condition__c>();
            List<Order_Condition__c> opCondition =new List<Order_Condition__c>();
            OrderItem opProduct=[select id,order.RecordType.Name,Quantity,UnitPrice,order.Exchange_Rate__c,order.CurrencyIsoCode from OrderItem where id=:rId];

            opCondition=[select id,Name,Order_Product__c,Order__c,Step_No__c,Condition_Type__c,Calculation_Type__c,From_Step_No__c,To_Step_No__c,PlusMinus__c,Quantity__c,Exchange_Rate__c,Document_Amount__c,Is_SubTotal_Column__c,Manual_Entry__c,Amount__c,Input__c,CurrencyIsoCode from Order_Condition__c where order__c=:qId and Order_Product__c=:rId];
            if(opCondition.size()>0) 
            {
                for(Order_Condition__c c:opCondition)
                {
                 if(c.Manual_Entry__c)
                    {
                        c.Manual_Entry__c	=false;
                    }
                    else{
                        c.Manual_Entry__c	=true;
                    }
                }
            }else {
             if(opProduct.order.RecordType.Name =='Export'){
                    cList=[select id,name,Condition_Type__c,Calculation_Type__c,Condition_code__c,Condition_Desc__c,Document_Type__c,From_No__c,Plus_Minus__c,Step_No__c,To_No__c,Manual_Entry__c,Is_SubTotal_Column__c from Condition__c where Condition_code__r.Active__c=true AND isExport__c=true order by Step_No__c asc];
                }else{
                    cList=[select id,name,Condition_Type__c,Calculation_Type__c,Condition_code__c,Condition_Desc__c,Document_Type__c,From_No__c,Plus_Minus__c,Step_No__c,To_No__c,Manual_Entry__c,Is_SubTotal_Column__c from Condition__c where Condition_code__r.Active__c=true AND isExport__c=false  order by Step_No__c asc];
                }
            
            for(Condition__c c:cList)
            {
                Order_Condition__c ec=new Order_Condition__c();
                ec.order_Product__c=rId;
                ec.order__c=qId;
                ec.Step_No__c=c.Step_No__c;
                ec.Condition_Type__c=c.Condition_Type__c;
                ec.Calculation_Type__c=c.Calculation_Type__c;
                ec.name=c.Condition_Desc__c;
                ec.From_Step_No__c=c.From_No__c;
                ec.To_Step_No__c=c.To_No__c;
                ec.PlusMinus__c=c.Plus_Minus__c;
                cMap.put(Integer.valueOf(ec.Step_No__c),ec);
                ec.Quantity__c=opProduct.Quantity;
                ec.Exchange_Rate__c=opProduct.order.Exchange_Rate__c;
                ec.Document_Amount__c=0;
                ec.Is_SubTotal_Column__c=c.Is_SubTotal_Column__c;
                ec.CurrencyIsoCode=opProduct.order.CurrencyIsoCode;
                ec.Input__c=0;
                if(c.Manual_Entry__c)
                    {ec.Manual_Entry__c	=false;
                    }
                else {
                    ec.Manual_Entry__c	=true;
                }
                
                opCondition.add(ec);

            }
            opCondition[0].Document_Amount__c=opProduct.UnitPrice*opProduct.Quantity;
            opCondition[0].Amount__c=((opProduct.UnitPrice*opProduct.Quantity)/opProduct.Order.Exchange_Rate__c).setscale(2);
            //opCondition[clist.size()-1].Document_Amount__c=opProduct.UnitPrice*opProduct.Quantity;
            //opCondition[clist.size()-1].Amount__c=((opProduct.UnitPrice*opProduct.Quantity)/opProduct.Order.Exchange_Rate__c).setscale(2);

        }
            return opCondition;
       } catch (Exception e) {
        throw new AuraHandledException(e.getMessage());
     }
    }
    @AuraEnabled
    public static string saveOrderCondition(String enqData){
        Map<String,Object> mp=new Map<String,Object>();
        try {

            List<Object> enqConditionListdata = (List<Object>) JSON.deserializeUntyped(enqData);
            System.debug('enqConditionListdata'+enqConditionListdata);
            List<Order_Condition__c> conList=new List<Order_Condition__c>();
            Object lastRec=enqConditionListdata.get(enqConditionListdata.size()-1);
            double discount=0;
            Set<String> od=new Set<String>();
             for (Object enqCondiline : enqConditionListdata) {
                 Map<String, Object> mapdata = (Map<String, Object>)enqCondiline;
                 od.add(String.valueOf(mapdata.get('Order__c')));
             }
             List<Order_Condition__c> odlIst=[SELECT id,Order__c,Order_Product__c FROM Order_Condition__c WHERE Order__c IN:od];
             Map<String,String> odmap=new Map<String,String>();
             for(Order_Condition__c odp:  odlIst){
                 odmap.put(odp.Order__c+''+odp.Order_Product__c,odp.Id);
             }
            for (Object enqCondiline : enqConditionListdata) {
                Map<String, Object> mapdata = (Map<String, Object>)enqCondiline;
                Order_Condition__c enqCon=new Order_Condition__c();
                enqCon.Id=String.valueOf(mapdata.get('Id'));
                enqCon.Order_Product__c=String.valueOf(mapdata.get('Order_Product__c'));
                System.debug('==> '+odmap.get(String.valueOf(mapdata.get('Order__c'))+''+String.valueOf(mapdata.get('Order_Product__c'))));
                if(odmap.get(String.valueOf(mapdata.get('Order__c'))+''+String.valueOf(mapdata.get('Order_Product__c')))==null ){
                    enqCon.Order__c=String.valueOf(mapdata.get('Order__c'));
                }
               // enqCon.Order__c=String.valueOf(mapdata.get('Order__c'));
                enqCon.Step_No__c=Integer.valueOf(mapdata.get('Step_No__c'));
                enqCon.Calculation_Type__c=String.ValueOf(mapdata.get('Calculation_Type__c'));
                enqCon.Condition_Type__c=String.ValueOf(mapdata.get('Condition_Type__c'));
                enqCon.name=String.ValueOf(mapdata.get('Name'));
                enqCon.From_Step_No__c=Integer.valueOf(mapdata.get('From_Step_No__c'));
                enqCon.To_Step_No__c=Integer.valueOf(mapdata.get('To_Step_No__c'));
                enqCon.PlusMinus__c=Integer.valueOf(mapdata.get('PlusMinus__c'));
                enqCon.Quantity__c=Integer.valueOf(mapdata.get('Quantity__c'));
                enqCon.Exchange_Rate__c=Double.valueOf(mapdata.get('Exchange_Rate__c'));
                enqCon.Document_Amount__c=Double.valueOf(mapdata.get('Document_Amount__c'));
                enqCon.Amount__c=Double.valueOf(mapdata.get('Amount__c'));
                enqCon.Is_SubTotal_Column__c=boolean.valueOf(mapdata.get('Is_SubTotal_Column__c'));
                enqCon.Input__c=Double.valueOf(mapdata.get('Input__c'));
                if(enqCon.name.contains('Discount'))
                	discount=discount+enqCon.Document_Amount__c;
                enqCon.CurrencyIsoCode=String.valueOf(mapdata.get('CurrencyIsoCode'));
                if(boolean.valueOf(mapdata.get('Manual_Entry__c')))
                    {
                        enqCon.Manual_Entry__c	=false;
                    }
                else { 
                    enqCon.Manual_Entry__c	=true;
                }
                conList.add(enqCon);
                
            }
            if(conList.size()>0)
               {
                upsert conList;
                Map<String, Object> mapdata = (Map<String, Object>)lastRec;
                OrderItem opProduct=[select id,Discount__c,Quantity,UnitPrice,Order.Exchange_Rate__c,Order.CurrencyIsoCode from OrderItem where id=:String.valueOf(mapdata.get('Order_Product__c'))];
               // opProduct.Total_Amount__c=Double.valueOf(mapdata.get('Document_Amount__c'));
                opProduct.Discount__c=discount;
                update opProduct;
               } 

            mp.put('status', true); 
            mp.put('msg','Conditions created Successfully.');
           
        } catch (Exception e) {
            mp.put('status', false); 
             mp.put('msg',e.getMessage());
            throw new AuraHandledException(e.getMessage());
        }
        return JSON.serialize(mp);
    }
}