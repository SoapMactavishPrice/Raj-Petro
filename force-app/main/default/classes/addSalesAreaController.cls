public with sharing class addSalesAreaController {

    public addSalesAreaController() {

    }
/*
    @AuraEnabled(cacheable = false)
    public static String getCustomerSalesArea(String Id) {
        System.debug('current Enquiry Id -> ' + Id);

        List<Opportunity> oppList = [SELECT Id, AccountId, Amount FROM Opportunity WHERE Id = :Id AND AccountId != null];
        String msg = 'No Account is asscoiated with Enquiry';

        if(oppList.Size()>0){

            List < Customer_Sales_Area__c > listCustomerSalesArea = new List < Customer_Sales_Area__c > ();
            List < Map < String, Object >> maplistCsa = new List < Map < String, Object >> ();

            listCustomerSalesArea = [SELECT Id, Name, Account__c FROM Customer_Sales_Area__c WHERE Account__c =: oppList[0].AccountId ORDER BY Name];

            for (Customer_Sales_Area__c s: listCustomerSalesArea) {
                Map < String, Object > mapProg = new Map < String, Object > ();
                mapProg.put('label', s.Name);
                mapProg.put('value', s.Id);
                maplistCsa.add(mapProg);
            }
            System.debug('Map CustomerSalesArea ** ' + maplistCsa);
            return JSON.serialize(maplistCsa);
        }else{
            return msg;
        }

    }

    @AuraEnabled(cacheable = false)
    public static String getCustomerSalesLineList(String Id, String customerSalesAreaValue) {

        List < Customer_Sales_Area_Line_Item__c > csaLineList = new List < Customer_Sales_Area_Line_Item__c > ();
        List < Map < String, Object >> mapCsaLineList = new List < Map < String, Object >> ();

        system.debug('Opportunity------' + Id);
        System.debug('customerSalesAreaValue :>>>' +customerSalesAreaValue);
   
        csaLineList = [SELECT Id, Name, Customer_Sales_Area__c, Customer_Sales_Area__r.Name, Sales_Organisation__c, Account__c, 
                      Account__r.Name, Distribution_Channel__c, Division__c FROM Customer_Sales_Area_Line_Item__c
                      WHERE Customer_Sales_Area__c = :customerSalesAreaValue ORDER by Name ];
                                     
        System.debug('csaLineList>>>>>:'+csaLineList);

        for (Customer_Sales_Area_Line_Item__c s: csaLineList) {
            Map < String, Object > mapVar = new Map < String, Object > ();
            mapVar.put('Id', s.Id);
            mapVar.put('Name', s.Name);
            mapVar.put('Customer_Sales_Area_c', s.Customer_Sales_Area__c);
            mapVar.put('Account_c', s.Account__c);
            mapVar.put('AccountName', s.Account__r.Name);
            mapVar.put('Sales_Organization_c', s.Sales_Organisation__c);
            mapVar.put('Distribution_Channel_c', s.Distribution_Channel__c);
            mapVar.put('Division_c', s.Division__c);
            mapCsaLineList.add(mapVar);
        }

        return JSON.serialize(mapCsaLineList);

    }

    @AuraEnabled(cacheable = false)
    public static Boolean save(String json, String Id, String customerSalesAreaValue){

        system.debug('INSIDE SAVE************');

        System.debug('json data -> ' + json);
        system.debug('Opportunity ------' + Id);
        system.debug('customerSalesAreaValue --> ' + customerSalesAreaValue);
    
        List < Enquiry_Sales_Area_Line_Item__c > enquirySalesAreaLineList = new List < Enquiry_Sales_Area_Line_Item__c > ();

        List<Opportunity> oppList = [SELECT Id, AccountId, Amount FROM Opportunity WHERE Id = :Id AND AccountId != null];

        List <CustomerSalesAreaLineList > vList = parseJsonData(json);
        system.debug('vList------------' + vList);

        for(Opportunity opp : oppList){

            for (CustomerSalesAreaLineList v: vList) {
                Enquiry_Sales_Area_Line_Item__c esa = new Enquiry_Sales_Area_Line_Item__c();
                system.debug('v.id------------' + v.id);
                esa.Customer_Sales_Area_Line_Item__c = v.id;
                esa.Opportunity__c= opp.Id;
                enquirySalesAreaLineList.add(esa);
            }
        }
            
        INSERT enquirySalesAreaLineList;

        return true;   
    }

    public static List < CustomerSalesAreaLineList > parseJsonData(String json) {
        return (List < CustomerSalesAreaLineList > ) System.JSON.deserialize(json, List < CustomerSalesAreaLineList > .class);
    }
    public class CustomerSalesAreaLineList {
        public String Id;
        public String Name;
        public String Customer_Sales_Area_c;
        public String Account_c;
        public String AccountName;
        public String Sales_Organization_c;
        public String Distribution_Channel_c;
        public String Division_c;
    } */

}