/*******************************************************************************************
* SalesOrganisationMasterAPI.class

* Author    :   Selva
* Purpose   :   Sales Organisation MasterAPI
* Date      :  13/01/2024   
--------------------------------------------------------------------------------------------
Version     Date            Author          Remarks  
v1          13/01/2024       Selva
=======     ===========     ========        ======================
*******************************************************************************************/
@RestResource(urlMapping = '/salesOrgMaster/*')
global  class SalesOrganisationMasterAPI {


    @HttpPost
    global static void doPost() {
    RestResponse response;
    RestRequest request;
    API_log__c apiLog=new API_log__c();
    apiLog.Log_Name__c ='Sales_Organisation_Master';
    map<String,Sales_Organisation__c> masterMap = new   map<String,Sales_Organisation__c>();
    map<String,String> row = new   map<String,String>();
    List<map<String,String>> listMap = new  List<map<String,String>>();


        
 Savepoint sp = Database.setSavepoint();
    try {

     
        request = RestContext.request;
        response = RestContext.response;
        String jSONRequestBody = request.requestBody.toString().trim();
        System.debug('IjSONRequestBody=' + jSONRequestBody);
        apiLog.Request__c=jSONRequestBody;
        List<SalesOrgMasterJson> jData = parse(jSONRequestBody);
        System.debug('Json--' + jData);
       

        for (SalesOrgMasterJson jd : jData) {
     
        

        try {
          
           Sales_Organisation__c obj = new Sales_Organisation__c();
        if (masterMap.containsKey(jd.SALESORG) ){
              throw new CustomException('Dulicate SALESORG ');
            }
            if (String.isBlank(jd.SALESORG) ){
              throw new CustomException('SALESORG is required');
            }
        if (String.isBlank(jd.SALESORG_NAME) ){
              throw new CustomException('SALESORG_NAME is required');
            }
             if (String.isNotBlank(jd.SFDC_ID) ){
            obj.Id=jd.SFDC_ID;
            }
        obj.Name=jd.SALESORG;
        obj.Sales_Org_Name__c=jd.SALESORG_NAME;
        masterMap.put(jd.SALESORG,obj);
        
        } catch (Exception e) {

                    row = new Map<String,String>();
                     row.put('ERR_MSG',e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString());
                     row.put('Status','Failed' );
                     row.put('Code',jd.SALESORG);
                    row.put('SFDC_ID','');
                    listMap.add(row);

            
        }

      
        
       
    }
     if (masterMap.values().size()>0) {
            upsert masterMap.values();
            for (String va : masterMap.keySet()) {
               row = new Map<String,String>();
                     row.put('ERR_MSG','');
                     row.put('Status','Success' );
                     row.put('Code',va);
                     row.put('SFDC_ID',masterMap.get(va).id);
                     listMap.add(row);
                     
                      }

                 
                
            }
              response.statusCode=200;
            response.responseBody=Blob.valueOf(JSON.serialize(listMap));

    }catch(Exception e){
     Database.RollBack(sp);
            apiLog.Exception_Description__c=e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString();
             response.statusCode=201;
            response.responseBody=Blob.valueOf('{"ERR_MSG":"'+apiLog.Exception_Description__c+'","Status":"Failed"}');


    }

    }

    
public static List<SalesOrgMasterJson> parse(String json){
		return (List<SalesOrgMasterJson>) System.JSON.deserialize(json, List<SalesOrgMasterJson>.class);
	}



   
	class SalesOrgMasterJson {
		public String SFDC_ID;	//
		public String SALESORG;	//01
		public String SALESORG_NAME;	//Produktsparte 01
	}


}