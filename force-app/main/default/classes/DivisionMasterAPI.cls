/*******************************************************************************************
* DivisionMasterAPI.class

* Author    :   Selva
* Purpose   :   Division  master API
* Date      :  13/01/2024   
--------------------------------------------------------------------------------------------
Version     Date            Author          Remarks  
v1          13/01/2024       Selva
=======     ===========     ========        ======================
*******************************************************************************************/
@RestResource(urlMapping = '/divisionMaster/*')
global  class DivisionMasterAPI {


    @HttpPost
    global static void doPost() {
    RestResponse response;
    RestRequest request;
    API_log__c apiLog=new API_log__c();
    apiLog.Log_Name__c ='Division_Master';
    map<String,Division__c> masterMap = new   map<String,Division__c>();
    map<String,String> row = new   map<String,String>();
    List<map<String,String>> listMap = new  List<map<String,String>>();


        
 Savepoint sp = Database.setSavepoint();
    try {

     
        request = RestContext.request;
        response = RestContext.response;
        String jSONRequestBody = request.requestBody.toString().trim();
        System.debug('IjSONRequestBody=' + jSONRequestBody);
        apiLog.Request__c=jSONRequestBody;
        List<DivisionMasterJson> jData = parse(jSONRequestBody);
        System.debug('Json--' + jData);
       

        for (DivisionMasterJson jd : jData) {


        try {
          Division__c obj = new Division__c();
        if (String.isNotBlank(jd.SFDC_ID) ){
            obj.Id=jd.SFDC_ID;
            }
            if (String.isBlank(jd.DIVISION_CODE) ){
              throw new CustomException('DIVISION_CODE is required');
            }


        obj.Division_Code__c=jd.DIVISION_CODE;
        obj.Name=jd.DIVISION_NAME;
        masterMap.put(jd.DIVISION_CODE,obj);
        
        } catch (Exception e) {

                    row = new Map<String,String>();
                     row.put('ERR_MSG',e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString());
                     row.put('Status','Failed' );
                     row.put('Code',jd.DIVISION_CODE);
                    row.put('SFDC_ID','');
                    listMap.add(row);

            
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

       
    }
    }catch(Exception e){
     Database.RollBack(sp);
            apiLog.Exception_Description__c=e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString();
             response.statusCode=201;
            response.responseBody=Blob.valueOf('{"ERR_MSG":"'+apiLog.Exception_Description__c+'","Status":"Failed"}');


    }

    }

    
public static List<DivisionMasterJson> parse(String json){
		return (List<DivisionMasterJson>) System.JSON.deserialize(json, List<DivisionMasterJson>.class);
	}



   
	class DivisionMasterJson {
		public String SFDC_ID;	//
		public String DIVISION_CODE;	//01
		public String DIVISION_NAME;	//Produktsparte 01
	}


}