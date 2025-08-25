public with sharing class NewEnquiryController {
    public NewEnquiryController() {

    }

    @AuraEnabled
    public static String getRecordTypeName(String recordId){
      Order ord=[Select Id ,RecordType.Name FROM Order WHERE Id=:recordId];
      return ord.RecordType.Name;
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

            salesOrgList = [SELECT Id, Name, Sales_Org_Name__c FROM Sales_Organisation__c WHERE isExport__c=true ORDER BY Name ];

            Map < String, Object > mapSales_none = new Map < String, Object > ();
            mapSales_none.put('label', 'None');
            mapSales_none.put('value', 'None');
            maplistSales.add(mapSales_none);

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

            distribList = [SELECT Id, Name, Division__c,Distribution_Code__c FROM Distribution_Channel__c  WHERE isExport__c=true ORDER BY Name ];

            Map < String, Object > mapSales_none = new Map < String, Object > ();
            mapSales_none.put('label', 'None');
            mapSales_none.put('value', 'None');
            maplistChannel.add(mapSales_none);

            for (Distribution_Channel__c s: distribList) {
                Map < String, Object > mapChannel = new Map < String, Object > ();
                mapChannel.put('label', s.Name);
                mapChannel.put('value', s.Id);
                maplistChannel.add(mapChannel);
            }
            System.debug('maplistChannel ** ' + maplistChannel);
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

            divisionList = [SELECT Id, Name,Division_Code__c,  Sales_Organisation__c FROM Division__c WHERE isExport__c=true ORDER BY Name ];

            Map < String, Object > mapSales_none = new Map < String, Object > ();
            mapSales_none.put('label', 'None');
            mapSales_none.put('value', 'None');
            maplistDivision.add(mapSales_none);

            for (Division__c s: divisionList) {
                Map < String, Object > mapDivision = new Map < String, Object > ();
                mapDivision.put('label', s.Name);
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
                              WHERE Address_Type__c = 'RE' AND Account__c = :accId ORDER BY Name LIMIT 1];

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

            addressInfoList = [SELECT Id,Partner_SAP_Code__c, Name, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE Address_Type__c = 'SH' AND Account__c = :accId ORDER BY Name LIMIT 1];

            for (Address_Information__c s: addressInfoList) {
                Map < String, Object > mapDivision = new Map < String, Object > ();
                mapDivision.put('Address_Type__c', mpPick.get(s.Address_Type__c));
                mapDivision.put('Id', s.Id);
                mapDivision.put('Name', s.Name);
                mapDivision.put('Account__c', s.Account__c);
                mapDivision.put('PartnerAccount', s.Partner_Account__r.Name);
                mapDivision.put('PartnerCode', s.Partner_Account__r.SAP_Customer_Code__c);
                mapDivision.put('Partner_SAP_Code__c', s.Partner_SAP_Code__c);
                maplistAddressInfo.add(mapDivision);
            }
            System.debug('maplistAddressInfo ** ' + maplistAddressInfo);
            return JSON.serialize(maplistAddressInfo);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static string getAddressInfo_v1(String accId) {
        try {
            Schema.DescribeFieldResult fieldResult = Address_Information__c.Address_Type__c.getDescribe();
            List<Schema.PicklistEntry> values = fieldResult.getPicklistValues();
            Map<String,String> mpPick=new Map<String ,String>();
            for( Schema.PicklistEntry v : values) {
                mpPick.put(v.getValue(), v.getLabel());
            }

            List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
            List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

            addressInfoList = [SELECT Id, Name, Partner_SAP_Code__c,Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE  Account__c = :accId ORDER BY Name];

            for (Address_Information__c s: addressInfoList) {
                Map < String, Object > mapDivision = new Map < String, Object > ();
                mapDivision.put('Address_Type__c', mpPick.get(s.Address_Type__c));
                mapDivision.put('Id', s.Id);
                mapDivision.put('Name', s.Name);
                mapDivision.put('PartnerAccount', s.Partner_Account__r.Name);
                mapDivision.put('PartnerCode', s.Partner_SAP_Code__c);
                maplistAddressInfo.add(mapDivision);
            }
            System.debug('maplistAddressInfo ** ' + maplistAddressInfo);
            return JSON.serialize(maplistAddressInfo);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    @AuraEnabled
    public static void createPartnerFunction(String accId,String enqId){
        try {
            String s=getAddressInfo_v1(accId);
            List <Object> li=(List < Object>)JSON.deserializeUntyped(s);
            System.debug('li '+li);
            List<Enquiry_Header_Partner_Function__c> listEnqHeaderPartnerFunction=new List<Enquiry_Header_Partner_Function__c>();
            for(Object mpRow:li){
                Map<String, Object> mp=(Map<String, Object>)mpRow;
                Enquiry_Header_Partner_Function__c ehpf=new Enquiry_Header_Partner_Function__c();
                ehpf.Enquiry__c =enqId;
                ehpf.Name =(String)mp.get('Name');
                ehpf.Partner_function__c =(String)mp.get('Address_Type__c');
                ehpf.Partner_code__c =(String)mp.get('PartnerCode');
                listEnqHeaderPartnerFunction.add(ehpf);
            }
            INSERT listEnqHeaderPartnerFunction;

            Opportunity oppfet=[SELECT Id , Sales_Organisation__c , Distribution_Channel__c,Division__c FROM Opportunity WHERE Id=:enqId];
            SBU__c sbu=new SBU__c();
            sbu=[SELECT Id,Name,SBU_Code__c,Distribution_Channel__c,Division__c,Sales_Organizations__c FROM SBU__c WHERE Sales_Organizations__c=:oppfet.Sales_Organisation__c AND Distribution_Channel__c=:oppfet.Distribution_Channel__c AND Division__c=:oppfet.Division__c];

            List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
            addressInfoList = [SELECT Id,Partner_SAP_Code__c, Name, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE (Address_Type__c = 'BP' OR Address_Type__c = 'Bill - to party') AND Account__c = :accId ORDER BY Name LIMIT 1];
            if(addressInfoList.size()>0){
                Opportunity op=new Opportunity();
                op.Id= enqId;
                op.Bill_to_Party__c=addressInfoList[0].Id;
                op.SBU1__c=sbu.SBU_Code__c;
                UPSERT op;
            }
                            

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
    public static string getShipToAccount(String salesOrg, String distribChannel, String division,String countrySel,String region) {

        system.debug('salesOrg * ' +salesOrg);
        system.debug('distribChannel * ' +distribChannel);
        system.debug('division * ' +division);
        system.debug('division * ' +countrySel);
        system.debug('division * ' +region);
        

        try {
            List < Customer_Sales_Area_Line_Item__c > cusSalesLineList = new List < Customer_Sales_Area_Line_Item__c > ();
            List < Map < String, Object >> mapSalesLineItem = new List < Map < String, Object >> ();
            if(countrySel!='' && region!=''){
                cusSalesLineList = [SELECT Id, Name, Account__c,Account__r.SAP_Customer_Code__c, Account__r.Name,Account__r.Country__c,Account__r.Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Customer_Sales_Area_Line_Item__c WHERE Account__r.Country__c= :countrySel AND Account__r.Sales_District__c=:region  AND Account__r.Account_Group__c='ZSHP' ORDER BY Name];
            }else if(countrySel!=''){
                 cusSalesLineList = [SELECT Id, Name, Account__c,Account__r.SAP_Customer_Code__c, Account__r.Name,Account__r.Country__c,Account__r.Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Customer_Sales_Area_Line_Item__c WHERE  Account__r.Country__c= :countrySel  AND Account__r.Account_Group__c='ZSHP' ORDER BY Name];
            }else if(region!=''){
                 cusSalesLineList = [SELECT Id, Name, Account__c,Account__r.SAP_Customer_Code__c, Account__r.Name,Account__r.Country__c,Account__r.Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Customer_Sales_Area_Line_Item__c WHERE  Account__r.Sales_District__c= :region AND Account__r.Account_Group__c='ZSHP' ORDER BY Name];
            }
            else{
                cusSalesLineList = [SELECT Id, Name, Account__c,Account__r.SAP_Customer_Code__c, Account__r.Name,Account__r.Country__c,Account__r.Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Customer_Sales_Area_Line_Item__c WHERE Account__r.Account_Group__c='ZSHP' AND Account__c!=null ORDER BY Name];
            }
            for (Customer_Sales_Area_Line_Item__c s: cusSalesLineList) {
                Map < String, Object > mapsalesLine = new Map < String, Object > ();
                mapsalesLine.put('label', s.Account__r.Name);
                mapsalesLine.put('value', s.Account__c);
                mapsalesLine.put('code', s.Account__r.SAP_Customer_Code__c);
                mapSalesLineItem.add(mapsalesLine);
            }
            System.debug('mapSalesLineItem ** ' + mapSalesLineItem);
            return JSON.serialize(mapSalesLineItem);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    @AuraEnabled
    public static string getSearchShipToAccount(String soldToParty) {

        system.debug('countrySel * ' +soldToParty);

        try {
            List < Customer_Sales_Area_Line_Item__c > cusSalesLineList = new List < Customer_Sales_Area_Line_Item__c > ();
            List < Map < String, Object >> mapSalesLineItem = new List < Map < String, Object >> ();
            if(soldToParty!=''){
                List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
                List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

                addressInfoList = [SELECT Id, Name,Partner_SAP_Code__c, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                            WHERE  Address_Type__c = 'SH' AND Account__c=:soldToParty AND  Account__c!=null  ORDER BY Name];
                Set<String> accIds=new Set<String>();
                for (Address_Information__c s: addressInfoList) {
                    accIds.add(s.Partner_SAP_Code__c);
                }

                 cusSalesLineList = [SELECT Id, Name, Account__c,Account__r.SAP_Customer_Code__c, Account__r.Name,Account__r.Country__c,Account__r.Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Customer_Sales_Area_Line_Item__c WHERE  Account__r.SAP_Customer_Code__c IN :accIds ORDER BY Name];
            }
            
            for (Customer_Sales_Area_Line_Item__c s: cusSalesLineList) {
                Map < String, Object > mapsalesLine = new Map < String, Object > ();
                mapsalesLine.put('label', s.Account__r.Name);
                mapsalesLine.put('value', s.Account__c);
                mapsalesLine.put('code', s.Account__r.SAP_Customer_Code__c);
                mapSalesLineItem.add(mapsalesLine);
            }
            System.debug('mapSalesLineItem ** ' + mapSalesLineItem);
            return JSON.serialize(mapSalesLineItem);

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }


    @AuraEnabled
    public static string getAccount(String salesOrg, String distribChannel, String division,String countrySel,String region,String shiptopartyCode ,String shipToPartyId) {

        system.debug('salesOrg * ' +salesOrg);
        system.debug('distribChannel * ' +distribChannel);
        system.debug('division * ' +division);
        system.debug('countrySel * ' +countrySel);
        system.debug('region * ' +region);
        system.debug('shiptoparty * ' +shiptopartyCode);
        system.debug('shipToPartyId * ' +shipToPartyId);


        try {
            //List < Customer_Sales_Area_Line_Item__c > cusSalesLineList = new List < Customer_Sales_Area_Line_Item__c > ();
            List < Account > cusSalesLineList = new List < Account > ();
            List < Map < String, Object >> mapSalesLineItem = new List < Map < String, Object >> ();
            /*if(countrySel !='' && region!='' && shiptopartyCode!=''){
                List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
                List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

                addressInfoList = [SELECT Id, Name,Partner_SAP_Code__c, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE  Address_Type__c = 'SH' AND Partner_SAP_Code__c = :shiptopartyCode AND Account__c!=:shiptopartyId AND  Account__c!=null ORDER BY Name];
                Set<Id> accIds=new Set<Id>();
                for (Address_Information__c s: addressInfoList) {
                    accIds.add(s.Account__c);
                }
                // cusSalesLineList = [SELECT Id, Name,Account__r.SAP_Customer_Code__c, Account__c, Account__r.Name,Account__r.Country__c,Account__r.Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                //                             FROM Customer_Sales_Area_Line_Item__c WHERE Sales_Organisation__c = :salesOrg AND Distribution_Channel__c = :distribChannel 
                //                             AND Division__c = :division AND Account__r.Country__c= :countrySel AND Account__r.Sales_District__c=:region AND Account__r.Account_Group__c='ZEXP' AND  Account__c!=null AND Account__c IN :accIds ORDER BY Name];
                cusSalesLineList = [SELECT Id, Name,SAP_Customer_Code__c,Country__c,Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                                            FROM Account WHERE Sales_Organisation__c = :salesOrg AND Distribution_Channel_L__c = :distribChannel 
                                            AND Division_L__c = :division AND Country__c= :countrySel AND Sales_District__c=:region AND Account_Group__c='ZEXP' AND Id IN :accIds ORDER BY Name];

            }
            else if(countrySel !='' && shiptopartyCode!=''){
                List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
                List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

                addressInfoList = [SELECT Id, Name,Partner_SAP_Code__c, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE  Address_Type__c = 'SH' AND Partner_SAP_Code__c = :shiptopartyCode AND Account__c!=:shiptopartyId AND  Account__c!=null  ORDER BY Name];
                Set<Id> accIds=new Set<Id>();
                for (Address_Information__c s: addressInfoList) {
                    accIds.add(s.Account__c);
                }
            
                cusSalesLineList = [SELECT Id, Name,SAP_Customer_Code__c,Country__c,Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Account WHERE Sales_Organisation__c = :salesOrg AND Distribution_Channel_L__c = :distribChannel 
                AND Division_L__c = :division AND Country__c= :countrySel AND Account_Group__c='ZEXP' AND Id IN :accIds ORDER BY Name];
            }else if(region !='' && shiptopartyCode!=''){
                List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
                List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

                addressInfoList = [SELECT Id, Name,Partner_SAP_Code__c, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE  Address_Type__c = 'SH' AND Partner_SAP_Code__c = :shiptopartyCode AND Account__c!=:shiptopartyId AND  Account__c!=null  ORDER BY Name];
                Set<Id> accIds=new Set<Id>();
                for (Address_Information__c s: addressInfoList) {
                    accIds.add(s.Account__c);
                }
                
                cusSalesLineList = [SELECT Id, Name,SAP_Customer_Code__c,Country__c,Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Account WHERE Sales_Organisation__c = :salesOrg AND Distribution_Channel_L__c = :distribChannel 
                AND Division_L__c = :division AND Sales_District__c=:region AND Account_Group__c='ZEXP'  AND Id IN :accIds ORDER BY Name];
            }else*/
             if(shiptopartyCode!=''){
                List < Address_Information__c > addressInfoList = new List < Address_Information__c > ();
                List < Map < String, Object >> maplistAddressInfo = new List < Map < String, Object >> ();

                addressInfoList = [SELECT Id, Name,Partner_SAP_Code__c, Address_Type__c, Account__c,Partner_Account__r.Name,Partner_Account__r.SAP_Customer_Code__c FROM Address_Information__c 
                              WHERE  Address_Type__c = 'SH' AND Partner_SAP_Code__c = :shiptopartyCode AND Account__c!=:shiptopartyId AND  Account__c!=null  ORDER BY Name];
                Set<Id> accIds=new Set<Id>();
                for (Address_Information__c s: addressInfoList) {
                    accIds.add(s.Account__c);
                }
                
                cusSalesLineList = [SELECT Id, Name,SAP_Customer_Code__c,Country__c,Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Account WHERE Sales_Organisation__c = :salesOrg AND Distribution_Channel_L__c = :distribChannel 
                AND Division_L__c = :division AND Account_Group__c='ZEXP' AND Id IN :accIds ORDER BY Name];
            }else{
                cusSalesLineList = [SELECT Id, Name,SAP_Customer_Code__c,Country__c,Sales_District__c, Sales_Organisation__c, Distribution_Channel__c, Division__c 
                FROM Account WHERE Sales_Organisation__c = :salesOrg AND Distribution_Channel_L__c = :distribChannel 
                AND Division_L__c = :division AND Account_Group__c='ZEXP'  ORDER BY Name];
            }

            for (Account s: cusSalesLineList) {
                Map < String, Object > mapsalesLine = new Map < String, Object > ();
                mapsalesLine.put('label', s.Name);
                mapsalesLine.put('value', s.Id);
                mapsalesLine.put('code', s.SAP_Customer_Code__c);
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
    public static String getConversionRate_frommaster(String isoCode){
        Currency_Exchange_Rate_Master__c  rate = [SELECT Id,Name,From_Currency__c,Rate__c,CurrencyIsoCode,To_Currency__c,Valid_From__c,Unique__c FROM Currency_Exchange_Rate_Master__c Where CurrencyIsoCode =: isoCode LIMIT 1];
        return rate.Rate__c;
    }


    //   

    @AuraEnabled
    public static List<OrderItem> getOrderDetails(String recID){
        List<ProcessInstanceWorkitem> pworkitem=[Select Id,ProcessInstanceId FROM ProcessInstanceWorkitem WHERE Id=:recID];
        ProcessInstance pi=new ProcessInstance();
        if(pworkitem.size()==0){
            ProcessInstanceStep pis=[Select Id,ProcessInstanceId FROM ProcessInstanceStep WHERE Id=:recID];
            pi=[Select Id,TargetObjectId  FROM ProcessInstance WHERE Id=:pis.ProcessInstanceId];
        }
        if(pworkitem.size()>0){
            pi=[Select Id,TargetObjectId  FROM ProcessInstance WHERE Id=:pworkitem[0].ProcessInstanceId];
        }
        
        List<OrderItem> ordList=[ SELECT id,Quantity,TotalPrice,Display_Name__c,UnitPrice 
        FROM OrderItem 
        WHERE OrderId=:pi.TargetObjectId];
        return ordList;

          
    }

    //countryPIcklistvalues
    @AuraEnabled (Cacheable=true)
    public static List<PicklistSet> GetPicklistFieldValues(String objectName, String fieldName)   {
    Schema.SObjectType objectType =   getSObjectTypeFromObjectName(objectName);
    Schema.DescribeSObjectResult result =   objectType.getDescribe();
    Map<String, Schema.SObjectField> fields = result.fields.getMap();
    Schema.DescribeFieldResult fieldResult = fields.get(fieldName).getDescribe();
    List<Schema.PicklistEntry> ple = fieldResult.getPicklistValues();
    List<PicklistSet> picklistValues = new List<PicklistSet>();
    for (Schema.PicklistEntry picklistVal : ple) {
        PicklistSet tempPicklist = new PicklistSet(picklistVal.getLabel(), picklistVal.getValue());
            picklistValues.add(tempPicklist);
    }
        return picklistValues;
    }

    public static SObjectType getSObjectTypeFromObjectName(String objectName) {
       return ((SObject) Type.forName('Schema', objectName).newInstance()).getSObjectType();
    }

    public class PicklistSet {
        @AuraEnabled public String label { get; set; }
        @AuraEnabled public String value { get; set; }

        public PicklistSet(String label, String value){
            this.label = label;
            this.value = value;
        }
    }

    @AuraEnabled
    public static String getRelatedList(String ObjectName,String pranetObjectName,String parentRecId){
        String query=HttpUtils.getOneLevelLineItemRecords(ObjectName,pranetObjectName,parentRecId);
        List < Map < String, Object >> mapSalesLineItem = new List < Map < String, Object >> ();
        if(ObjectName=='Quote_Header_Partner_Function__c'){
              List<Quote_Header_Partner_Function__c> quotepartnerfunction =new List<Quote_Header_Partner_Function__c>();
                quotepartnerfunction=Database.query(query);
                for(Quote_Header_Partner_Function__c row:quotepartnerfunction){
                    String partnerFun=row.Partner_function__c;
                    if(!partnerFun.contains('Commission') && !partnerFun.contains('Executive')){
                        Map<String,Object> mpRow=new Map<String,Object>();
                        mpRow.put('label', row.Partner_code__c+'-('+row.Partner_function__c+')');
                        mpRow.put('value', row.Id);
                        mpRow.put('code', row.Partner_code__c);
                        mapSalesLineItem.add(mpRow);
                    }
                    
                }
                return JSON.serialize(mapSalesLineItem);
        }else{
            List<Proforma_Invoice_Header_Partner_Function__c> quotepartnerfunction =new List<Proforma_Invoice_Header_Partner_Function__c>();
                quotepartnerfunction=Database.query(query);
                for(Proforma_Invoice_Header_Partner_Function__c row:quotepartnerfunction){
                    Map<String,Object> mpRow=new Map<String,Object>();
                    mpRow.put('label', row.Partner_code__c+'-('+row.Partner_function__c+')');
                    mpRow.put('value', row.Id);
                    mpRow.put('code', row.Partner_code__c);
                    mapSalesLineItem.add(mpRow);
                }
                return JSON.serialize(mapSalesLineItem);
        }
    }

  @AuraEnabled
  public static Id getAccountBySapCode(String code) {
    return [SELECT Id, Name FROM Account WHERE SAP_Customer_Code__c =:code LIMIT 1].Id;
  }

  @AuraEnabled
  public static String getQuoteData(String qId) {
    return [SELECT Id, Document_upload__c,Document_send_L__r.SAP_Customer_Code__c FROM Quote WHERE Id =:qId LIMIT 1].Document_upload__c;
  }

  @AuraEnabled
  public static String getProfData(String qId) {
    return [SELECT Id, Document_upload__c,Document_send_L__r.SAP_Customer_Code__c FROM Proforma_Invoice__c WHERE Id =:qId LIMIT 1].Document_upload__c;
  }
    

}