@IsTest
public class DivisionMasterAPI_Test {
public static testmethod void test1(){
       Test.startTest();
       Division__c dv = new Division__c();
       dv.Name = 'WO';
       dv.Division_Code__c = '22';
       Insert dv;
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/divisionMaster/';

        string js = '[{"SFDC_ID":"","DIVISION_CODE":"22","DIVISION_NAME":"WO"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        DivisionMasterAPI.parse(js);
        DivisionMasterAPI.doPost();
        Test.stopTest();     
       }
    public static testmethod void test2(){
       Test.startTest();
       Division__c dv = new Division__c();
       dv.Name = 'WO';
      // dv.Division_Code__c = '22';
       Insert dv;
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/divisionMaster/';

        string js = '[{"SFDC_ID":"","DIVISION_CODE":"","DIVISION_NAME":"WO"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        DivisionMasterAPI.parse(js);
        DivisionMasterAPI.doPost();
        Test.stopTest();     
       }
}