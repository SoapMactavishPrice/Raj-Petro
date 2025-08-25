@IsTest
public class SalesOrganisationMasterAPI_Test {
public static testmethod void test1(){
       Test.startTest();
       Sales_Organisation__c so = new Sales_Organisation__c();
       so.Name = 'Export';
       so.Sales_Org_Name__c = '2000';
       Insert so;
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/salesOrgMaster/';

        string js = '[{"SFDC_ID":"","SALESORG":"2000","SALESORG_NAME":"Export"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        SalesOrganisationMasterAPI.parse(js);
        SalesOrganisationMasterAPI.doPost();
        Test.stopTest();     
       }
    public static testmethod void test2(){
       Test.startTest();
       Sales_Organisation__c so = new Sales_Organisation__c();
       so.Name = 'Export';
     //  so.Sales_Org_Name__c = '2000';
       Insert so;
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/salesOrgMaster/';

        string js = '[{"SFDC_ID":"","SALESORG":"","SALESORG_NAME":"Export"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        SalesOrganisationMasterAPI.parse(js);
        SalesOrganisationMasterAPI.doPost();
        Test.stopTest();     
       }
}