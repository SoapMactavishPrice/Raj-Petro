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
@RestResource(urlMapping = '/salesAreaAndPlantMaster/*')
global  class SalesAreaAndPlantMasterAPI {


    @HttpPost
    global static void doPost() {
    RestResponse response;
    RestRequest request;
    API_log__c apiLog=new API_log__c();
    apiLog.Log_Name__c ='Sales_Organisation_Master';
    map<String,Sales_Area_and_Plant__c> masterMap = new   map<String,Sales_Area_and_Plant__c>();
    map<String,String> row = new   map<String,String>();
    List<map<String,String>> listMap = new  List<map<String,String>>();


        
 Savepoint sp = Database.setSavepoint();
    try {

     
        request = RestContext.request;
        response = RestContext.response;
        String jSONRequestBody = request.requestBody.toString().trim();
        System.debug('IjSONRequestBody=' + jSONRequestBody);
        apiLog.Request__c=jSONRequestBody;
        List<SalesAreaAndPlantMasterJson> jData = parse(jSONRequestBody);
        System.debug('Json--' + jData);
          List<String> slorgList = new List<String>();
            List<String> disChlList = new List<String>();
            List<String> plList = new List<String>();

  for (SalesAreaAndPlantMasterJson jd : jData) {
  slorgList.add(jd.SALESORGCODE);
   disChlList.add(jd.DISTRIBUTION);
   plList.add(jd.PLANT_CODE);
  
  
  }

         List<Sales_Organisation__c> soList= new List<Sales_Organisation__c>();
            soList = [SELECT ID,Name FROM Sales_Organisation__c WHERE Name IN : slorgList];
            
            Map<String,Sales_Organisation__c> soMap = new  Map<String,Sales_Organisation__c>();
            for (Sales_Organisation__c va : soList) {
                
                soMap.put(va.Name,va);
            }
            
            List<Distribution_Channel__c> dcList= new List<Distribution_Channel__c>();
            dcList = [SELECT ID,Distribution_Code__c  FROM Distribution_Channel__c WHERE Distribution_Code__c IN : disChlList];
            
            Map<String,Distribution_Channel__c> dcMap = new  Map<String,Distribution_Channel__c>();
            for (Distribution_Channel__c va : dcList) {
                
                dcMap.put(va.Distribution_Code__c,va);
            }
            
            
            List<Plant_Code__c> pltList= new List<Plant_Code__c>();
            pltList = [SELECT ID,Name FROM Plant_Code__c WHERE Name IN : plList];
            
            Map<String,Plant_Code__c> pltMap = new  Map<String,Plant_Code__c>();
            for (Plant_Code__c va : pltList) {
                
                pltMap.put(va.Name,va);
            }
            
       

        for (SalesAreaAndPlantMasterJson jd : jData) {
     
        String uniqStr=jd.SALESORGCODE+'_'+jd.DISTRIBUTION+'_'+jd.PLANT_CODE;


        try {
          
           Sales_Area_and_Plant__c obj = new Sales_Area_and_Plant__c();
        if (masterMap.containsKey(uniqStr) ){
              throw new CustomException('Dulicate record');
            }
            if (String.isBlank(jd.SALESORGCODE) ){
              throw new CustomException('SALESORGCODE is required');
            }
        if (String.isBlank(jd.DISTRIBUTION) ){
              throw new CustomException('DISTRIBUTION is required');
            }
             if (String.isBlank(jd.PLANT_CODE) ){
              throw new CustomException('PLANT_CODE is required');
            }
             if (String.isNotBlank(jd.SFDC_ID) ){
            obj.Id=jd.SFDC_ID;
            }


        obj.Sales_Org_Code__c=soMap.get(jd.SALESORGCODE).id;
        obj.Distribution_Channel__c=dcMap.get(jd.DISTRIBUTION).id;
        obj.Plant_Code__c=pltMap.get(jd.PLANT_CODE).id;


        masterMap.put(uniqStr,obj);
        
        } catch (Exception e) {

                    row = new Map<String,String>();
                     row.put('ERR_MSG',e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString());
                     row.put('Status','Failed' );
                     row.put('Code',uniqStr);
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

    
public static List<SalesAreaAndPlantMasterJson> parse(String json){
		return (List<SalesAreaAndPlantMasterJson>) System.JSON.deserialize(json, List<SalesAreaAndPlantMasterJson>.class);
	}



   
	class SalesAreaAndPlantMasterJson {
		public String SFDC_ID;	//
		public String SALESORGCODE;	//01
		public String DISTRIBUTION;	//Produktsparte 01
        public String PLANT_CODE;	//Produktsparte 01
	}


}