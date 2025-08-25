public class RateAPICls implements Queueable{
    private String dateString; // Define instance variables to hold parameters
    // Constructor to initialize the parameters
    public RateAPICls(String dateStr) {
        this.dateString = dateStr;
        
    }
    public void execute(QueueableContext context) {
        RateAPICls.getConversionRate(this.dateString);
    }
    //=======================================
    
    @future(callout=true)
    public static void getConversionRate(String dateString){
        
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='CurrencyRateAPI';
        HttpResponse resp;
        try {
            
            // Datetime dateTimeValue = Datetime.parse('dd-MM-yyyy', dateString);
            // Date dateValue = dateTimeValue.date();
            //String requestBody=  '{"Effective_Date":"'+dateString+'"}';   //'{"Effective_Date": "28-08-2023"}';
            
            apiLog.Request__c='ExchangeRate';
            resp = HttpUtils.doPostWithBasicAuth('ExchangeRate', dateString, label.SAP_username, label.SAP_password); 
            
            apiLog.Status__c=String.valueOf(resp.getStatusCode());
            system.debug('=====GL Rates Response======='+resp.getBody());
            string results='';
            
            /**Currency of ORG**/
            List<String> currencyTypeList =UtilityCls.getCurrencyTypeList();
            
            if(resp.getStatusCode() == 200) {
                /*Map<String, Object> jsonMap = (Map<String, Object>)JSON.deserializeUntyped(resp.getBody());
                List<Object> currencyList = (List<Object>)jsonMap.get('CURRENCY');*/
                
                List<IntegrationRequestBuilder.RateJson> soResponseList=IntegrationRequestBuilder.parse(resp.getBody());
                
                Set<String> unique_ids=new Set<String>();
                for (IntegrationRequestBuilder.RateJson rData : soResponseList) {
                    unique_ids.add(rData.VALID_FROM+'-'+rData.FROM_CURRENCY);
                }
                List<Currency_Exchange_Rate_Master__c> obj_cerm=new List<Currency_Exchange_Rate_Master__c>();
                obj_cerm=[SELECT Id,Name,From_Currency__c,Rate__c,CurrencyIsoCode,To_Currency__c,Valid_From__c,Unique__c FROM Currency_Exchange_Rate_Master__c WHERE Unique__c IN:unique_ids];
                Map<String,String> mp=new Map<String,String>();
                for(Currency_Exchange_Rate_Master__c row:obj_cerm){
                    mp.put(row.Unique__c,row.Id);
                }
                
                Integer i=0;
                List<Object> recordList = new  List<Object>();
                List<Currency_Exchange_Rate_Master__c> obj_cerm_v1=new List<Currency_Exchange_Rate_Master__c>();
                
                for (IntegrationRequestBuilder.RateJson rData : soResponseList) {
                    
                    //Map<String, Object> currencyInfo = (Map<String, Object>)rData;
                    
                    // Extract individual values using their keys
                    String FROM_CURRENCY = rData.FROM_CURRENCY;             // "AED"
                    String TO_CURRENCY = rData.TO_CURRENCY;                  // "EUR"
                    String CONVERSION_DATE = rData.VALID_FROM;      // "2023-07-28"
                    Decimal CONVERSION_RATE = Decimal.valueOf(rData.RATE); // 0.21645021645021645021645021645021645022
                    
                    // Convert the date string to a Date object (optional)
                    //  Date conversionDate = Date.valueOf(conversionDateStr);
                    //if (currencyTypeList.contains(TO_CURRENCY)) {
                    if (FROM_CURRENCY =='INR') {
                        map<String,String> mapAttField= new Map<String,String>();
                        mapAttField.put('type', 'DatedConversionRate');
                        mapAttField.put('referenceId','referenceId_'+i);
                        
                        map<String,Object> mapRecord= new Map<String,Object>();
                        mapRecord.put('attributes', mapAttField);
                        mapRecord.put('IsoCode', TO_CURRENCY);
                        mapRecord.put('ConversionRate',CONVERSION_RATE);
                        mapRecord.put('StartDate',CONVERSION_DATE);
                        recordList.add(mapRecord);
                        i++;
                    }
                    if (TO_CURRENCY =='INR') {
                        Currency_Exchange_Rate_Master__c cobj=new Currency_Exchange_Rate_Master__c();
                        if(mp.get(CONVERSION_DATE+'-'+FROM_CURRENCY)!=null){
                            cobj.Id=mp.get(CONVERSION_DATE+'-'+FROM_CURRENCY);
                        }
                        cobj.Name=FROM_CURRENCY;
                        cobj.From_Currency__c=FROM_CURRENCY;
                        cobj.CurrencyIsoCode=FROM_CURRENCY;
                        cobj.Rate__c=String.valueOf(CONVERSION_RATE);
                        cobj.Valid_From__c=CONVERSION_DATE;
                        obj_cerm_v1.add(cobj);
                    }
                    
                    
                }
               
                if (recordList.size() > 0) {
                    map<String,Object> mapExchangeRate=new map<String,Object>();
                    mapExchangeRate.put('records', recordList);
                    saveDatedConversionRate(JSON.serialize(mapExchangeRate),obj_cerm_v1);
                }
            }
            
        } catch (Exception e) {
            
            
        }finally{
            insert apiLog;            
        }
        
    }
    
    
    
    //=========================================
    
    //To save DatedConversionRate in SFDC 
    public static HttpResponse saveDatedConversionRate(String requestBody,List<Currency_Exchange_Rate_Master__c> obj_cerm_v1){
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='SaveCurrencyRateAPI';
        HttpResponse resp;
        
        
        try {
            
            System.debug(requestBody);
            
            String   SF_SAVE_CURRENCY_RATE  =  URL.getOrgDomainUrl().toExternalForm() + label.SF_SAVE_CURRENCY_RATE;
            
            String   SF_OAUTH_TOKEN  =  UserInfo.getSessionId();
            
            
            apiLog.Request__c=requestBody;
            resp = HttpUtils.doPostWithOAuth(SF_SAVE_CURRENCY_RATE, requestBody,SF_OAUTH_TOKEN);
            if(obj_cerm_v1.size()>0){
                UPSERT obj_cerm_v1;
            }
            
            apiLog.Response_Code__c=String.valueOf(resp.getStatusCode());
            apiLog.Status__c=resp.getStatus();
            apiLog.Response__c=resp.getBody();
            
            if (resp.getStatusCode()!=200 && resp.getStatusCode()!=201) {
                throw new CustomException('Error: HttpStatus : '+resp.getStatus() +', HttpStatusCode :'+resp.getStatusCode());
            }
            
        } catch (CustomException e) {
            apiLog.Exception_Description__c=e.getCause()+e.getStackTraceString();
            
        } 
        catch (Exception e) {
            apiLog.Exception_Description__c=e.getCause()+e.getStackTraceString();
            
        }
        finally{
            insert apiLog;
        }
        
        return resp;
        
    }
    
}