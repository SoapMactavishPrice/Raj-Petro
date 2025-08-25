@IsTest
public class DistChannelMasterAPI_Test {
       public static testmethod void test1(){
       Test.startTest();
       Distribution_Channel__c dc = new Distribution_Channel__c();
       dc.Name = 'B2B';
       dc.Distribution_Code__c = '10';
       Insert dc;
           
       Distribution_Channel__c dc1 = new Distribution_Channel__c();
       dc1.Name = 'B2C';
       dc1.Distribution_Code__c = '20';
       Insert dc1;
           
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/distChannelMaster/';

        string js = '[{"SFDC_ID":"","DISTRIBUTION_CODE":"10","DISTRIBUTION_NAME":"B2B"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        DistChannelMasterAPI.parse(js);
        DistChannelMasterAPI.doPost();
        Test.stopTest();     
       }
    public static testmethod void test2(){
       Test.startTest();
       Distribution_Channel__c dc = new Distribution_Channel__c();
       dc.Name = 'B2B';
    //   dc.Distribution_Code__c = '10';
       Insert dc;
           
       Distribution_Channel__c dc1 = new Distribution_Channel__c();
       dc1.Name = 'B2C';
    //   dc1.Distribution_Code__c = '20';
       Insert dc1;
           
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/distChannelMaster/';

        string js = '[{"SFDC_ID":"","DISTRIBUTION_CODE":"","DISTRIBUTION_NAME":"B2B"}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        DistChannelMasterAPI.parse(js);
        DistChannelMasterAPI.doPost();
        Test.stopTest();     
       }
}