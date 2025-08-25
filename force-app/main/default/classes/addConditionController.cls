public with sharing class addConditionController {
    public addConditionController() {

    }

    @AuraEnabled
    public static List<OpportunityLineItem> getEnquiryLine(String oppId){
        try {
            return [select id,name,opportunityId,opportunity.Name,ProductCode,Product2Id,Product2.Name,Description,UnitPrice,Quantity,Subtotal,Sales_UOM__c,Discount,TotalPrice,CurrencyIsoCode,Sales_UOM__r.Name  from OpportunityLineItem where OpportunityId=:oppId ];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    @AuraEnabled
    public static List<Enquiry_Condition__c> getEnquiryCondition(String enqId,String rId){
        try {
            List<Condition__c> cList=new List<Condition__c>();
            Map<Integer,Enquiry_Condition__c> cMap=new Map<Integer,Enquiry_Condition__c>();
            List<Enquiry_Condition__c> opCondition =new List<Enquiry_Condition__c>();
            OpportunityLineItem opProduct=[select id,name,Quantity,UnitPrice,
            opportunity.Exchange_Rate__c,opportunity.CurrencyIsoCode from OpportunityLineItem where id=:rId];

            opCondition=[select id,Name,Enquiry_Product__c,Enquiry__c,Step_No__c,Calculation_Type__c,Condition_Type__c,From_Step_No__c,To_Step_No__c,PlusMinus__c,Quantity__c,Exchange_Rate__c,Document_Amount__c,Is_SubTotal_Column__c,Manual_Entry__c,Amount__c,Input__c,CurrencyIsoCode from Enquiry_Condition__c where Enquiry__c=:enqId and Enquiry_Product__c=:rId];
            if(opCondition.size()>0)
            {
                for(Enquiry_Condition__c c:opCondition)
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
            cList=[select id,name,Calculation_Type__c,Condition_Type__c,Condition_code__c,Condition_Desc__c,Document_Type__c,From_No__c,Plus_Minus__c,Step_No__c,To_No__c,Manual_Entry__c,Is_SubTotal_Column__c from Condition__c where Condition_code__r.Active__c=true AND isExport__c=true order by Step_No__c asc];
            
            for(Condition__c c:cList)
            {
                Enquiry_Condition__c ec=new Enquiry_Condition__c();
                ec.Enquiry_Product__c=rId;
                ec.Enquiry__c=enqId;
                ec.Step_No__c=c.Step_No__c;
                ec.Calculation_Type__c=c.Calculation_Type__c;
                ec.Condition_Type__c=c.Condition_Type__c;
                ec.name=c.Condition_Desc__c;
                ec.From_Step_No__c=c.From_No__c;
                ec.To_Step_No__c=c.To_No__c;
                ec.PlusMinus__c=c.Plus_Minus__c;
                cMap.put(Integer.valueOf(ec.Step_No__c),ec);
                ec.Quantity__c=opProduct.Quantity;
                ec.Exchange_Rate__c=opProduct.opportunity.Exchange_Rate__c;
                ec.Document_Amount__c=0;
                ec.Is_SubTotal_Column__c=c.Is_SubTotal_Column__c;
                ec.CurrencyIsoCode=opProduct.opportunity.CurrencyIsoCode;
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
            opCondition[0].Amount__c=((opProduct.UnitPrice*opProduct.Quantity)/opProduct.opportunity.Exchange_Rate__c).setscale(2);
            //opCondition[clist.size()-1].Document_Amount__c=opProduct.UnitPrice*opProduct.Quantity;
            //opCondition[clist.size()-1].Amount__c=((opProduct.UnitPrice*opProduct.Quantity)/opProduct.opportunity.Exchange_Rate__c).setscale(2);

        }
            return opCondition;
       } catch (Exception e) {
        throw new AuraHandledException(e.getMessage());
     }
    }
    @AuraEnabled
    public static string saveEnquiryCondition(String enqData){
        Map<String,Object> mp=new Map<String,Object>();
        try {

            List<Object> enqConditionListdata = (List<Object>) JSON.deserializeUntyped(enqData);
            System.debug('enqConditionListdata'+enqConditionListdata);
            List<Enquiry_Condition__c> conList=new List<Enquiry_Condition__c>();
            Object lastRec=enqConditionListdata.get(enqConditionListdata.size()-1);
            double discount=0;
            for (Object enqCondiline : enqConditionListdata) {
                Map<String, Object> mapdata = (Map<String, Object>)enqCondiline;
                Enquiry_Condition__c enqCon=new Enquiry_Condition__c();
                enqCon.Id=String.valueOf(mapdata.get('Id'));
                enqCon.Enquiry_Product__c=String.valueOf(mapdata.get('Enquiry_Product__c'));
                enqCon.Enquiry__c=String.valueOf(mapdata.get('Enquiry__c'));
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
                OpportunityLineItem opProduct=[select id,TotalPrice,Discount__c,name,Quantity,UnitPrice,opportunity.Exchange_Rate__c,opportunity.CurrencyIsoCode from OpportunityLineItem where id=:String.valueOf(mapdata.get('Enquiry_Product__c'))];
                //opProduct.TotalPrice=Double.valueOf(mapdata.get('Document_Amount__c'));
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