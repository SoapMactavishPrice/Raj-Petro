@isTest
private class DeleteAPILogsBatchClass_Test {
    static testMethod void testme(){
        API_log__c api = new API_log__c();
        api.Log_Name__c='Salesforce';
        insert api;
        Test.startTest();
        DeleteAPILogsBatchClass ba= new DeleteAPILogsBatchClass();
        Id jobid= Database.executeBatch(ba,5);
        Test.stopTest();
        API_log__c APIs = [select id,name,Log_Name__c from API_log__c where id=:api.Id];
        system.assertEquals('Salesforce', APIs.Log_Name__c);
    }
}