global class AccountSBUBatch implements Database.Batchable<SObject> {
    global Database.QueryLocator start(Database.BatchableContext BC) {
        // Return a query locator for the records you want to process.
        return Database.getQueryLocator([SELECT Id, Sales_Organisation__c, Distribution_Channel_L__c, Division_L__c 
                                          FROM Account
                                          WHERE Sales_Organisation__c != null 
                                          AND Distribution_Channel_L__c != null 
                                          AND Division_L__c != null]);
    }

    global void execute(Database.BatchableContext BC, List<Account> scope) {
        // Prepare collections for queries
        Set<String> salesOrgNames = new Set<String>();
        Set<String> distributionCodes = new Set<String>();
        Set<String> divisionCodes = new Set<String>();
        
        for (Account record : scope) {
            salesOrgNames.add(record.Sales_Organisation__c);
            distributionCodes.add(record.Distribution_Channel_L__c);
            divisionCodes.add(record.Division_L__c);
        }

        // Query for the required records
        Map<String, Sales_Organisation__c> salesOrgMap = new Map<String, Sales_Organisation__c>(
            [SELECT Id, Name FROM Sales_Organisation__c WHERE id IN :salesOrgNames]
        );
        
        Map<String, Distribution_Channel__c> distributionMap = new Map<String, Distribution_Channel__c>(
            [SELECT Id, Distribution_Code__c FROM Distribution_Channel__c WHERE id IN :distributionCodes]
        );
        
        Map<String, Division__c> divisionMap = new Map<String, Division__c>(
            [SELECT Id, Division_Code__c FROM Division__c WHERE id IN :divisionCodes]
        );

        // Prepare for SBU queries
        List<SBU__c> sbus = [SELECT Id, SBU_Code__c, Sales_Organizations__c, Distribution_Channel__c, Division__c 
                             FROM SBU__c 
                             WHERE Sales_Organizations__c IN :salesOrgMap.keySet()
                             AND Distribution_Channel__c IN :distributionMap.keySet()
                             AND Division__c IN :divisionMap.keySet()];

        // Map for SBU__c records by composite key
        Map<String, SBU__c> sbuMap = new Map<String, SBU__c>();
        for (SBU__c sbu : sbus) {
            String key = sbu.Sales_Organizations__c + '|' + sbu.Distribution_Channel__c + '|' + sbu.Division__c;
            sbuMap.put(key, sbu);
        }

        // Update records with SBU_Code
        List<Account> recordsToUpdate = new List<Account>();
        for (Account record : scope) {
            Sales_Organisation__c so = salesOrgMap.get(record.Sales_Organisation__c);
            Distribution_Channel__c dc = distributionMap.get(record.Distribution_Channel_L__c);
            Division__c div = divisionMap.get(record.Division_L__c);

            if (so != null && dc != null && div != null) {
                String key = so.Id + '|' + dc.Id + '|' + div.Id;
                if (sbuMap.containsKey(key)) {
                    record.SBU1__c = sbuMap.get(key).SBU_Code__c;
                    recordsToUpdate.add(record);
                }
            }
        }

        if (!recordsToUpdate.isEmpty()) {
            update recordsToUpdate;
        }
    }

    global void finish(Database.BatchableContext BC) {
        // Optional: Send notification, log results, etc.
    }
}