@RestResource(urlMapping='/SaleOrder')
global class SaleOrder {
    
    @HttpPost
    global static void doPost() {
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c = 'Dometic SaleOrder';
        
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        //Savepoint sp = Database.setSavepoint(); // <<<<<<<<<<<<
        Order ord = new Order();
        try {
            String reqBody = req.requestBody.toString();
            apiLog.Request__c= reqBody;
            
            IntegrationRequestBuilder.SORequest soRequest = (IntegrationRequestBuilder.SORequest) System.JSON.deserialize(reqBody, IntegrationRequestBuilder.SORequest.class);
            System.debug('deserialized JSON ' + soRequest.CUSTOMER_NO);
            System.debug('Serilas JSON ' + JSON.serialize(soRequest.SALES_EXECUTIVE));
            
            Set<String> productCodes_v1 = new Set<String>();
            for(IntegrationRequestBuilder.cls_ITEMS item : soRequest.ITEMS) {
                productCodes_v1.add(item.MATERIAL);
            }
            
            Map<String, Product2> product2Map_v1 = new Map<String, Product2>();
            for(Product2 product : [SELECT Id, ProductCode,Material_Group_1__c FROM Product2 WHERE ProductCode IN :productCodes_v1]) {
                product2Map_v1.put(product.ProductCode, product);
            }
            if(product2Map_v1.size()>0){
                List<Account> acc = new List<Account>();
              //  acc=[SELECT Id, SAP_Customer_Code__c FROM Account WHERE SAP_Customer_Code__c = :soRequest.CUSTOMER_NO];
                acc=[SELECT Id,Name,SAP_Customer_Code__c FROM Account WHERE Id IN (SELECT AccountId FROM Contact) AND SAP_Customer_Code__c = :soRequest.CUSTOMER_NO]; 
                if(acc.size()>0){
                    List<User> user = new List<User>();
                    user =[SELECT Id, SAP_User_Id__c FROM User WHERE SAP_User_Id__c = :soRequest.SALES_EXECUTIVE];
                    if(user.size()==0){  user =[SELECT Id FROM User WHERE Id = :Label.Dummy_User];
                       
                    }
                    if(user.size()>0){
                        Sales_Organisation__c so = [SELECT Id, Name FROM Sales_Organisation__c WHERE Name = :soRequest.SALES_ORG];
                        Distribution_Channel__c dc = [SELECT Id, Distribution_Code__c FROM Distribution_Channel__c WHERE Distribution_Code__c = :soRequest.DISTR_CHANN];
                        Division__c div = [SELECT Id, Division_Code__c FROM Division__c WHERE Division_Code__c = :soRequest.DIVISION];
                        Map<String, Bank_Information__c> bankInfos = new Map<String, Bank_Information__c>();
                        
                        SBU__c sbu=new SBU__c();
                        sbu=[SELECT Id,Distribution_Channel__c,Distribution_Code__c,Division__c,Division_Code__c,Sales_Organizations__c,Sales_Organization_Code__c,
                             SBU_Code__c FROM SBU__c  WHERE Sales_Organizations__c=:so.Id AND Distribution_Channel__c=:dc.Id AND Division__c=:div.Id];
                        System.debug('sbu==>'+sbu);
                        System.debug('sbu code==>'+sbu.SBU_Code__c);
                        
                        /* SBU Ended */
                        
                        for(Bank_Information__c bankInfo : [SELECT Id, Name FROM Bank_Information__c WHERE Name = :soRequest.CUST_BANK OR Name = :soRequest.PLANT_BANK]) {  bankInfos.put(bankInfo.Name, bankInfo);
                           
                        }
                        if(String.isNotBlank(soRequest.SFDC_ID)) {
                            ord.Id = soRequest.SFDC_ID;
                        }
                        // ord.Level_2__c = soRequest.L2 == 'APPROVED';
                        ord.Contact_Name__c=[SELECT Id FROM Contact WHERE AccountId=:acc[0].Id AND Is_Prmary__c=true].Id;
                        ord.Sales_Organisation__c=so.Id;
                        ord.Sales_Executive__c=user[0].Id;
                        ord.SAP_Doc_no__c = soRequest.DOC_NUM;
                        ord.Name = soRequest.DOC_NUM;
                        ord.AccountId = acc[0].Id;
                        ord.Order_Type__c = soRequest.SALES_DOC_TYPE;
                        ord.Distribution_Channel__c = dc.Id;
                        ord.Division__c = div.Id;
                        ord.PoNumber = soRequest.CUST_PURC_NO;
                        ord.Payment_Terms__c = soRequest.PMNTRMS;
                        ord.Inco_Terms__c = soRequest.INCOTERMS1;
                        ord.Inco_Remark__c = soRequest.INCOTERMS2;
                        ord.Order_Reason__c = soRequest.ORD_REASON;
                        ord.Sales_office__c = soRequest.SALES_OFF;
                        ord.Sales_Group__c = soRequest.SALES_GRP;
                        ord.SBU1__c=sbu.SBU_Code__c;
                        System.debug('ord.SBU ==> '+ord.SBU1__c);
                        // if(String.isNotBlank(soRequest.VALID_FROM)) {
                        //     ord.Valid_from__c = DateTime.valueOf(soRequest.VALID_FROM).date();
                        // }
                        // if(String.isNotBlank(soRequest.VALID_TO)) {
                        //     ord.Valid_To__c = DateTime.valueOf(soRequest.VALID_TO).date();
                        // }
                        if(String.isNotBlank(soRequest.PO_DATE)) {
                            ord.PoDate = Date.valueOf(soRequest.PO_DATE);
                        }
                        ord.CurrencyIsoCode = soRequest.DOCUMENT_CURRENCY;
                        //Added by Sourav 
                        if(String.isNotBlank(soRequest.SALE_DATE_A)) { ord.approval_status_by_sales__c = Date.valueOf(soRequest.SALE_DATE_A);
                           
                        }
                        
                         if(String.isNotBlank(soRequest.CRCO_DATE)) { ord.Approval_status_by_credit_control__c = Date.valueOf(soRequest.CRCO_DATE);
                            
                        }
                        
                        if(String.isNotBlank(soRequest.APPL_DATE)) {  ord.Overall_approval_date__c = Date.valueOf(soRequest.APPL_DATE);
                           
                        }
                        
                        if(String.isNotBlank(soRequest.APPL_STA)) { ord.Overall_Approval_Status__c = String.valueOf(soRequest.APPL_STA);
                            
                        }
                        
                        //Sourav
                        
                        
                        ord.Exchange_Rate__c = soRequest.EXCHG_RATE;
                        if(String.isNotBlank(soRequest.REQD_DEL_DATE)) {
                            ord.Reqd_Del_Date__c = Date.valueOf(soRequest.REQD_DEL_DATE);
                        }
                        ord.Port_of_Discharge__c = soRequest.PORT_DICRG;
                        ord.Port_of_Destination__c = soRequest.PORT_DEST;
                        if(String.isNotBlank(soRequest.PKT_TYPE)) {  ord.Pack_Type__c = soRequest.PKT_TYPE;
                           
                        }
                        // ord.Palletization__c = soRequest.PALLET == 'YES';
                        if(String.isNotBlank(soRequest.CUST_BANK) && bankInfos.containsKey(soRequest.CUST_BANK)) {  ord.Customer_Bank_Detail__c = bankInfos.get(soRequest.CUST_BANK).Id;
                           
                        }
                        if(String.isNotBlank(soRequest.PLANT_BANK) && bankInfos.containsKey(soRequest.PLANT_BANK)) {  ord.Plant_Bank_Detail__c = bankInfos.get(soRequest.PLANT_BANK).Id;
                           
                        }
                        if(String.isNotBlank(soRequest.DOC_SENT)) { ord.Document_Send__c = Decimal.valueOf(soRequest.DOC_SENT);
                            
                        }
                        ord.EffectiveDate = System.today();
                        ord.PoNumber = soRequest.CUST_PURC_NO;
                        ord.Status='Sale Order Created';
                        Pricebook2 pbk1 =[ SELECT IsActive ,Description, IsStandard, Id, Name, SystemModstamp FROM Pricebook2 WHERE IsActive=True and Name='Raj Petro Domestic Price Book' ];
                        ord.Pricebook2Id =pbk1.Id;
                        System.debug('ord ' + ord.Pricebook2Id);
                        UPSERT ord;
                        
                        ord.Delivery_Status__c=soRequest.DEL_STATUS;
                        ord.Overall_Status__c=soRequest.OVER_STATUS;
                        ord.Overall_delivery_status__c=soRequest.O_DEL_STAS;
                        ord.Credit_Status_v1__c=soRequest.CR_STATUS;
                        ord.User_Status__c=soRequest.USER_STATUS;
                        //update order status 
                        if(soRequest.DEL_STATUS=='Not delivered'){
                            
                            if(soRequest.OVER_STATUS=='Completed' && soRequest.O_DEL_STAS=='Completed'){  ord.Status='Dispatched_Cancelled';
                               
                            }
                            if(soRequest.OVER_STATUS=='Being processed' ){ if((soRequest.CR_STATUS=='Released' || soRequest.CR_STATUS=='Approved') && soRequest.USER_STATUS=='0002'){  ord.Status='Credit Check passed';
                                   
                                
                                }
                                if((soRequest.CR_STATUS=='Not approved' || soRequest.CR_STATUS=='Not performed') && soRequest.USER_STATUS=='0002'){
                                    ord.Status='Sales Head Approved';
                                    ord.Level_1__c=true;
                                    ord.Level_2__c=true;
                                    ord.Level_3__c=false;
                                    ord.Approval_Status__c='Submitted';
                                }
                                if((soRequest.CR_STATUS=='Not approved' || soRequest.CR_STATUS=='Not performed') && soRequest.USER_STATUS=='0001'){
                                    ord.Status='Sale Order Created';
                                    ord.Level_2__c=false;
                                    ord.Level_3__c=false;
                                    ord.Credit_Status__c='';  
                                }
                                if((soRequest.CR_STATUS=='Released' || soRequest.CR_STATUS=='Approved') && soRequest.USER_STATUS=='0001'){
                                    ord.Status='Sale Order Created';
                                    ord.Level_2__c=false;
                                    ord.Level_3__c=false;
                                    ord.Credit_Status__c='';  
                                }
                            }
                            
                        }
                        if(soRequest.DEL_STATUS=='Fully delivered'){ ord.Status='Dispatched';
                            
                        }
                        
                        if(soRequest.DEL_STATUS=='Partially delivered' ){
                            if( soRequest.OVER_STATUS=='Completed' && soRequest.O_DEL_STAS=='Completed'){
                                ord.Status='Dispatched';
                            }
                            if(soRequest.OVER_STATUS=='Being processed'){
                                ord.Status='Partially Dispatched';
                            }
                        }
                        
                        if(soRequest.DEL_STATUS=='' && soRequest.OVER_STATUS=='Completed'){  ord.Status='Completed';
                           
                        }
                        
                        if((soRequest.OVER_STATUS=='' || soRequest.OVER_STATUS=='Open') && (soRequest.CR_STATUS=='Not approved' || soRequest.CR_STATUS=='Not performed') && soRequest.USER_STATUS=='0002'){
                            ord.Status='Sales Head Approved';
                            ord.Level_1__c=true;
                            ord.Level_2__c=true;
                            ord.Level_3__c=false;
                            ord.Approval_Status__c='Submitted';
                        }
                        if((soRequest.OVER_STATUS=='' || soRequest.OVER_STATUS=='Open') && (soRequest.CR_STATUS=='Not approved' || soRequest.CR_STATUS=='Not performed') && soRequest.USER_STATUS=='0001'){
                            ord.Status='Sale Order Created';
                            ord.Level_2__c=false;
                            ord.Level_3__c=false;
                            ord.Credit_Status__c='';  
                        }
                        if((soRequest.OVER_STATUS=='' || soRequest.OVER_STATUS=='Open') &&(soRequest.CR_STATUS=='Released' || soRequest.CR_STATUS=='Approved') && soRequest.USER_STATUS=='0001'){
                            ord.Status='Sale Order Created';
                            ord.Level_2__c=false;
                            ord.Level_3__c=false;
                            ord.Credit_Status__c='';  
                        }
                        
                        //Additional Field
                        // ord.Ship_to_Party__c =soRequest.SHIP_TO_PARTY;
                        if(String.isNotBlank(soRequest.ORDER_DATE)) {
                            ord.EffectiveDate = Date.valueOf(soRequest.ORDER_DATE);
                        }
                        ord.Customer_Account_Group__c = soRequest.CUSTOMER_GROUP;
                        ord.Sales_District__c = soRequest.SALES_DISTRICT;
                        ord.Country__c = soRequest.COUNTRY;
                        // ord.Bill_to_Party__c = soRequest.BILL_TO_PARTY;//Save  bill to ship address
                        
                        ord.SAP_Order_Created_By__c=soRequest.CREATED_BY;
                        
                        if(String.isNotBlank(soRequest.BILLING_BLOCK) || String.isNotBlank(soRequest.DELIVERY_BLOCK)) {
                            ord.Status = 'Order on Hold';
                            ord.Order_Clearance_Date__c = System.today();
                            ord.Level_1__c=false;
                            ord.Level_2__c=false;
                            ord.Level_3__c=false;
                            ord.Credit_Status__c='';
                            ord.Approval_Status__c=null;
                            
                            
                            if(String.isNotBlank(ord.Id)) {
                                List<ProcessInstanceWorkitem> pval = [SELECT Id FROM ProcessInstanceWorkItem WHERE ProcessInstance.TargetObjectId =: ord.Id AND ProcessInstance.Status = 'Pending'];
                                if(pval.size() > 0){
                                    Approval.ProcessWorkItemRequest Preq= new Approval.ProcessWorkItemRequest();
                                    Preq.setAction('Reject');
                                    Preq.setWorkItemId(Pval[0].Id);
                                    Approval.ProcessResult result = Approval.process(Preq);
                                }
                            }
                        }
                        
                        
                        //upsert ord;
                        
                        
                        Map<String, Order_Header_Partner_Function__c> existingPartnerFuncMap = new Map<String, Order_Header_Partner_Function__c>();
                        for(Order_Header_Partner_Function__c partnerFunc : [SELECT Id, Order__c, Partner_Code__c, Partner_Function__c FROM Order_Header_Partner_Function__c WHERE Order__c = :ord.Id]) {
                            String key = partnerFunc.Partner_Function__c + partnerFunc.Partner_Code__c;
                            existingPartnerFuncMap.put(key, partnerFunc);
                        }
                        
                        // PartnerList
                        List<Order_Header_Partner_Function__c> partnerFuncList = new List<Order_Header_Partner_Function__c>();
                        for(IntegrationRequestBuilder.cls_PARTNER_LIST partnerFunctionItem : soRequest.PARTNERLIST) {
                            String key = partnerFunctionItem.PARTNER_FUNCTION + partnerFunctionItem.PARTNER_CODE;
                            Order_Header_Partner_Function__c partnerFunc = new Order_Header_Partner_Function__c();
                            if(existingPartnerFuncMap.containsKey(key)) {  partnerFunc.Id = existingPartnerFuncMap.get(key).Id;
                               
                            } else {
                                partnerFunc.Order__c = ord.Id;
                            }
                            partnerFunc.Name = partnerFunctionItem.PARTNER_NAME;
                            partnerFunc.Partner_code__c = partnerFunctionItem.PARTNER_CODE;
                            partnerFunc.Partner_function__c = partnerFunctionItem.PARTNER_FUNCTION;
                            partnerFuncList.add(partnerFunc);
                        }
                        
                        upsert partnerFuncList;
                        
                        Map<String, Order_Header_Partner_Function__c> partnerFunctionMap = new Map<String, Order_Header_Partner_Function__c>();
                        for(Order_Header_Partner_Function__c partnerFunc : partnerFuncList) {
                            partnerFunctionMap.put(partnerFunc.Partner_function__c, partnerFunc);
                        }
                        
                        Set<String> sapCustomerCodes = new Set<String>();
                        if(partnerFunctionMap.containsKey('Bill-to party')) {
                            sapCustomerCodes.add(partnerFunctionMap.get('Bill-to party').Partner_code__c);
                        }
                        if(partnerFunctionMap.containsKey('Ship-to party')) {
                            sapCustomerCodes.add(partnerFunctionMap.get('Ship-to party').Partner_code__c);
                        }
                        
                        Map<String, Account> sapCodeWiseAccounts = new Map<String, Account>();
                        for(Account accnt : [SELECT Id, SAP_Customer_Code__c, BillingAddress, ShippingAddress,Street__c,City__c,Postal_Code__c   ,Country__c FROM Account WHERE SAP_Customer_Code__c IN :sapCustomerCodes]) {
                            sapCodeWiseAccounts.put(accnt.SAP_Customer_Code__c, accnt);
                        }
                        
                        if(partnerFunctionMap.containsKey('Bill-to party')) {
                            if(sapCodeWiseAccounts.containsKey(partnerFunctionMap.get('Bill-to party').Partner_code__c)) {
                                Account billtoPartyAcc = sapCodeWiseAccounts.get(partnerFunctionMap.get('Bill-to party').Partner_code__c);
                                ord.Bill_to_Party_Account__c = billtoPartyAcc.Id;
                                String address = '';
                                address += String.isBlank(billtoPartyAcc.Street__c) ? '' : billtoPartyAcc.Street__c + '\n';
                                address += String.isBlank(billtoPartyAcc.City__c) ? '' : billtoPartyAcc.City__c + '\n';
                                address += String.isBlank(billtoPartyAcc.Postal_Code__c) ? '' : billtoPartyAcc.Postal_Code__c + '\n';
                                if(!String.isBlank(billtoPartyAcc.Country__c)){
                                    address +=  UtilityCls.getCountryName(billtoPartyAcc.Country__c);
                                }
                                ord.Bill_to_Party_Address__c = address;
                            }
                        }
                        if(partnerFunctionMap.containsKey('Ship-to party')) {
                            if(sapCodeWiseAccounts.containsKey(partnerFunctionMap.get('Ship-to party').Partner_code__c)) {
                                Account shipToPartyAcc = sapCodeWiseAccounts.get(partnerFunctionMap.get('Ship-to party').Partner_code__c);
                                ord.Ship_to_Party_Account__c = shipToPartyAcc.Id;
                                String address = '';
                                address += String.isBlank(shipToPartyAcc.Street__c) ? '' : shipToPartyAcc.Street__c + '\n';
                                address += String.isBlank(shipToPartyAcc.City__c) ? '' : shipToPartyAcc.City__c + '\n';
                                address += String.isBlank(shipToPartyAcc.Postal_Code__c) ? '' : shipToPartyAcc.Postal_Code__c + '\n';
                                if(!String.isBlank(shipToPartyAcc.Country__c)){
                                    address +=  UtilityCls.getCountryName(shipToPartyAcc.Country__c);
                                }
                                
                                ord.Ship_To_Party_Address__c = address;
                            }
                        }
                        
                        soRequest.SFDC_ID=ord.Id;
                        
                        Set<String> productCodes = new Set<String>();
                        Set<String> plantNames = new Set<String>();
                        Set<String> baseUOMNames = new Set<String>();
                        for(IntegrationRequestBuilder.cls_ITEMS item : soRequest.ITEMS) {
                            productCodes.add(item.MATERIAL);
                            plantNames.add(item.PLANT);
                            plantNames.add(item.SHIP_POINT);
                            baseUOMNames.add(item.UOM);
                        }
                        
                        Map<String, Product2> product2Map = new Map<String, Product2>();
                        for(Product2 product : [SELECT Id, ProductCode,Material_Group_1__c FROM Product2 WHERE ProductCode IN :productCodes]) {
                            product2Map.put(product.ProductCode, product);
                        }
                        if(product2Map.size()>0){
                            Map<String, Plant_Code__c> plantCodeMap = new Map<String, Plant_Code__c>();
                            for(Plant_Code__c plant : [SELECT Id, Name FROM Plant_Code__c WHERE Name IN :plantNames]) {
                                plantCodeMap.put(plant.Name, plant);
                            }
                            Map<String, Base_UOM_Master__c> uomCodeMap = new Map<String, Base_UOM_Master__c>();
                            for(Base_UOM_Master__c uom : [SELECT Id, Name FROM Base_UOM_Master__c WHERE Name IN :baseUOMNames]) {
                                uomCodeMap.put(uom.Name, uom);
                            }
                            Map<String, PricebookEntry> pricebookEntryMap = new Map<String, PricebookEntry>();
                            for(PricebookEntry entry : [SELECT Id, Product2Id, Product2.ProductCode FROM PricebookEntry WHERE Pricebook2Id = :ord.Pricebook2Id AND Product2.ProductCode IN :productCodes]) {
                                pricebookEntryMap.put(entry.Product2.ProductCode, entry);
                            }
                            Map<String,OrderItem> mpOrderLineItemList=new Map<String , OrderItem>();
                            List<OrderItem> orderItemList = new List<OrderItem>();
                            
                            for(IntegrationRequestBuilder.cls_ITEMS item : soRequest.ITEMS) {
                                OrderItem orderItem = new OrderItem();
                                
                                if(String.isNotBlank(item.SFDC_LINE_ITEM_ID)) {
                                    orderItem.Id = item.SFDC_LINE_ITEM_ID;
                                }
                                else {
                                    orderItem.OrderId = ord.Id;
                                    orderItem.Product2Id = product2Map.get(item.MATERIAL).Id;
                                    orderItem.PricebookEntryId = pricebookEntryMap.get(item.MATERIAL).Id;
                                    orderItem.Material_Group_1_Temp__c = product2Map.get(item.MATERIAL).Material_Group_1__c;
                                }
                                if(String.isNotBlank(item.ITEM_NUM)) {
                                    orderItem.SAP_Line_No__c = Decimal.valueOf(item.ITEM_NUM);
                                }
                                if(String.isNotBlank(item.PLANT)) {
                                    orderItem.Plant_Code__c = plantCodeMap.get(item.PLANT).Id;
                                }
                                orderItem.Quantity = item.QTY;
                                orderItem.UnitPrice = item.PRICE;
                                if(item.PRICE ==0){
                                    orderItem.Free_Item__c='Yes';
                                }else{
                                    orderItem.Free_Item__c='No';
                                }
                                if(String.isNotBlank(item.UOM)) {
                                    orderItem.Sales_UOM__c = uomCodeMap.get(item.UOM).Id;
                                }
                                orderItem.Description = item.ITM_DESC;
                                orderItem.Display_Name__c = item.ITM_DESC;
                                // orderItem.Item_Category__c = item.ITEM_CATEG;
                                orderItem.Order_Item_Category__c = item.ITEM_CATEG;
                                
                                if(String.isNotBlank(item.CUST_ETD)) {
                                    orderItem.Cust_ETA__c = Date.valueOf(item.CUST_ETD);
                                }
                                
                                orderItem.Material_Freight_Group__c = item.MAT_FRT_GRP;
                                orderItem.Over_Delivery_Tolerance__c = item.OVER_DEL_TOL;
                                orderItem.Under_Delivery_Tolerance__c = item.UNDER_DEL_TOL;
                                orderItem.Gross_Wt__c = item.GROSS_WT;
                                orderItem.Net_Wt__c = item.NET_WT;
                                orderItem.Reason_for_Rejection__c = item.REASON_REJ;
                                
                                //Added Field
                                orderItem.Customer_Material_Number__c=item.CUSTOMER_MATERIAL_NUMBER;
                                orderItem.Route_Label_Name__c=item.ROUTE_LABEL_NAME;
                                if(String.isNotBlank(item.FIRST_DATE)) {
                                    orderItem.First_Date__c = Date.valueOf(item.FIRST_DATE);
                                }
                                orderItem.SAP_NET_VALUE__c = item.NET_VALUE;
                                
                                
                                
                                mpOrderLineItemList.put(String.valueOf(ord.Id+''+orderItem.SAP_Line_No__c), orderItem);
                                orderItemList.add(orderItem);
                            }
                            
                            if(mpOrderLineItemList.values().size() > 0) {
                                upsert mpOrderLineItemList.values();
                                // List<IntegrationRequestBuilder.cls_ITEMS> newItemList=new List<IntegrationRequestBuilder.cls_ITEMS>();
                                for(IntegrationRequestBuilder.cls_ITEMS item : soRequest.ITEMS) {
                                    if(mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM)!=null)
                                    {
                                        if (String.isBlank(item.SFDC_LINE_ITEM_ID) ){
                                            item.SFDC_LINE_ITEM_ID=mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM).Id;
                                        }
                                        
                                    }
                                }
                            }
                            //  soRequest.ITEMS=
                            
                            List<Condition__c> cList=[select id,name,Calculation_Type__c,Condition_Type__c,Condition_code__c,Condition_Desc__c,Document_Type__c,From_No__c,Plus_Minus__c,Step_No__c,To_No__c,Manual_Entry__c,Is_SubTotal_Column__c from Condition__c where Condition_code__r.Active__c=true order by Step_No__c asc];
                            Map<String, String > mpCondition=new Map<String,String>();
                            for(Condition__c con:cList){
                                mpCondition.put(con.Condition_Type__c,con.Condition_Desc__c);
                            }
                            Map<String,Order_Condition__c> mpOrderConditionList=new Map<String , Order_Condition__c>();
                            Map<String,Order_Scheduling_Line_Item_wise__c> mpOrderScheduleLine=new Map<String , Order_Scheduling_Line_Item_wise__c>();
                            List<Order_Detail_Text__c> orderdetailTextList = new List<Order_Detail_Text__c>();
                            for(IntegrationRequestBuilder.cls_ITEMS item : soRequest.ITEMS) {
                                //mpOrderConditionList=new Map<String , Order_Condition__c>();
                                for(IntegrationRequestBuilder.cls_ITEM_CONDITION itemCondition : item.ITEM_CONDITION) {
                                    Order_Condition__c ordCond = new Order_Condition__c();
                                    //ordCond.Name=mpCondition.get(itemCondition.COND_TYPE);
                                    if(String.isNotBlank(itemCondition.SFDC_LINE_ITEM_CONDITION_ID)) {
                                        ordCond.Id = itemCondition.SFDC_LINE_ITEM_CONDITION_ID;
                                    } else {
                                        ordCond.Order__c = ord.Id;
                                        ordCond.Order_Product__c = mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM).Id;
                                        itemCondition.SFDC_LINE_ITEM_ID=mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM).Id;
                                    }
                                    ordCond.Name=itemCondition.COND_NUM;
                                    ordCond.Condition_Code__c = itemCondition.COND_NUM;
                                    ordCond.Condition_Type__c = itemCondition.COND_TYPE;
                                    ordCond.Document_Amount__c = itemCondition.COND_VALUE;
                                    ordCond.Step_No__c = itemCondition.STEP_NUM;
                                    ordCond.CurrencyIsoCode = itemCondition.COND_CURRENCY;
                                    ordCond.Calculation_Type__c = itemCondition.CAL_TYPE;
                                    
                                    ordCond.SAP_Rate__c = itemCondition.RATE;
                                    //ordCond.SAP_Amount__c = itemCondition.CAL_TYPE;
                                    
                                    
                                    
                                    System.debug('mpOrderConditionList '+ord.Id+''+itemCondition.STEP_NUM+''+item.ITEM_NUM);
                                    mpOrderConditionList.put(ord.Id+''+itemCondition.STEP_NUM+''+item.ITEM_NUM ,ordCond);
                                    //rowCondList.add(ordCond);
                                }
                                System.debug('mpOrderConditionList size () '+mpOrderConditionList.keySet().size());
                                //System.debug('rowCondList size () '+rowCondList.size());
                                
                                
                                
                                for(IntegrationRequestBuilder.cls_SCHED_LINES orderSched : item.SCHED_LINES) {
                                    Order_Scheduling_Line_Item_wise__c ordSch = new Order_Scheduling_Line_Item_wise__c();
                                    if(String.isNotBlank(orderSched.SF_SchduleLineId)) {
                                        ordSch.Id = orderSched.SF_SchduleLineId;
                                    } else {
                                        ordSch.Order__c = ord.Id;
                                        ordSch.Order_Product__c = mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM).Id;
                                    }
                                    if(String.isNotBlank(orderSched.DELIVERY_DATE)) {
                                        ordSch.Delivery_Date__c = Date.valueOf((orderSched.DELIVERY_DATE));
                                    }
                                    ordSch.Order_Quantity__c = orderSched.ORD_QTY;
                                    ordSch.Confirmed_Quantity__c = orderSched.CONF_QTY;
                                    mpOrderScheduleLine.put(orderSched.SF_SchduleLineId+''+mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM).Id,ordSch);
                                    //rowSchList.add(ordSch);
                                }
                                
                                
                                
                                for(IntegrationRequestBuilder.cls_ITEM_TEXT rowDetailText : item.ITEM_TEXT) {
                                    Order_Detail_Text__c orderDetailText = new Order_Detail_Text__c();
                                    orderDetailText.Order__c = ord.Id;
                                    orderDetailText.Order_Product__c = mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM).Id;
                                    orderDetailText.Text_Type__c = rowDetailText.TEXT_ID;
                                    orderDetailText.Text_Description__c = rowDetailText.TEXT_LINE;
                                    orderDetailText.Unique__c = mpOrderLineItemList.get(ord.Id+''+item.ITEM_NUM).Id+'-'+rowDetailText.TEXT_ID;
                                    orderdetailTextList.add(orderDetailText);
                                }
                                
                                
                            }
                            if(orderdetailTextList.size()>0){
                                upsert orderdetailTextList Unique__c;
                            }
                            
                            if(mpOrderScheduleLine.values().size() > 0) {
                                upsert mpOrderScheduleLine.values();
                            }
                            System.debug('mpOrderConditionList map' +mpOrderConditionList);
                            if(mpOrderConditionList.values().size() > 0) {
                                upsert mpOrderConditionList.values();
                                
                                for(IntegrationRequestBuilder.cls_ITEMS item_v1 : soRequest.ITEMS) {
                                    for(IntegrationRequestBuilder.cls_ITEM_CONDITION itemCondition : item_v1.ITEM_CONDITION) {
                                        System.debug('mpOrderConditionList '+ord.Id+''+itemCondition.STEP_NUM+''+item_v1.ITEM_NUM);
                                        System.debug('mpOrderConditionList '+itemCondition.SFDC_LINE_ITEM_CONDITION_ID);
                                        //System.debug('mpOrderConditionList '+mpOrderConditionList.get(ord.Id+''+itemCondition.STEP_NUM+''+item_v1.ITEM_NUM));
                                        //System.debug('mpOrderConditionList '+mpOrderConditionList.get(ord.Id+''+itemCondition.STEP_NUM+''+item_v1.ITEM_NUM).Id);
                                        if (String.isBlank(itemCondition.SFDC_LINE_ITEM_CONDITION_ID) ){
                                            if(mpOrderConditionList.get(ord.Id+''+itemCondition.STEP_NUM+''+item_v1.ITEM_NUM)!=null){
                                                itemCondition.SFDC_LINE_ITEM_CONDITION_ID=mpOrderConditionList.get(ord.Id+''+itemCondition.STEP_NUM+''+item_v1.ITEM_NUM).Id;
                                            }
                                        }
                                    }
                                    for(IntegrationRequestBuilder.cls_SCHED_LINES row : item_v1.SCHED_LINES) {
                                        if (String.isBlank(row.SF_SchduleLineId) ){
                                            row.SF_SchduleLineId=mpOrderScheduleLine.get(row.SF_SchduleLineId+''+mpOrderLineItemList.get(ord.Id+''+item_v1.ITEM_NUM).Id).Id;
                                        }
                                    }
                                    
                                }
                            }
                            List<Order_Header_Text__c> orderhdList=new List<Order_Header_Text__c>();
                            orderhdList=[SELECT Id,Text_ID__c FROM Order_Header_Text__c WHERE Order__c =:ord.Id];
                            Map<String , String > mpHeadertext=new Map<String , String >();
                            for(Order_Header_Text__c row:orderhdList){
                                mpHeadertext.put(row.Text_ID__c,row.Id);
                            }
                            
                            List<Order_Header_Text__c> orderHeaderTextList = new List<Order_Header_Text__c>();
                            for(IntegrationRequestBuilder.cls_HEADERTEXT header : soRequest.HEADERTEXT) {
                                Order_Header_Text__c orderHeaderText = new Order_Header_Text__c();
                                if(mpHeadertext.get(header.TEXT_ID)!=null){
                                    orderHeaderText.Id=mpHeadertext.get(header.TEXT_ID);
                                }
                                orderHeaderText.Order__c = ord.Id;
                                orderHeaderText.Text_ID__c = header.TEXT_ID;
                                orderHeaderText.Text_Description__c = header.TEXT_LINE;
                                orderHeaderTextList.add(orderHeaderText);
                                if(header.TEXT_ID=='Z005'){
                                    ord.Internal_Remarks__c=header.TEXT_LINE;
                                }
                            }
                            
                            if(orderHeaderTextList.size() > 0) {
                                upsert orderHeaderTextList;
                            }
                            
                            Set<Integer> zNumbers = new Set<Integer>();
                            for(IntegrationRequestBuilder.cls_CHECK_LIST cl : soRequest.CHECK_LIST) {
                                zNumbers.add(cl.ZNUMBER);
                            }
                            Map<String, Order_Checklist__c> checklistMasterMap = new Map<String, Order_Checklist__c>();
                            List<Order_Checklist__c> checklistMasterList = new List<Order_Checklist__c>();
                            for(Order_Checklist__c cm : [SELECT Id, Active__c,Checklist_Master__c , Checklist_Master__r.Name, Checklist_Master__r.SAP_Checklist_Number__c,Type__c FROM Order_Checklist__c WHERE Checklist_Master__r.SAP_Checklist_Number__c IN: zNumbers AND Order__c=: ord.Id]) {
                                checklistMasterMap.put(cm.Checklist_Master__r.SAP_Checklist_Number__c+cm.Type__c, cm);
                                checklistMasterList.add(new Order_Checklist__c(Id = cm.Id, Checked__c = false));
                            }
                            update checklistMasterList;
                            
                            ord.Customer_Raj_Petro_Vehical__c = 'Raj Petro';
                            // List<Order_Checklist__c> orderChecklistList = new List<Order_Checklist__c>();
                            Map<String ,Order_Checklist__c> orderChecklistList = new Map<String ,Order_Checklist__c>();
                            for(IntegrationRequestBuilder.cls_CHECK_LIST cl : soRequest.CHECK_LIST) {
                                if(checklistMasterMap.get(cl.ZNUMBER+cl.ZTYPE)!=null){
                                    Order_Checklist__c orderChecklist = new Order_Checklist__c();
                                    orderChecklist.Id=checklistMasterMap.get(cl.ZNUMBER+cl.ZTYPE).Id;
                                    orderChecklist.Checked__c=true;
                                    if(checklistMasterMap.get(cl.ZNUMBER+cl.ZTYPE).Checklist_Master__r.Name == 'INSPECTION REQUIRED') {
                                        ord.Inspection_Required__c = true;
                                    }
                                    if(checklistMasterMap.get(cl.ZNUMBER+cl.ZTYPE).Checklist_Master__r.Name == 'CUSTOMER VEHICLE') {
                                        ord.Customer_Raj_Petro_Vehical__c = 'Customer';
                                    }
                                    // orderChecklistList.add(orderChecklist);
                                    orderChecklistList.put(cl.ZNUMBER+cl.ZTYPE , orderChecklist);
                                }
                            }
                            
                            upsert ord;
                            
                            if(orderChecklistList.values().size() > 0) {
                                upsert orderChecklistList.values();
                            }
                            
                            
                            //Partner Function
                            res.responseBody = Blob.valueOf(JSON.serialize(soRequest));
                            apiLog.Response__c=JSON.serialize(soRequest);
                            apiLog.Response_Code__c = String.valueOf(res.statusCode);
                            apiLog.Status__c = 'Success';
                            apiLog.Order__c = ord.Id;   
                        }
                        else{
                            res.responseBody =Blob.valueOf(JSON.serialize(soRequest));
                            res.statusCode = 200;
                            apiLog.Response__c='Material '+productCodes +' is not present ';
                            apiLog.Order__c = ord.Id;
                        }
                    }else{
                        
                        res.responseBody = Blob.valueOf(JSON.serialize(soRequest));
                        res.statusCode = 200;
                        apiLog.Response__c='Executive '+soRequest.SALES_EXECUTIVE +' is not present ';
                        apiLog.Order__c = ord.Id;
                    }
                }else{
                    res.responseBody = Blob.valueOf(JSON.serialize(soRequest));
                    res.statusCode = 200;
                    apiLog.Response__c='Customer code '+soRequest.CUSTOMER_NO +' is not present ';
                    apiLog.Order__c = ord.Id;
                }
            } else{
                res.responseBody = Blob.valueOf(JSON.serialize(soRequest));
                res.statusCode = 200;
                apiLog.Response__c='Material '+productCodes_v1 +' is not present ';
                apiLog.Order__c = ord.Id;
            }
            UPSERT apiLog;
            
        }
        catch (Exception e) {
            //Database.rollback(sp); // <<<<<<<<<<<<<<<<<<<<<<<<<<<<
            
            apiLog.Exception_Description__c = e.getLineNumber() + ' - ' + String.valueOf(e);
            apiLog.Response_Code__c = '500';
            apiLog.Status__c = 'Failed';
            apiLog.Response__c='failed';
            res.responseBody = Blob.valueOf(JSON.serialize(e.getLineNumber() + ' - ' + String.valueOf(e)));
            res.statusCode = 500;
            // apiLog.Order__c = ord.Id;
            UPSERT apiLog;
            
        }
        
    }
    
    public static void createPartnerFunction(String accId,String orderId){
        try {
            String s=NewEnquiryController.getAddressInfo_v1(accId);
            List <Object> li=(List < Object>)JSON.deserializeUntyped(s);
            System.debug('li '+li);
            List<Order_Header_Partner_Function__c> listEnqHeaderPartnerFunction=new List<Order_Header_Partner_Function__c>();
            for(Object mpRow:li){
                Map<String, Object> mp=(Map<String, Object>)mpRow;
                Order_Header_Partner_Function__c ehpf=new Order_Header_Partner_Function__c();
                ehpf.Order__c =orderId;
                ehpf.Name =(String)mp.get('Name');
                ehpf.Partner_function__c =(String)mp.get('Address_Type__c');
                ehpf.Partner_code__c =(String)mp.get('Partner_SAP_Code__c');
                listEnqHeaderPartnerFunction.add(ehpf);
            }
            INSERT listEnqHeaderPartnerFunction;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    
}