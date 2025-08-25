/*******************************************************************************************
* PriceBookAPI.class
* Author    :   Selva
* Purpose   :   Price book master API
* Date      :  02/03/2024   
--------------------------------------------------------------------------------------------
Version     Date            Author          Remarks  
v1          02/03/2024       Selva
=======     ===========     ========        ======================
*******************************************************************************************/
@RestResource(urlMapping = '/PriceBookAPI/*')
global  class PriceBookAPI {
    
    @HttpPost
    global static void doPost() {
        RestResponse response;
        RestRequest request;
        API_log__c apiLog=new API_log__c();
        apiLog.Log_Name__c ='PriceBookAPI';
        
        
        List<PriceBookListJson> jData ;
        map<String,Account> accountList = new map<String,Account>();
        
        map<String,Contact> contactList = new  map<String,Contact>();
        map<String,Address_Information__c> addressInfoList = new  map<String,Address_Information__c>();
        map<String,Customer_Sales_Area_Line_Item__c> cSalesAreaLinList = new  map<String,Customer_Sales_Area_Line_Item__c>();
        map<String,Bank_Information__c> bankInfoList = new  map<String,Bank_Information__c>();
        
        Savepoint sp = Database.setSavepoint();
        try {  
            
            request = RestContext.request;
            response = RestContext.response;
            String jSONRequestBody = request.requestBody.toString().trim();
            if (String.isBlank(jSONRequestBody)) {
                throw new CustomException('No  data found');
                
            }
            System.debug('IjSONRequestBody=' + jSONRequestBody);
            jData = parse(jSONRequestBody);
            System.debug('Json--' + jData);
            //apiLog.Request__c='Total Size ='+jData.size();
            apiLog.Request__c='Total Size ='+jData.size()+'-'+jSONRequestBody;
            
            map<String,PriceBookListJson> responceIdMap =new map<String,PriceBookListJson>();
            
            map<String,String> mapTem =new map<String,String>();

          
            map<String,Product2> prodMap = new  map<String,Product2>();

            List<String> prodList = new List<String>();
            
            for (PriceBookListJson jd : jData) {
               responceIdMap.put(jd.PRICE_BOOK_CODE,jd);
                 for (PRICEBOOK_ENTRY_LIST pe : jd.PRICEBOOK_ENTRY_LIST) {
                 prodList.add(pe.PRODUCT_CODE);
                 
                 }
                
                // companyCode.add(jd.COCODE);
                // slorgList.add(jd.SALES_ORG);
                // disChlList.add(jd.DISTR_CHL);
                // divList.add(jd.DIVISION);
                // plantCode.add(jd.DELIVERY_PLANT);
                
            }

             List<Base_UOM_Master__c> baseList= new List<Base_UOM_Master__c>();
            baseList = [SELECT ID,Base_Code__c,Type__c FROM Base_UOM_Master__c ];//WHERE Base_Code__c IN : bUomCodeList];
            
            Map<String,Base_UOM_Master__c> baseUomMap = new  Map<String,Base_UOM_Master__c>();
            Map<String,Base_UOM_Master__c> wtUomMap = new  Map<String,Base_UOM_Master__c>();
            
            for (Base_UOM_Master__c va : baseList) {
			     System.debug('va.'+va.Base_Code__c);
                
                if (va.Type__c=='Base UOM') {
                    baseUomMap.put(va.Base_Code__c,va);
                    
                }
                if (va.Type__c=='Wt UOM') {
                    wtUomMap.put(va.Base_Code__c,va);
                    
                }
                  
            }

            Pricebook2 standardPriceBook = [ SELECT Id FROM Pricebook2 WHERE isStandard = true LIMIT 1];

            List<Product2> p2List = new List<Product2>();
            p2List = [SELECT ID,ProductCode FROM Product2 WHERE ProductCode IN:prodList ];

            for (Product2 pcode : p2List) {
                prodMap.put(pcode.ProductCode,pcode);
            }

            map<String,Pricebook2> pbkMap = new  map<String,Pricebook2>();

               for (PriceBookListJson jd : jData) {

               

               Pricebook2 pbk = new Pricebook2();

               if (jd.TYPE=='C') {
               pbk.Name=jd.PRICEBOOK_NAME;
               pbk.Description=jd.PRICE_BOOK_DESC;
               pbk.IsActive=jd.IS_ACTIVE;
               //pbk.IsStandard=jd.IS_STANDERED;
               pbk.Price_List_Code__c=jd.PRICE_BOOK_CODE;
                
               }
               pbkMap.put(jd.PRICE_BOOK_CODE,pbk);

               }

               upsert pbkMap.values();


               Map<String,PricebookEntry> priceEntry = new  Map<String,PricebookEntry>();

                List<PricebookEntry> pkEntryList = new List<PricebookEntry>();
                 List<UOM_Pricelist__c> uomPriceList = new List<UOM_Pricelist__c>();


               for (PriceBookListJson jd : jData){


               for (PRICEBOOK_ENTRY_LIST pe : jd.PRICEBOOK_ENTRY_LIST) {
                  PricebookEntry pkEntry = new PricebookEntry();
                pkEntry.Pricebook2Id = pbkMap.get(jd.PRICE_BOOK_CODE).id;
                pkEntry.Product2Id =prodMap.get(pe.PRODUCT_CODE).id;
                if (String.isNotBlank(pe.LIST_PRICE) ) {
                  pkEntry.UnitPrice =Decimal.valueOf(pe.LIST_PRICE);
                  
                }
               
                    //pkEntry.UseStandardPrice = false;
                    pkEntry.IsActive = pe.IS_ACTIVE;
                    pkEntry.CurrencyIsoCode=pe.CURRENCY_CODE;

                    pkEntryList.add(pkEntry);
                
               }


                for (UOM_PRICE_LIST uom : jd.UOM_PRICE_LIST) {
                    UOM_Pricelist__c uomPrice = new UOM_Pricelist__c();
                    uomPrice.Item_Master__c =prodMap.get(uom.PRODUCT_CODE).id;
                    uomPrice.Base_Price__c =Decimal.valueOf(uom.PRICE);
                    uomPrice.UOM_Name__c =baseUomMap.get(uom.UOM).id;
                    uomPrice.CurrencyIsoCode =uom.CURRENCY_CODE;
                    uomPrice.Price_List__c =pbkMap.get(jd.PRICE_BOOK_CODE).id;

                    //uomPrice.put(pkEntry);
                    uomPriceList.add(uomPrice);
                
               }

             


               }


            upsert pkEntryList;
            upsert uomPriceList;
               
            
            response.statusCode=200;
          
            response.responseBody=Blob.valueOf(JSON.serialize(jData));
            apiLog.Status__c='Success';
            // response.responseBody=
        } catch (Exception e) {
            Database.RollBack(sp);
            apiLog.Exception_Description__c=e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString();
            apiLog.Status__c='Failed';
            response.statusCode=201;
            response.responseBody=Blob.valueOf('{"ERR_MSG":"'+apiLog.Exception_Description__c+'","Status":"Failed"}');
        }
        finally{
            
            INSERT apiLog; 
        }
        
    }


    public static List< PriceBookListJson> parse(String json){
		return (List< PriceBookListJson>) System.JSON.deserialize(json, List< PriceBookListJson>.class);
	}
    
    //
    //Generated by AdminBooster
    //
    //
//Generated by AdminBooster
//
class  PriceBookListJson {
		public String TYPE;	//C
		public String SFDC_ID;	//
		public String PRICE_BOOK_CODE;	//
		public String PRICEBOOK_NAME;	//STANDARED_PRICE_BOOK
		public String PRICE_BOOK_DESC;	//
		public boolean IS_ACTIVE;
		public boolean IS_STANDERED;
		public PRICEBOOK_ENTRY_LIST[] PRICEBOOK_ENTRY_LIST;
		public UOM_PRICE_LIST[] UOM_PRICE_LIST;
		public CUSTOMER_LIST[] CUSTOMER_LIST;
	}

	class PRICEBOOK_ENTRY_LIST {
		public String PRICE_BOOK_CODE;	//
		public String PRODUCT_CODE;	//
		public String LIST_PRICE;	//
		public String CURRENCY_CODE;	//
        public boolean IS_ACTIVE;

	}
	class UOM_PRICE_LIST {
		public String PRICE_BOOK_CODE;	//
		public String PRODUCT_CODE;	//
		public String PRICE;	//
		public String UOM;	//
		public String CURRENCY_CODE;	//
	}
	class CUSTOMER_LIST {
		public String CUSTOMER_CODE;	//
		public String ISACTIVE;	//
		public String PRICE_BOOK_CODE;	//
	}
	
   
}