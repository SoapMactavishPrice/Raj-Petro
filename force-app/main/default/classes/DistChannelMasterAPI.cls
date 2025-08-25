/*******************************************************************************************
* DistChannelMasterAPI.class

* Author    :   Selva
* Purpose   :   Distribution ChannelMaster API
* Date      :  13/01/2024   
--------------------------------------------------------------------------------------------
Version     Date            Author          Remarks  
v1          13/01/2024       Selva
=======     ===========     ========        ======================
*******************************************************************************************/
@RestResource(urlMapping = '/distChannelMaster/*')
global  class DistChannelMasterAPI {


    @HttpPost
    global static void doPost() {
    RestResponse response;
    RestRequest request;
    API_log__c apiLog=new API_log__c();
    apiLog.Log_Name__c ='Division_Master';
    map<String,Distribution_Channel__c> masterMap = new   map<String,Distribution_Channel__c>();
    map<String,String> row = new   map<String,String>();
    List<map<String,String>> listMap = new  List<map<String,String>>();


        
 Savepoint sp = Database.setSavepoint();
    try {

     
        request = RestContext.request;
        response = RestContext.response;
        String jSONRequestBody = request.requestBody.toString().trim();
        System.debug('IjSONRequestBody=' + jSONRequestBody);
        apiLog.Request__c=jSONRequestBody;
        List<DistChannelMasterJson> jData = parse(jSONRequestBody);
        System.debug('Json--' + jData);
       

        for (DistChannelMasterJson jd : jData) {
     
        

        try {
          
           Distribution_Channel__c obj = new Distribution_Channel__c();
        if (masterMap.containsKey(jd.DISTRIBUTION_CODE) ){
              throw new CustomException('Dulicate DISTRIBUTION_CODE ');
            }
            if (String.isBlank(jd.DISTRIBUTION_CODE) ){
              throw new CustomException('DISTRIBUTION_CODE is required');
            }
        if (String.isBlank(jd.DISTRIBUTION_NAME) ){
              throw new CustomException('DISTRIBUTION_NAME is required');
            }
             if (String.isNotBlank(jd.SFDC_ID) ){
            obj.Id=jd.SFDC_ID;
            }
        obj.Distribution_Code__c=jd.DISTRIBUTION_CODE;
        obj.Name=jd.DISTRIBUTION_NAME;
        masterMap.put(jd.DISTRIBUTION_CODE,obj);
        
        } catch (Exception e) {

                    row = new Map<String,String>();
                     row.put('ERR_MSG',e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString());
                     row.put('Status','Failed' );
                     row.put('Code',jd.DISTRIBUTION_CODE);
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

    
public static List<DistChannelMasterJson> parse(String json){
		return (List<DistChannelMasterJson>) System.JSON.deserialize(json, List<DistChannelMasterJson>.class);
	}



   
	class DistChannelMasterJson {
		public String SFDC_ID;	//
		public String DISTRIBUTION_CODE;	//01
		public String DISTRIBUTION_NAME;	//Produktsparte 01
	}


}