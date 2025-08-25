@IsTest
public class SalesAreaAndPlantMasterAPI_Test {
    public static testmethod void test1(){
        Test.startTest();
        
        Distribution_Channel__c dc = new Distribution_Channel__c();
        dc.Name = 'B2B';
        dc.Distribution_Code__c = '10';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = 'WO';
        dv.Division_Code__c = '22';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = 'Export';
        so.Sales_Org_Name__c = '2000';
        Insert so;
        
        Plant_Code__c pc = new Plant_Code__c();
        pc.Name = 'Raj Petro Specialities Pvt.Ltd';
        pc.Plant_Code_Name__c = '2000';
        Insert pc;
        
        Sales_Area_and_Plant__c sap = new Sales_Area_and_Plant__c();
        sap.Distribution_Channel__c = dc.id;
        sap.Sales_Org_Code__c = so.id;
        sap.Plant_Code__c = pc.id;
        sap.Active__c = true;
        Insert sap;
        
        string js = '[{"SFDC_ID":"'+sap.id+'","SALESORGCODE":"Export","DISTRIBUTION":"B2B","PLANT_CODE":"Raj Petro Specialities Pvt.Ltd"}]';

        API_log__c apiLog=new API_log__c();
        apiLog.Log_Name__c ='Sales_Organisation_Master';
        apiLog.Request__c=js;
        apiLog.Exception_Description__c= '';
        Insert apiLog; 
        
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
        
        req.requestURI = '/services/apexrest/salesAreaAndPlantMaster/';
        
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
        
        SalesAreaAndPlantMasterAPI.parse(js);
        SalesAreaAndPlantMasterAPI.doPost();
        Test.stopTest();     
    }
    
    public static testmethod void test2(){
        Test.startTest();
        string js = '[{"SFDC_ID":"","SALESORGCODE":"","DISTRIBUTION":"","PLANT_CODE":""}]';
        
        Distribution_Channel__c dc = new Distribution_Channel__c();
        dc.Name = 'B2B';
        dc.Distribution_Code__c = '10';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = 'WO';
        dv.Division_Code__c = '22';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = 'Export';
        so.Sales_Org_Name__c = '2000';
        Insert so;
        
        Plant_Code__c pc = new Plant_Code__c();
        pc.Name = 'Raj Petro Specialities Pvt.Ltd';
        pc.Plant_Code_Name__c = '2000';
        Insert pc;
        
        API_log__c apiLog=new API_log__c();
        apiLog.Log_Name__c ='Sales_Organisation_Master';
        apiLog.Request__c=js;
        apiLog.Exception_Description__c= '';
        Insert apiLog; 
        
        Sales_Area_and_Plant__c sap = new Sales_Area_and_Plant__c();
        sap.Distribution_Channel__c = dc.id;
        sap.Sales_Org_Code__c = so.id;
        sap.Plant_Code__c = pc.id;
        sap.Active__c = true;
        Insert sap;
        
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
        
        req.requestURI = '/services/apexrest/salesAreaAndPlantMaster/';
        
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
        
        SalesAreaAndPlantMasterAPI.parse(js);
        SalesAreaAndPlantMasterAPI.doPost();
        Test.stopTest();     
    }
    
     public static testmethod void test3(){
        Test.startTest();
        string js = '[{"SFDC_ID":"","SALESORGCODE":"2000","DISTRIBUTION":"10","PLANT_CODE":""}]';
        
        Distribution_Channel__c dc = new Distribution_Channel__c();
        dc.Name = 'B2B';
        dc.Distribution_Code__c = '10';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = 'WO';
        dv.Division_Code__c = '22';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = 'Export';
        so.Sales_Org_Name__c = '2000';
        Insert so;
        
        Plant_Code__c pc = new Plant_Code__c();
        pc.Name = 'Raj Petro Specialities Pvt.Ltd';
        pc.Plant_Code_Name__c = '2000';
        Insert pc;
         
        Sales_Area_and_Plant__c sap = new Sales_Area_and_Plant__c();
        sap.Distribution_Channel__c = dc.id;
        sap.Sales_Org_Code__c = so.id;
        sap.Plant_Code__c = pc.id;
        sap.Active__c = true;
        Insert sap;
         
        API_log__c apiLog=new API_log__c();
        apiLog.Log_Name__c ='Sales_Organisation_Master';
        apiLog.Request__c=js;
        apiLog.Exception_Description__c= '';
        Insert apiLog; 
        
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
        
        req.requestURI = '/services/apexrest/salesAreaAndPlantMaster/';
        
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
        
        SalesAreaAndPlantMasterAPI.parse(js);
        SalesAreaAndPlantMasterAPI.doPost();
        Test.stopTest();     
    }
    
}