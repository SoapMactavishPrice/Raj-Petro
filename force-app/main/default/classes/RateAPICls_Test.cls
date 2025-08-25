@IsTest
public class RateAPICls_Test {
    public class Mock implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
           // if (req.getEndpoint().endsWith('/services/apexrest/Opportunity')) {
                
                
                String sta = 'OK';
                String js = '[{"FROM_CURRENCY":"INR","TO_CURRENCY":"INR","VALID_FROM":"","RATE":"82.77000"}]';
                HTTPResponse res = new HTTPResponse();
               // res.setEndpoint('http://13.201.205.110:8040/sap/bc/abap/ZEXCHANGE_RATE/EX/?sap-client=444&DATE=');
                res.setBody(js);
                res.setHeader('Content-Type', 'application/json;charset=utf-8');
                res.setStatusCode(200);
                res.setStatus(sta);
                return res;
                
            //}
            //return null;
        }
    } 
    public static testMethod void test1() {
        
        List<Currency_Exchange_Rate_Master__c> exList = new List <Currency_Exchange_Rate_Master__c>();
         for(Integer i=0;i<1;i++)
         {
             exList.add(new Currency_Exchange_Rate_Master__c(Rate__c = '82.77000', name = 'USD'+i));
         }
        
        insert exList;
        Datetime dt1 = system.today();
        String formattedDate1 = dt1.format('dd-MMM-YYYY');
        String dateString = '';  
        RateAPICls r = new RateAPICls(formattedDate1);
        RateAPICls.getConversionRate(formattedDate1);
        RateAPICls.saveDatedConversionRate(formattedDate1,exList);
        Test.setMock(HttpCalloutMock.class, new Mock());
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setHeader('content-type', 'application/json');
        req.setHeader('Authorization', 'OAuth ' + UserInfo.getSessionId());
        req.setEndpoint('http://13.201.205.110:8040/sap/bc/abap/ZEXCHANGE_RATE/EX/?sap-client=444&DATE=');
        req.setBody('[{"FROM_CURRENCY":"INR","TO_CURRENCY":"INR","VALID_FROM":"","RATE":"82.77000"}]');
        Test.startTest();
        System.enqueueJob(r);
        Test.stopTest(); 
    }

}