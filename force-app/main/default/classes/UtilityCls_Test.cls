@IsTest
public class UtilityCls_Test {
    public static testmethod void test1(){
            
       Test.startTest();
         User u1 = new User(
            Alias = 'testu',
            Email = 'test@akshareducation.com',
            EmailEncodingKey = 'UTF-8',
            LastName = 'Test',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            TimeZoneSidKey='America/Los_Angeles',
            ProfileId = [Select Id from Profile where Name = 'System Administrator'].Id,
            SAP_User_Id__c = '0005100195',
            UserName='test@akshareducation.com'
        );
        INSERT u1;
           
        Pricebook2 pcb1 = new Pricebook2();
        pcb1.Name = 'Raj Petro Export Price Book';
        pcb1.IsActive = true;
        pcb1.Description = 'Raj Petro Export Price Book';
        insert pcb1;
           
        Pricebook2 pcb = new Pricebook2();
        pcb.Name = 'Raj Petro Domestic Price Book';
        pcb.IsActive = true;
        pcb.Description = 'Raj Petro Domestic Price Book';
        insert pcb;
           
        Company_Master__c cm = new Company_Master__c();
        cm.Name = 'Raj Petro Specilities';
        cm.Company_Code__c = '1000';
        Insert cm;
           
        Account testAccount = new Account();
		testAccount.Name='Test Account' ;
        testAccount.Price_Book__c = pcb.id;
        testAccount.Price_Group__c = '91';
        testAccount.Account_Group__c = 'ZEXP';
		insert testAccount;
           
        Account testAccount1 = new Account();
		testAccount1.Name='Test Account' ;
        testAccount1.Price_Book__c = pcb1.id;
        testAccount1.Price_Group__c = '91';
        testAccount1.Account_Group__c = 'ZEXP';
		insert testAccount1;

		Contact cont = new Contact();
		cont.FirstName='Test';
		cont.LastName='Test';
		cont.Accountid= testAccount.id;
		insert cont;
        
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/accountMaster/';

        String js='[{"TYPE":"C","SFDC_ID":"","DOC_NUM":"","CUSTOMER_NO":"0005100139","CHRT_ACCTS":"1000","COCODE":"1000","SALES_ORG":"2000","DISTR_CHL":"90","DIVISION":"90","CUST_ACCT_GROUP":"ZEXP","ACCOUNT_GROUP_C":"","TITLE":"M/S","TITLE_C":"","CUST_NAME":"EXPRESS COMPANY LTD","ADDRESS":"0000050434","URL":"","CURRENCY1":"USD","C_TELEPHONE1":"+254-20-2613245","C_TELEPHONE2":"","EMAIL":"","C_STREET":"P.O Box 18809","STREET2":"-300","STREET":"","HOUSE_NO":"","POST_CODE":"","CITY":"Nairobi","COUNTRY":"KE","REGION":"","CURRNCY":"","TAXNO3":"","TAX_CLASS":"E","GST_TYPE_C":"","PARAM_VALUE":"AACCS4923P","INCOTERMS":"CFR","INCO_TERM_1_C":"","INCOTERMS2":"Inclusive","DELIVERY_PLANT":"2000","PAYT_TERMS":"Z026","TERMS_OF_PAYMENT_C":"30% Payt by adv, Bal 70% fax c","CRED_LIMIT":1.00,"INDUSTRY":"","INDUSTRY_C":"","INSTR_KEY":"","SALES_DISTRICT":"00001","SALES_DISTRICT_C":"Africa","SALES_OFF":"2000","SALES_OFFICE_C":"Raj - Silvasa Plant","SALES_GRP":"100","SALES_GROUP_C":"Chennai","CUSTGROUP":"11","CUST_PRICE_GROUP_C":"Order to Order","ABC_CLASS":"","PRICEGRP":"","PRICE_GROUP_C":"","PRICE_LIST":"02","CUSTSTATGR":"1","INVOIC_DAT":"","INVLISTSCH":"","RECON_ACCT":"510002","RECON_ACCOUNT__C":"Sundry Debtors Exports","EXRATETYPE":"EXPC","EXCH_RATE_TYPE_C":"Export Customes Rate","CONTACT_LIST":[{"C_SFDCID":"","CUSTOMER_NO":"0005100139","FIRST_NAME":"EXPRESS COMPANY LTD","LAST_NAME":"","C_TELEPHONE1":"+254-20-2613245","EMAIL":"","PARTNERFN":"ZL","TITLE":"M/S","TITLE_C":"","CITY":"Nairobi","STATE":"","REGION":"","POST_CODE":""}],"PARTNERFUNCTION_LIST":[{"P_SFDCID":"","CUSTOMER_NO":"0005100139","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"SP","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EXPRESS COMPANY LTD","NAME2":"","NAME3":"","CITY1":"Nairobi","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"00001","COUNTRY":"KE","TAXNO3":"","TAX_CLASS":"E","GST_TYPE_C":"","PARAM_VALUE":"AACCS4923P"},{"P_SFDCID":"","CUSTOMER_NO":"0005100139","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"BP","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EXPRESS COMPANY LTD","NAME2":"","NAME3":"","CITY1":"Nairobi","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"0005100139","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"PY","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EXPRESS COMPANY LTD","NAME2":"","NAME3":"","CITY1":"Nairobi","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"0005100139","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"SH","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EXPRESS COMPANY LTD","NAME2":"","NAME3":"","CITY1":"Nairobi","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"YC","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EXPRESS COMPANY LTD","NAME2":"","NAME3":"","CITY1":"Nairobi","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"ZE","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EXPRESS COMPANY LTD","NAME2":"","NAME3":"","CITY1":"Nairobi","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"ZL","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EXPRESS COMPANY LTD","NAME2":"","NAME3":"","CITY1":"Nairobi","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""}],"SALES_AREA":[{"S_SFDCID":"","CUSTOMER_NO":"0005100139","DOC_NUM":"","SALES_ORG":"2000","DISTR_CHL":"90","DIVISION":"90"}],"CONTACT_PERSON":[{"CP_SFDCID":"","FIRST_NAME":".","LAST_NAME":"Mr.Velayudhan","MOBILE":"","EMAIL_ID":"","ROLE_FUNCTION":"","TITLE":"","DEPARTMENT":"","TELEPHONE_1":"","PERSONAL_EMAIL":"","DOB":"0000-00-00","CONTACT_ADDRESS":"","CONTACT_CITY":"","CONTACT_STATE":"","CONTACT_COUNTRY":"","CONTACT_ZIP":"","CONTACT_POSTCODE":""}],"BANK_DETAILS":[{"B_SFDCID":"","CUSTOMER_NO":"0005100139","BANK_KEY":"","BANKL":"","BANKNAME":"","BANKBRANCH":"","BANK_ACC_NO":""}]}]';
        string js1= '[{"TYPE":"C","SFDC_ID":"","DOC_NUM":"","CUSTOMER_NO":"0005100195","CHRT_ACCTS":"1000","COCODE":"1000","SALES_ORG":"2000","DISTR_CHL":"90","DIVISION":"90","CUST_ACCT_GROUP":"ZEXP","ACCOUNT_GROUP_C":"","TITLE":"M/S","TITLE_C":"","CUST_NAME":"EURL SEA TRADE INTERNATIOAL CO","ADDRESS":"0000050602","URL":"","CURRENCY1":"USD","C_TELEPHONE1":"","C_TELEPHONE2":"","EMAIL":"","C_STREET":"AD:01,COOP SAFCI ZONE AISSAT","STREET2":"MUSTAPHA","STREET":"","HOUSE_NO":"","POST_CODE":"","CITY":"","COUNTRY":"DZ","REGION":"","CURRNCY":"","TAXNO3":"","TAX_CLASS":"E","GST_TYPE_C":"","PARAM_VALUE":"AACCS4923P","INCOTERMS":"CFR","INCO_TERM_1_C":"","INCOTERMS2":"Inclusive","DELIVERY_PLANT":"1000","PAYT_TERMS":"Z039","TERMS_OF_PAYMENT_C":"100% Irrcvble LC Pyt at 10 D","CRED_LIMIT":1.00,"INDUSTRY":"","INDUSTRY_C":"","INSTR_KEY":"","SALES_DISTRICT":"00001","SALES_DISTRICT_C":"Africa","SALES_OFF":"1000","SALES_OFFICE_C":"Raj - Manali Plant","SALES_GRP":"100","SALES_GROUP_C":"Chennai","CUSTGROUP":"06","CUST_PRICE_GROUP_C":"Manufacturer","ABC_CLASS":"","PRICEGRP":"","PRICE_GROUP_C":"","PRICE_LIST":"02","CUSTSTATGR":"1","INVOIC_DAT":"","INVLISTSCH":"","RECON_ACCT":"510002","RECON_ACCOUNT__C":"Sundry Debtors Exports","EXRATETYPE":"EXPC","EXCH_RATE_TYPE_C":"Export Customes Rate","CONTACT_LIST":[{"C_SFDCID":"","CUSTOMER_NO":"0005100195","FIRST_NAME":"EURL SEA TRADE INTERNATIOAL CO","LAST_NAME":"","C_TELEPHONE1":"","EMAIL":"","PARTNERFN":"ZL","TITLE":"M/S","TITLE_C":"","CITY":"","STATE":"","REGION":"","POST_CODE":""}],"PARTNERFUNCTION_LIST":[{"P_SFDCID":"","CUSTOMER_NO":"0005100195","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"SP","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"00001","COUNTRY":"DZ","TAXNO3":"","TAX_CLASS":"E","GST_TYPE_C":"","PARAM_VALUE":"AACCS4923P"},{"P_SFDCID":"","CUSTOMER_NO":"0005100195","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"BP","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"0005100195","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"PY","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"0005100195","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"SH","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"YC","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"0005600102","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"YU","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"ZE","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""},{"P_SFDCID":"","CUSTOMER_NO":"","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","PARTNERFN":"ZL","PARTNER_COUNT":0,"ADDR_VER":"","CAREOF":"","NAME":"EURL SEA TRADE INTERNATIOAL COMPANY","NAME2":"","NAME3":"","CITY1":"","POSTL_CODE":"","DISTRICT":"","STATE":"","REGION":"","COUNTRY":"","TAXNO3":"","TAX_CLASS":"","GST_TYPE_C":"","PARAM_VALUE":""}],"SALES_AREA":[{"S_SFDCID":"","CUSTOMER_NO":"0005100195","DOC_NUM":"","SALES_ORG":"2000","DISTR_CHL":"90","DIVISION":"90"}],"CONTACT_PERSON":[{"CP_SFDCID":"","FIRST_NAME":".","LAST_NAME":".","MOBILE":"","EMAIL_ID":"","ROLE_FUNCTION":"","TITLE":"","DEPARTMENT":"","TELEPHONE_1":"","PERSONAL_EMAIL":"","DOB":"0000-00-00","CONTACT_ADDRESS":"","CONTACT_CITY":"","CONTACT_STATE":"","CONTACT_COUNTRY":"","CONTACT_ZIP":"","CONTACT_POSTCODE":""}],"BANK_DETAILS":[{"B_SFDCID":"","CUSTOMER_NO":"0005100195","BANK_KEY":"","BANKL":"","BANKNAME":"","BANKBRANCH":"","BANK_ACC_NO":""}]}]';
        req.requestBody = Blob.valueof(js1);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
        
        AccountMasterAPI.parse(js);
        AccountMasterAPI.doPost();
        
        String obj = 'Order';
        String rec = 'Export';
        
        UtilityCls uti = new UtilityCls();
        UtilityCls.getCorporateCurrencyType();
        UtilityCls.getCurrencyTypeList();
        UtilityCls.getRecordTypeId(obj,rec);
        Test.stopTest();     

        }
}