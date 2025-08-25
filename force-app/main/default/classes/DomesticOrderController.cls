public with sharing class DomesticOrderController {
    public DomesticOrderController() {

    }

    @AuraEnabled
    public static Integer getEnquiryCount(){
        try {
            List<Opportunity> countOpp=new List<Opportunity>();
            countOpp=[SELECT Id FROM Opportunity LIMIT 50000];
            return countOpp.size();
            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static string getSalesOrganization() {
        try {

            List < Sales_Organisation__c > salesOrgList = new List < Sales_Organisation__c > ();
            List < Map < String, Object >> maplistSales = new List < Map < String, Object >> ();

            salesOrgList = [SELECT Id, Name, Sales_Org_Name__c FROM Sales_Organisation__c WHERE isExport__c=False AND Name='1000' ORDER BY Name ];

            // Map < String, Object > mapSales_none = new Map < String, Object > ();
            // mapSales_none.put('label', 'None');
            // mapSales_none.put('value', 'None');
            // maplistSales.add(mapSales_none);

            for (Sales_Organisation__c s: salesOrgList) {
                Map < String, Object > mapSales = new Map < String, Object > ();
                mapSales.put('label', s.Name+'-'+s.Sales_Org_Name__c);
                mapSales.put('value', s.Id);
                maplistSales.add(mapSales);
            }
            System.debug('maplistSales ** ' + maplistSales);
            return JSON.serialize(maplistSales);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    @AuraEnabled(cacheable=true)
    public static List<String> getPaymentTermsPicklistValues(String objectApiName, String fieldApiName) {
        List<String> picklistValues = new List<String>();

        try {
            // Get the SObject describe result for the specified object
            Schema.DescribeSObjectResult describeResult = Schema.getGlobalDescribe().get(objectApiName).getDescribe();

            // Get the picklist field describe result
            Schema.DescribeFieldResult fieldDescribe = describeResult.fields.getMap().get(fieldApiName).getDescribe();

            // Check if the field is a picklist
            //if (fieldDescribe.isPicklistField()) {
                // Get the picklist values
                List<Schema.PicklistEntry> picklistEntries = fieldDescribe.getPicklistValues();
                
                // Add picklist values to the list
                for (Schema.PicklistEntry entry : picklistEntries) {
                    picklistValues.add(entry.getValue());
                }
            //}
            System.debug('Picklist Values: ' + picklistValues);
        } catch (Exception e) {
            // Handle any exceptions
            System.debug('Error: ' + e.getMessage());
        }

        return picklistValues;
    }

    @AuraEnabled(cacheable=true)
    public static List<String> getIncoTermsPicklistValues(String objectApiName, String fieldApiName) {
        List<String> picklistValues = new List<String>();

        try {
            // Get the SObject describe result for the specified object
            Schema.DescribeSObjectResult describeResult = Schema.getGlobalDescribe().get(objectApiName).getDescribe();

            // Get the picklist field describe result
            Schema.DescribeFieldResult fieldDescribe = describeResult.fields.getMap().get(fieldApiName).getDescribe();

            // Check if the field is a picklist
            //if (fieldDescribe.isPicklistField()) {
                // Get the picklist values
                List<Schema.PicklistEntry> picklistEntries = fieldDescribe.getPicklistValues();
                
                // Add picklist values to the list
                for (Schema.PicklistEntry entry : picklistEntries) {
                    picklistValues.add(entry.getValue());
                }
            //}
            System.debug('Picklist Values: ' + picklistValues);
        } catch (Exception e) {
            // Handle any exceptions
            System.debug('Error: ' + e.getMessage());
        }

        return picklistValues;
    }

    @AuraEnabled(cacheable=true)
    public static List<String> getPicklistValues(String objectApiName, String fieldApiName) {
        List<String> picklistValues = new List<String>();

        try {
            // Get the SObject describe result for the specified object
            Schema.DescribeSObjectResult describeResult = Schema.getGlobalDescribe().get(objectApiName).getDescribe();

            // Get the picklist field describe result
            Schema.DescribeFieldResult fieldDescribe = describeResult.fields.getMap().get(fieldApiName).getDescribe();

            // Check if the field is a picklist
            //if (fieldDescribe.isPicklistField()) {
                // Get the picklist values
                List<Schema.PicklistEntry> picklistEntries = fieldDescribe.getPicklistValues();
                
                // Add picklist values to the list
                for (Schema.PicklistEntry entry : picklistEntries) {
                    picklistValues.add(entry.getValue());
                }
            //}
            System.debug('Picklist Values: ' + picklistValues);
        } catch (Exception e) {
            // Handle any exceptions
            System.debug('Error: ' + e.getMessage());
        }

        return picklistValues;
    }


    /*
    @AuraEnabled(cacheable=true)
    public static List<PicklistValueInfo> getPaymentTermsPicklistValues() {
        List<PicklistValueInfo> paymentTermsList = [SELECT Label, Value FROM PicklistValueInfo WHERE EntityParticle.EntityDefinition.QualifiedApiName = 'Opportunity' 
                                        AND EntityParticle.DeveloperName = 'Payment_Terms' AND isActive = true ORDER BY label]; 

        return paymentTermsList;
    }

    @AuraEnabled(cacheable=true)
    public static List<PicklistValueInfo> getIncoTermsPicklistValues() {
        List<PicklistValueInfo> incoTermsList = [SELECT Label, Value FROM PicklistValueInfo WHERE EntityParticle.EntityDefinition.QualifiedApiName = 'Opportunity' 
                                        AND EntityParticle.DeveloperName = 'Inco_Terms' AND isActive = true ORDER BY label]; 

        return incoTermsList;
    }*/


    @AuraEnabled
    public static string getDistributionChannel() {
        try {

            List < Distribution_Channel__c > distribList = new List < Distribution_Channel__c > ();
            List < Map < String, Object >> maplistChannel = new List < Map < String, Object >> ();

            distribList = [SELECT Id, Name, Division__c,Distribution_Code__c FROM Distribution_Channel__c  WHERE isExport__c=False ORDER BY Name ];

            Map < String, Object > mapSales_none = new Map < String, Object > ();
            mapSales_none.put('label', 'None');
            mapSales_none.put('value', 'None');
            maplistChannel.add(mapSales_none);

            for (Distribution_Channel__c s: distribList) {
                Map < String, Object > mapChannel = new Map < String, Object > ();
                mapChannel.put('label',s.Distribution_Code__c+'-'+ s.Name);
                mapChannel.put('value', s.Id);
                maplistChannel.add(mapChannel);
            }
            System.debug('maplistChannel ----** ' + maplistChannel);
            return JSON.serialize(maplistChannel);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    @AuraEnabled
    public static string getDivision() {
        try {

            List < Division__c > divisionList = new List < Division__c > ();
            List < Map < String, Object >> maplistDivision = new List < Map < String, Object >> ();

            divisionList = [SELECT Id, Name,Division_Code__c,  Sales_Organisation__c FROM Division__c WHERE isExport__c=False ORDER BY Name ];

            Map < String, Object > mapSales_none = new Map < String, Object > ();
            mapSales_none.put('label', 'None');
            mapSales_none.put('value', 'None');
            maplistDivision.add(mapSales_none);

            for (Division__c s: divisionList) {
                Map < String, Object > mapDivision = new Map < String, Object > ();
                mapDivision.put('label', s.Division_Code__c+'-'+s.Name);
                mapDivision.put('value', s.Id);
                maplistDivision.add(mapDivision);
            }
            System.debug('maplistDivision ** ' + maplistDivision);
            return JSON.serialize(maplistDivision);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    @AuraEnabled
    public static string getShipToParty(String accId) {
        try {

            List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
            List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

            addressInfoList = [SELECT Id, Name, Address_Type__c, Account__c FROM Address_Information__c 
                              WHERE Address_Type__c = 'AG' AND Account__c = :accId ORDER BY Name ];

            for (Address_Information__c s: addressInfoList) {
                Map < String, Object > mapDivision = new Map < String, Object > ();
                mapDivision.put('label', s.Name);
                mapDivision.put('value', s.Id);
                maplistAddressInfo.add(mapDivision);
            }
            System.debug('maplistAddressInfo ** ' + maplistAddressInfo);
            return JSON.serialize(maplistAddressInfo);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static string getBillToParty(String accId) {
        try {

            List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
            List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

            addressInfoList = [SELECT Id, Name, Address_Type__c, Account__c FROM Address_Information__c 
                              WHERE Address_Type__c = 'RE' AND Account__c = :accId ORDER BY Name ];

            for (Address_Information__c s: addressInfoList) {
                Map < String, Object > mapDivision = new Map < String, Object > ();
                mapDivision.put('label', s.Name);
                mapDivision.put('value', s.Id);
                maplistAddressInfo.add(mapDivision);
            }
            System.debug('maplistAddressInfo ** ' + maplistAddressInfo);
            return JSON.serialize(maplistAddressInfo);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static string getAddressInfo(String accId) {
        try {
            Schema.DescribeFieldResult fieldResult = Address_Information__c.Address_Type__c.getDescribe();
            List<Schema.PicklistEntry> values = fieldResult.getPicklistValues();
            Map<String,String> mpPick=new Map<String ,String>();
            for( Schema.PicklistEntry v : values) {
                mpPick.put(v.getValue(), v.getLabel());
            }

            List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
            List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

            addressInfoList = [SELECT Id, Name, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE (Address_Type__c = 'AG' OR  Address_Type__c = 'RE') AND Account__c = :accId ORDER BY Name ];

            for (Address_Information__c s: addressInfoList) {
                Map < String, Object > mapDivision = new Map < String, Object > ();
                mapDivision.put('Address_Type__c', mpPick.get(s.Address_Type__c));
                mapDivision.put('Id', s.Id);
                mapDivision.put('Name', s.Name);
                mapDivision.put('PartnerAccount', s.Partner_Account__r.Name);
                mapDivision.put('PartnerCode', s.Partner_Account__r.SAP_Customer_Code__c);
                maplistAddressInfo.add(mapDivision);
            }
            System.debug('maplistAddressInfo ** ' + maplistAddressInfo);
            return JSON.serialize(maplistAddressInfo);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    @AuraEnabled
    public static string getDefaultSalesAreaPlant(String salesOrg, String distribChannel){
        try {
            Sales_Area_and_Plant__c sap=[SELECT Id, Plant_Code__c 
                                        FROM Sales_Area_and_Plant__c 
                                        WHERE Sales_Org_Code__c=: salesOrg
                                        AND  Distribution_Channel__c=: distribChannel];
            return sap.Id;
        } catch (Exception e) {
            return '';
        }
    }




    @AuraEnabled
    public static string getAccount(String salesOrg, String distribChannel, String division,String dispatch,String region) {

        system.debug('salesOrg * ' +salesOrg);
        system.debug('distribChannel * ' +distribChannel);
        system.debug('division * ' +division);

        try {
            List < Customer_Sales_Area_Line_Item__c > cusSalesLineList = new List < Customer_Sales_Area_Line_Item__c > ();
            List < Map < String, Object >> mapSalesLineItem = new List < Map < String, Object >> ();

            cusSalesLineList = [SELECT Id, Name, Account__c, Account__r.Name,Account__r.Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                                FROM Customer_Sales_Area_Line_Item__c WHERE Sales_Organisation__c = :salesOrg AND Distribution_Channel__c = :distribChannel
                                AND Division__c = :division AND Account__r.Sales_District__c=:region  AND Account__c!=null ORDER BY Name];
                                //AND Account__r.Plant_Code__c=:dispatch

            for (Customer_Sales_Area_Line_Item__c s: cusSalesLineList) {
                Map < String, Object > mapsalesLine = new Map < String, Object > ();
                mapsalesLine.put('label', s.Account__r.Name);
                mapsalesLine.put('value', s.Account__c);
                mapSalesLineItem.add(mapsalesLine);
            }
            System.debug('mapSalesLineItem ** ' + mapSalesLineItem);
            return JSON.serialize(mapSalesLineItem);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static CurrencyType getConversionRate(String isoCode){
        CurrencyType  rate = [Select Id, ConversionRate From CurrencyType Where IsoCode =: isoCode];
        return rate;
      }

      @AuraEnabled
    public static string getDispatchList() {
        try {

            List < Plant_Code__c > plantCodeList = new List < Plant_Code__c > ();
            List < Map < String, Object >> maplist = new List < Map < String, Object >> ();

            plantCodeList = [SELECT Id,Plant_Code_Name__c, Name FROM Plant_Code__c  ORDER BY Name ];

            Map < String, Object > mapSales_none = new Map < String, Object > ();
            mapSales_none.put('label', 'None');
            mapSales_none.put('value', 'None');
            maplist.add(mapSales_none);

            for (Plant_Code__c s: plantCodeList) {
                Map < String, Object > mapSales = new Map < String, Object > ();
                mapSales.put('label', s.Name+'-'+s.Plant_Code_Name__c);
                mapSales.put('value', s.Id);
                maplist.add(mapSales);
            }
            System.debug('maplistSales ** ' + maplist);
            return JSON.serialize(maplist);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled 
    public static String getPrimaryContact(String AccountId){
        try{
            Contact con=[SELECT Id FROM Contact WHERE AccountId=:AccountId AND Is_Prmary__c=true LIMIT 1];
            return con.Id;
        }catch(Exception e){
            return null;
        }
    }

    @AuraEnabled 
    public static Sales_Area_Document_Type__c getSalesAreaDocumentType(String salesOrg, String distribChannel,String division,String dispatch){
        List<Sales_Area_Document_Type__c> sadt=new List<Sales_Area_Document_Type__c>();
        //all division and all dispatch location
        sadt=[SELECT Id,Description__c,Sales_Group__c,Order_Type__c FROM Sales_Area_Document_Type__c 
                WHERE Sales_Organizations_Code__c=:salesOrg 
                AND Distribution_Channel_Name__c =:distribChannel 
                AND All_Division__c =true 
                AND All_Dispatch_Location__c =true];
        if(sadt.size() > 0){
            return sadt[0];
        }else if(sadt.size() == 0){
            //all division with specific dispatch location
                sadt=[SELECT Id,Description__c,Sales_Group__c,Order_Type__c FROM Sales_Area_Document_Type__c 
                        WHERE Sales_Organizations_Code__c=:salesOrg 
                        AND Distribution_Channel_Name__c =:distribChannel 
                        AND All_Division__c =true 
                        AND Dispatch_location__c =: dispatch];
                if(sadt.size() >0){
                    return sadt[0];
                }else{
                //divison and all dispatch 
                sadt=[SELECT Id,Description__c,Sales_Group__c,Order_Type__c FROM Sales_Area_Document_Type__c 
                        WHERE Sales_Organizations_Code__c=:salesOrg 
                        AND Distribution_Channel_Name__c =:distribChannel 
                        AND Division_Name__c =:division 
                        AND All_Dispatch_Location__c =true];
                if(sadt.size()>0){
                    return sadt[0];
                }else{
                        //divison and  dispatch  
                        sadt=[SELECT Id,Description__c,Sales_Group__c,Order_Type__c FROM Sales_Area_Document_Type__c 
                            WHERE Sales_Organizations_Code__c=:salesOrg 
                            AND Distribution_Channel_Name__c =:distribChannel 
                            AND Division_Name__c =:division 
                            AND Dispatch_location__c =:dispatch];
                        if(sadt.size()>0){
                        return sadt[0];
                        }else{
                            //other dispatch location
                            Set<String> dispatchIds=new Set<String>();
                            dispatchIds.add(dispatch);
                            sadt=[SELECT Id,Description__c,Sales_Group__c,Order_Type__c FROM Sales_Area_Document_Type__c 
                                WHERE Sales_Organizations_Code__c=:salesOrg 
                                AND Distribution_Channel_Name__c =:distribChannel 
                                AND Division_Name__c =:division 
                                AND Other_Than_Dispatch_Location__c NOT IN: dispatchIds];
                            return sadt[0];
                        }
                    }
                
                }
        }
        return null;
    }

    @AuraEnabled
    public static void createPartnerFunction(String accId,String enqId){
        try {
            String s=getAddressInfo(accId);
            List <Object> li=(List < Object>)JSON.deserializeUntyped(s);
            System.debug('li '+li);
            List<Order_Header_Partner_Function__c> listEnqHeaderPartnerFunction=new List<Order_Header_Partner_Function__c>();
            for(Object mpRow:li){
                Map<String, Object> mp=(Map<String, Object>)mpRow;
                Order_Header_Partner_Function__c ehpf=new Order_Header_Partner_Function__c();
                ehpf.Order__c =enqId;
                ehpf.Name =(String)mp.get('PartnerAccount');
                ehpf.Partner_function__c =(String)mp.get('Address_Type__c');
                ehpf.Partner_code__c =(String)mp.get('PartnerCode');
                listEnqHeaderPartnerFunction.add(ehpf);
            }
            INSERT listEnqHeaderPartnerFunction;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }




    //--To Get Current Order Details -- Added by Amit

    @AuraEnabled 
    public static String getCurrentOrderDetails(String OrderId){

        Map<String,Object> mp=new Map<String,Object>();

        String strquery  = 'SELECT ';
        String ObjectName='Order';

        List<String> fields = new List<String>(Schema.getGlobalDescribe().get(ObjectName).getDescribe().fields.getMap().keySet());

        try{

            strquery= strquery+String.join(fields, ',')+' FROM '+ObjectName+' WHERE Id = \'' + OrderId + '\'';
            //strquery=strquery+' AND Name  = \'' + nameVariable + '\'';

            Order orderData=Database.query(strquery);

            mp.put('status',true);
            mp.put('orderData',orderData);
            mp.put('orderDataId',orderData.Id);


        }catch(Exception e){
            mp.put('status',false);
            mp.put('recId','');
            mp.put('e.getMessage',e.getMessage());
        }

        return JSON.serialize(mp);
    }
    
    


}