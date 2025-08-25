@isTest
private class AccountSBUBatchTest {
    @isTest
    static void testAccountSBUBatch() {
        // Create test data for Sales_Organisation__c
        Sales_Organisation__c salesOrg = new Sales_Organisation__c(Name = 'Sales Org 1');
        insert salesOrg;

        // Create test data for Distribution_Channel__c
        Distribution_Channel__c distributionChannel = new Distribution_Channel__c(Distribution_Code__c = 'Dist 1');
        insert distributionChannel;

        // Create test data for Division__c
        Division__c division = new Division__c(Division_Code__c = 'Div 1');
        insert division;

        // Create test data for SBU__c
        SBU__c sbu = new SBU__c(
            SBU_Code__c = 'AA',
            Sales_Organizations__c = salesOrg.Id,
            Distribution_Channel__c = distributionChannel.Id,
            Division__c = division.Id
        );
        insert sbu;

        // Create test data for Account
        Account acc = new Account(
            Name = 'Test Account',
            Sales_Organisation__c = salesOrg.Id,
            Distribution_Channel_L__c = distributionChannel.Id,
            Division_L__c = division.Id
        );
        insert acc;

        // Execute the batch
        Test.startTest();
        AccountSBUBatch batch = new AccountSBUBatch();
        Database.executeBatch(batch);
        Test.stopTest();

        // Verify the results
        acc = [SELECT SBU1__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals('AA', acc.SBU1__c, 'The SBU1__c field should be updated correctly.');
    }
}