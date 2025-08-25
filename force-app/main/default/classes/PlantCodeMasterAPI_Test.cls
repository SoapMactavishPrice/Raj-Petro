@IsTest
public class PlantCodeMasterAPI_Test {
    public static testmethod void test1(){
       Test.startTest();
       Plant_Code__c pc = new Plant_Code__c();
        pc.Name = 'Raj Petro Specialities Pvt.Ltd';
        pc.Plant_Code_Name__c = '2000';
        Insert pc;
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/plantCodeMaster/';

        string js = '[{"SFDC_ID":"","PLANT_CODE":"2000","PLANT_NAME":"Raj Petro Specialities Pvt.Ltd"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        PlantCodeMasterAPI.parse(js);
        PlantCodeMasterAPI.doPost();
        Test.stopTest();     
       }
    public static testmethod void test2(){
       Test.startTest();
       Plant_Code__c pc = new Plant_Code__c();
        pc.Name = 'Raj Petro Specialities Pvt.Ltd';
        pc.Plant_Code_Name__c = '2000';
        Insert pc;
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/plantCodeMaster/';

        string js = '[{"SFDC_ID":"","PLANT_CODE":"","PLANT_NAME":"Raj Petro Specialities Pvt.Ltd"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        PlantCodeMasterAPI.parse(js);
        PlantCodeMasterAPI.doPost();
        Test.stopTest();     
       }

}