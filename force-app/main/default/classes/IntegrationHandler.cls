public with sharing class IntegrationHandler {

    @AuraEnabled
    public static String APIcalloutSalesOrder(String SoId){


        System.debug('SoId '+SoId);
        String allfields=HttpUtils.getAllFields('Order',SoId);
        // System.debug('allfields '+allfields);

        Order ord=Database.query(allfields);
        List<Order_Condition__c> orderConditionList_v1=[SELECT Id FROM Order_Condition__c WHERE Order__c=:ord.Id ];
        Boolean isOrderConditionAvailable=true;
        if(orderConditionList_v1.size() == 0){
                isOrderConditionAvailable=false;
        }

        if(ord.PoNumber!=null && ord.PoDate!=null && ord.Reqd_Del_Date__c!=null && isOrderConditionAvailable){
            API_log__c apiLog=new API_log__c();

            apiLog.Order__c=ord.Id;
            String message ='';
            try{

                // System.debug('ord '+ord);
                // System.debug('ord '+ord.Account.SAP_Customer_Code__c);
                // System.debug('ord '+ord.Sales_Organisation__r.Name);

                IntegrationRequestBuilder.SORequest soRequest=new IntegrationRequestBuilder.SORequest();
                soRequest.SFDC_ID =HttpUtils.replacer(ord.Id);
                if(HttpUtils.replacer(ord.SAP_Doc_no__c)!=''){
                    soRequest.INDICATOR='U';
                }else{
                    soRequest.INDICATOR='C';
                }
                if(ord.Level_2__c){
                    soRequest.L2='APPROVED';
                }else{
                    soRequest.L2='';
                }
                soRequest.DOC_NUM =HttpUtils.replacer(ord.SAP_Doc_no__c);
                soRequest.CUSTOMER_NO =HttpUtils.replacer(ord.Account.SAP_Customer_Code__c);
                soRequest.SALES_ORG =HttpUtils.replacer(ord.Sales_Organisation__r.Name);
                // soRequest.SALES_DOC_TYPE =HttpUtils.replacer(ord.Type);
                // soRequest.SALES_DOC_TYPE ='ZDCO';
                //soRequest.SALES_DOC_TYPE ='ZEXO';
                soRequest.SALES_DOC_TYPE =HttpUtils.replacer(ord.Order_Type__c);
                soRequest.DISTR_CHANN =HttpUtils.replacer(ord.Distribution_Channel__r.Distribution_Code__c);
                soRequest.DIVISION =HttpUtils.replacer(ord.Division__r.Division_Code__c);
                soRequest.CUST_PURC_NO =HttpUtils.replacer(ord.PoNumber);
                soRequest.PMNTRMS =HttpUtils.replacer(ord.Payment_Terms__c);
                soRequest.INCOTERMS1 =HttpUtils.replacer(ord.Inco_Terms__c);
                soRequest.INCOTERMS2 =HttpUtils.replacer(ord.Inco_Remark__c);
                soRequest.ORD_REASON =HttpUtils.replacer(ord.Order_Reason__c);
                soRequest.SALES_OFF =HttpUtils.replacer(ord.Sales_office__c);
                soRequest.SALES_GRP =HttpUtils.replacer(ord.Sales_Group__c);
                soRequest.VALID_FROM =HttpUtils.replacer(ord.Valid_from__c);
                soRequest.VALID_TO =HttpUtils.replacer(ord.Valid_To__c);
                soRequest.PO_DATE =HttpUtils.replacer(ord.PoDate);
                soRequest.DOCUMENT_CURRENCY =HttpUtils.replacer(ord.CurrencyIsoCode);
                soRequest.EXCHG_RATE =ord.Exchange_Rate__c;
                soRequest.REQD_DEL_DATE =HttpUtils.replacer(ord.Reqd_Del_Date__c);
                soRequest.PORT_DICRG =HttpUtils.replacer(ord.Port_of_Discharge__c);
                soRequest.PORT_DEST =HttpUtils.replacer(ord.Port_of_Destination__c);
                soRequest.PKT_TYPE =HttpUtils.replacer(ord.Pack_Type__c);
                if(ord.Palletization__c){
                    soRequest.PALLET ='YES';
                }else{
                    soRequest.PALLET ='NO';
                }
                soRequest.CUST_BANK =HttpUtils.replacer(ord.Customer_Bank_Detail__r.Name);
                soRequest.PLANT_BANK =HttpUtils.replacer(ord.Plant_Bank_Detail__r.Name);
                soRequest.DOC_SENT =HttpUtils.replacer(ord.Document_send__c);
                soRequest.MESSAGE ='';
                soRequest.USER_ID =HttpUtils.replacer(ord.CreatedBy.SAP_User_Id__c);
                soRequest.CREATED_ON =HttpUtils.replacer(String.valueOf(ord.CreatedDate));
                soRequest.MODIFY_ON =HttpUtils.replacer(string.valueOf(ord.LastModifiedDate));

                String parentRecId=SoId;
                //fetch header text from order
                String headertextieldsValue=HttpUtils.getOneLevelLineItemRecords('Order_Header_Text__c','Order__c',parentRecId);
                List<Order_Header_Text__c> OrderheaderTextLineItem=new List<Order_Header_Text__c>();
                OrderheaderTextLineItem=Database.query(headertextieldsValue);

                List<IntegrationRequestBuilder.cls_HEADERTEXT> headerliItems=new  List<IntegrationRequestBuilder.cls_HEADERTEXT>();
                for(Order_Header_Text__c row:OrderheaderTextLineItem){
                    IntegrationRequestBuilder.cls_HEADERTEXT soItemsheadertext=new IntegrationRequestBuilder.cls_HEADERTEXT ();
                    soItemsheadertext.TEXT_ID=row.Text_ID__c;
                    soItemsheadertext.LANGU='EN';
                    soItemsheadertext.TEXT_LINE=row.Text_Description__c;
                    headerliItems.add(soItemsheadertext);
                }
                soRequest.HEADERTEXT=headerliItems;

                //fetch header text from order
                String checktextieldsValue=HttpUtils.getOneLevelLineItemRecords('Order_Checklist__c','Order__c',parentRecId);
                List<Order_Checklist__c> OrderCheckListLineItem=new List<Order_Checklist__c>();
                OrderCheckListLineItem=Database.query(checktextieldsValue);

                List<IntegrationRequestBuilder.cls_CHECK_LIST> checklisliItems=new  List<IntegrationRequestBuilder.cls_CHECK_LIST>();
                for(Order_Checklist__c row:OrderCheckListLineItem){
                    if(row.Checked__c){
                        IntegrationRequestBuilder.cls_CHECK_LIST soItemsheadertext=new IntegrationRequestBuilder.cls_CHECK_LIST ();
                        soItemsheadertext.ZTYPE=row.Type__c;
                        if(row.Checklist_Master__r.SAP_Checklist_Number__c!=null){
                            soItemsheadertext.ZNUMBER=Integer.valueOf(row.Checklist_Master__r.SAP_Checklist_Number__c);
                        }
                        soItemsheadertext.ZCHK_LIST=row.Name;
                        checklisliItems.add(soItemsheadertext);
                    }

                }
                soRequest.CHECK_LIST=checklisliItems;

                //fetch order Item from order
                String lineItemfieldsValue=HttpUtils.getOneLevelLineItemRecords('OrderItem','OrderId',parentRecId);
                List<OrderItem> ordLineItem=new List<OrderItem>();
                ordLineItem=Database.query(lineItemfieldsValue);

                Set<Id> ItemIds=new Set<Id>();
                for(OrderItem row:ordLineItem){
                    ItemIds.add(row.Id);
                }

                String parentOfParentObejctRecId=SoId;
                //fetch order condition from order and order line item
                String lineItemConditionfieldsValue=HttpUtils.getTwoLevelLineItemRecords('Order_Condition__c','Order_Product__c','Order__c',parentOfParentObejctRecId,ItemIds);
                List<Order_Condition__c> ordLineItemCondition=new List<Order_Condition__c>();
                ordLineItemCondition=Database.query(lineItemConditionfieldsValue);

                Map<Id,List<Order_Condition__c>> mplineItemCondition=new Map<Id,List<Order_Condition__c>>();
                for(Order_Condition__c row:ordLineItemCondition){

                    if(mplineItemCondition.get(row.Order_Product__c)!=null){
                        List<Order_Condition__c> rowCondList=mplineItemCondition.get(row.Order_Product__c);
                        rowCondList.add(row);
                        mplineItemCondition.put(row.Order_Product__c,rowCondList);
                    }else{
                        List<Order_Condition__c> rowCondList=new List<Order_Condition__c>();
                        rowCondList.add(row);
                        mplineItemCondition.put(row.Order_Product__c,rowCondList);
                    }
                }
                System.debug('mplineItemCondition == > '+mplineItemCondition);

                String lineItemSchedulefieldsValue=HttpUtils.getTwoLevelLineItemRecords('Order_Scheduling_Line_Item_wise__c','Order_Product__c','Order__c',parentOfParentObejctRecId,ItemIds);
                List<Order_Scheduling_Line_Item_wise__c> ordLineItemSchdule=new List<Order_Scheduling_Line_Item_wise__c>();
                ordLineItemSchdule=Database.query(lineItemSchedulefieldsValue);

                Map<Id,List<Order_Scheduling_Line_Item_wise__c>> mplineItemSchedule=new Map<Id,List<Order_Scheduling_Line_Item_wise__c>>();
                for(Order_Scheduling_Line_Item_wise__c row:ordLineItemSchdule){

                    if(mplineItemSchedule.get(row.Order_Product__c)!=null){
                        List<Order_Scheduling_Line_Item_wise__c> rowCondList=mplineItemSchedule.get(row.Order_Product__c);
                        rowCondList.add(row);
                        mplineItemSchedule.put(row.Order_Product__c,rowCondList);
                    }else{
                        List<Order_Scheduling_Line_Item_wise__c> rowCondList=new List<Order_Scheduling_Line_Item_wise__c>();
                        rowCondList.add(row);
                        mplineItemSchedule.put(row.Order_Product__c,rowCondList);
                    }
                }

                //order line item
                List<IntegrationRequestBuilder.cls_ITEMS> liItems=new  List<IntegrationRequestBuilder.cls_ITEMS>();
                for(OrderItem ordLiItem:ordLineItem){
                    IntegrationRequestBuilder.cls_ITEMS soItems=new IntegrationRequestBuilder.cls_ITEMS ();
                    soItems.SFDC_LINE_ITEM_ID=HttpUtils.replacer(ordLiItem.Id);
                    soItems.DOC_NUM=HttpUtils.replacer(ord.SAP_Doc_no__c);
                    if(ordLiItem.SAP_Line_No__c!=null){
                        soItems.ITEM_NUM=HttpUtils.replacer(ordLiItem.SAP_Line_No__c);
                    }else{
                        soItems.ITEM_NUM='';
                    }
                    soItems.MATERIAL=HttpUtils.replacer(ordLiItem.Product2.ProductCode); //Product2I)d
                    //soItems.PLANT=HttpUtils.replacer(ordLiItem.Item_Plant_Code__c);
                    soItems.PLANT=HttpUtils.replacer(ordLiItem.Plant_Code__r.Name);
                    soItems.STORAGE_LOC='';
                    soItems.QTY=Integer.valueOf(ordLiItem.Quantity);
                    soItems.UOM=HttpUtils.replacer(ordLiItem.Sales_UOM__r.Name);
                    // soItems.WBS_ELEM=ordLiItem.Item_Plant_Code__c;
                    soItems.WBS_ELEM='';
                    soItems.CUST_PURC_NO=HttpUtils.replacer(ord.PoNumber);
                    soItems.PRICE=ordLiItem.UnitPrice;
                    soItems.UNLMT_TOL=HttpUtils.replacer(ord.UnLimited_Tolerance__c);
                    // soItems.SHIP_POINT=HttpUtils.replacer(ord.Shipping_Plant__c);
                    soItems.SHIP_POINT=HttpUtils.replacer(ordLiItem.Plant_Code__r.Name);
                    soItems.ROUTE=HttpUtils.replacer(ord.Route__c);
                    soItems.MAT_FRT_GRP=HttpUtils.replacer(ord.Material_Freight_Group__c);
                    soItems.OVER_DEL_TOL=ord.Over_Delivery_Tolerance__c;
                    soItems.UNDER_DEL_TOL=ord.Under_Delivery_Tolerance__c;
                    soItems.GROSS_WT=ord.Gross_Wt__c;
                    soItems.NET_WT=ord.Net_Wt__c;
                    soItems.REASON_REJ=HttpUtils.replacer(ord.Reason_for_Rejection__c);
                    soItems.ITM_DESC=HttpUtils.replacer(ordLiItem.Description);
                    // soItems.ITEM_CATEG=HttpUtils.replacer(ordLiItem.Product2.GenItemCatGroup__c);
                    soItems.ITEM_CATEG='';
                    // soItems.PRICE_LIST=HttpUtils.replacer(ord.Shipping_Plant__c);
                    soItems.PRICE_LIST='';
                    soItems.SALES_UOM=HttpUtils.replacer(ordLiItem.Sales_UOM__r.Name);

                    //fetch order condition
                    System.debug('mplineItemCondition.get(ordLiItem.Id) '+ordLiItem.Id);
                    System.debug('mplineItemCondition.get(ordLiItem.Id) '+mplineItemCondition.get(ordLiItem.Id));
                    List<Order_Condition__c> rowCondList=new List<Order_Condition__c>();
                    if(mplineItemCondition.get(ordLiItem.Id)!=null){
                        rowCondList=mplineItemCondition.get(ordLiItem.Id);
                    }

                    List<IntegrationRequestBuilder.cls_ITEM_CONDITION> liItemsCondition=new  List<IntegrationRequestBuilder.cls_ITEM_CONDITION>();
                    for(Order_Condition__c row:rowCondList){
                        System.debug('Order_Condition__c '+row.Name);
                        if(row.Name!='Total Amount'){
                            IntegrationRequestBuilder.cls_ITEM_CONDITION soItemsCondition=new IntegrationRequestBuilder.cls_ITEM_CONDITION();
                            soItemsCondition.SFDC_LINE_ITEM_ID=HttpUtils.replacer(row.Order_Product__c);
                            soItemsCondition.SFDC_LINE_ITEM_CONDITION_ID=HttpUtils.replacer(row.Id);
                            soItemsCondition.DOC_NUM=HttpUtils.replacer(ord.SAP_Doc_no__c);

                            if(ordLiItem.SAP_Line_No__c!=null){
                                soItemsCondition.ITEM_NUM=HttpUtils.replacer(ordLiItem.SAP_Line_No__c);
                            }else{
                                soItemsCondition.ITEM_NUM='0';
                            }
                            if(row.Condition_Code__c!=null){
                                soItemsCondition.COND_NUM=HttpUtils.replacer(row.Condition_Code__c);
                            }else{
                                soItemsCondition.COND_NUM=row.Name;
                            }
                            soItemsCondition.COND_TYPE=HttpUtils.replacer(row.Condition_Type__c);//
                            // soItemsCondition.COND_TYPE='ZSPM';//
                            soItemsCondition.COND_VALUE=row.Document_Amount__c;
                            soItemsCondition.STEP_NUM=row.Step_No__c;
                            soItemsCondition.COND_CURRENCY=HttpUtils.replacer(row.CurrencyIsoCode);
                            soItemsCondition.COND_UNIT='L';
                            soItemsCondition.CAL_TYPE=HttpUtils.replacer(row.Calculation_Type__c);
                            if(row.Step_No__c==10){
                                soItemsCondition.RATE=ordLiItem.UnitPrice;
                            }else{
                                soItemsCondition.RATE=0;
                            }
                            liItemsCondition.add(soItemsCondition);
                        }
                    }
                    soItems.ITEM_CONDITION=liItemsCondition;

                    List<Order_Scheduling_Line_Item_wise__c> rowSchList=new List<Order_Scheduling_Line_Item_wise__c>();
                    if(mplineItemSchedule.get(ordLiItem.Id)!=null){
                        rowSchList=mplineItemSchedule.get(ordLiItem.Id);
                    }

                    List<IntegrationRequestBuilder.cls_SCHED_LINES> liItemsSchdule=new  List<IntegrationRequestBuilder.cls_SCHED_LINES>();
                    for(Order_Scheduling_Line_Item_wise__c row:rowSchList){
                        // System.debug('Order_Condition__c '+row.Name);
                        IntegrationRequestBuilder.cls_SCHED_LINES soItemsSchedule=new IntegrationRequestBuilder.cls_SCHED_LINES();
                        soItemsSchedule.SF_SchduleLineId=HttpUtils.replacer(row.Id);
                        soItemsSchedule.SFDC_LINE_ITEM_ID=HttpUtils.replacer(row.Order_Product__c);
                        if(ordLiItem.SAP_Line_No__c!=null){
                            soItemsSchedule.ITEM_NO=HttpUtils.replacer(ordLiItem.SAP_Line_No__c);
                        }else{
                            soItemsSchedule.ITEM_NO='0';
                        }
                        soItemsSchedule.DELIVERY_DATE=HttpUtils.replacer(row.Delivery_Date__c);
                        soItemsSchedule.ORD_QTY=row.Order_Quantity__c;
                        soItemsSchedule.confirm_QTY=row.Confirmed_Quantity__c;
                        liItemsSchdule.add(soItemsSchedule);
                    }
                    soItems.SCHED_LINES=liItemsSchdule;
                    liItems.add(soItems);
                }

                soRequest.ITEMS=liItems;
                String js=JSON.serialize(soRequest);
                //apiLog.Request__c=js;
                System.debug('request === >'+js);
                System.debug('request === >'+JSON.serializePretty(soRequest));
                HttpResponse res=new HttpResponse();
                if(HttpUtils.replacer(ord.SAP_Doc_no__c)!=''){
                    apiLog.Log_Name__c ='Sale order change';
                    res=HttpUtils.doPostWithBasicAuth('SOChange',js,Label.SAP_username,Label.SAP_password);
                }else{
                    apiLog.Log_Name__c ='Sale order create';
                    res=HttpUtils.doPostWithBasicAuth('SOCreate',js,Label.SAP_username,Label.SAP_password);
                }
                apiLog.Response_Code__c=res.getStatus();
                apiLog.Response__c=res.getBody();


                List<IntegrationRequestBuilder.SOResponse> soResponseList=IntegrationRequestBuilder.SOResponseParse(res.getBody());

                IntegrationRequestBuilder.SOResponse soResponseBuilder=soResponseList[0];
                //call credit status API
                
                if(ord.SAP_Doc_no__c==null || ord.SAP_Doc_no__c==''){
                    ord.SAP_Doc_no__c=soResponseBuilder.SALE_ORDER_NO;
                    ord.Status='Sale Order Created';
                    //added by shashank for demo
                    ord.Sales_Executive__c= Label.Dummy_User;
                }
                /*if(ord.Level_2__c && !ord.Level_3__c){
                    ord=APIcalloutCreditStatus(ord.Account.SAP_Customer_Code__c, ord.Id,ord.SAP_Doc_no__c);
                }*/
                System.debug('ord == > '+ord.SAP_Doc_no__c);
                UPDATE ord;

                List<OrderItem> orderLineItem=new List<OrderItem>();
                List<Order_Condition__c> orderConditionList=new List<Order_Condition__c>();
                for(IntegrationRequestBuilder.SOResponse row: soResponseList){
                    message = message+' , '+row.MESSAGE;
                    if(row.ITEMS!=null){
                        List<IntegrationRequestBuilder.cls_ITEMS> itemLine=row.ITEMS;
                        for(IntegrationRequestBuilder.cls_ITEMS childRow:itemLine){
                            OrderItem oi=new OrderItem();
                            oi.Id=childRow.SFDC_LINE_ITEM_ID;
                            if(childRow.ITEM_NUM!=''){
                                oi.SAP_Line_No__c=Decimal.valueOf(childRow.ITEM_NUM);
                            }
                            oi.SAP_Qty__c=childRow.QTY;
                            oi.SAP_NET_VALUE__c=childRow.NET_VALUE;
                            orderLineItem.add(oi);

                            List<IntegrationRequestBuilder.cls_ITEM_CONDITION> itemLineCondition=childRow.ITEM_CONDITION;
                            for(IntegrationRequestBuilder.cls_ITEM_CONDITION childCondition: itemLineCondition){
                                Order_Condition__c orderCondition=new Order_Condition__c();
                                orderCondition.Id=childCondition.SFDC_LINE_ITEM_CONDITION_ID;
                                orderCondition.Condition_Code__c=String.valueOf(childCondition.COND_NUM);
                                orderCondition.SAP_Rate__c=childCondition.RATE;
                                orderCondition.SAP_Amount__c=childCondition.AMOUNT;
                                orderConditionList.add(orderCondition);
                            }
                        }
                    }
                }
                UPSERT orderLineItem;
                UPSERT orderConditionList;

                //call credit status API
                // if(ord.Level_2__c && !ord.Level_3__c){
                    // APIcalloutCreditStatus(ord.Account.SAP_Customer_Code__c, ord.Id);
                // }


            }catch(Exception e){
                apiLog.Exception_Description__c=String.valueOf(e);

                INSERT apiLog;
                return 'false';
            }
            INSERT apiLog;
            return message;
        }else{
             String message='';
            if(!isOrderConditionAvailable){
                message='Please add order condition , ';
            }
            if(ord.PoNumber==null || ord.PoDate==null || ord.Reqd_Del_Date__c ==null ){
                message=message+'PO date , PO number and Delivery Date  is mandatory';
            }
            return message;
        }
    }

    @future(callout=true)
    public static void APIcalloutSalesOrder_v1(Set<String> s){
        List<Order> od=[SELECT Id FROM Order WHERE Id IN : s];
        APIcalloutSalesOrder(od[0].Id);
    }
	@future(callout=true)
    public static void APIcalloutCreditStatus(String customerSapNumber,String OrdId,String OrderNumber){
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='Credit Status- FD32';
        HttpResponse resp;
        Order ord=new Order();
        try {
            String SoId=OrdId;
            String allfields=HttpUtils.getAllFields('Order',SoId);
            // System.debug('allfields '+allfields);
            apiLog.Order__c=OrdId;
            Order ord_v1=Database.query(allfields);

            apiLog.Request__c=ord_v1.Account.SAP_Customer_Code__c+'&Credit_Control_Area=1000&Sales_Order='+OrderNumber;
            resp = HttpUtils.doPostWithBasicAuth('FD32',ord_v1.Account.SAP_Customer_Code__c+'&Credit_Control_Area=1000&Sales_Order='+OrderNumber, label.SAP_username, label.SAP_password);

            apiLog.Response_Code__c=resp.getStatus();
            apiLog.Response__c=resp.getBody();
            apiLog.Status__c=String.valueOf(resp.getStatusCode());
            system.debug('=====FD32 Response======='+resp.getBody());
            string results='';

            if(resp.getStatusCode() == 200) {
                List<IntegrationRequestBuilder.CreditRequest> soResponseList=IntegrationRequestBuilder.CreditRequestparse(resp.getBody());
                List<Order> orderList=new List<Order>();
                for(IntegrationRequestBuilder.CreditRequest row: soResponseList){
                    ord.Id=ordId;
                    if(row.APPROVAL=='Approved' || row.APPROVAL=='Released'){
                        ord.Credit_Status__c='Approved';
                        ord.Status='Credit Check passed';
                    }else{
                        ord.Credit_Status__c='Need Approval';
                    }
                    orderList.add(ord);
                }
                if(orderList.size()>0){
                  /*  list<ProcessInstance> existingApprovals = [SELECT Id, TargetObjectId
                                                               FROM ProcessInstance 
                                                               WHERE TargetObjectId =: ord.Id AND (Status != 'Pending')];  */
                    
                    List<ProcessInstanceWorkitem> existingApprovals = [SELECT Id FROM ProcessInstanceWorkItem 
                                                                       WHERE ProcessInstance.TargetObjectId =: orderList AND ProcessInstance.Status != 'Pending'];
                    system.debug('Outer existingApprovals.size()===>'+existingApprovals.size());
                    system.debug('Outer existingApprovals===>'+existingApprovals);
                     if(Approval.isLocked(ord.id)){
                        system.debug('If existingApprovals===>'+existingApprovals);
                        system.debug('If existingApprovals.size()===>'+existingApprovals.size());
                    }
                    else{
                        system.debug('Else existingApprovals===>'+existingApprovals);
                        system.debug('Else existingApprovals.size()===>'+existingApprovals.size());
                        UPSERT orderList;
                    }
                    system.debug('ord===>'+ord);
                    system.debug('ord.SBU1__c===>'+ord.SBU1__c);
                    system.debug('ord.Credit_Status__c===>'+ord.Credit_Status__c);
                    system.debug('ord_v1===>'+ord_v1);
                    system.debug('ord_v1.SBU1__c===>'+ord_v1.SBU1__c);
                    system.debug('ord_v1.Credit_Status__c===>'+ord_v1.Credit_Status__c);
                    system.debug('ord_v1.Approval_Status__c===>'+ord_v1.Approval_Status__c);
                    system.debug('ord_v1.Level_1__c===>'+ord_v1.Level_1__c);
                    system.debug('ord_v1.Level_2__c===>'+ord_v1.Level_2__c);
                    system.debug('ord_v1.Level_3__c===>'+ord_v1.Level_3__c);   
                    system.debug('orderList===>'+orderList);
                    system.debug('orderList.size()===>'+orderList.size());
                    
                    /* SBU1_Order_Credit Approval calling start */ 
                    
                    If(ord.Credit_Status__c=='Need Approval' && ord_v1.Approval_Status__c=='Submitted' && ord_v1.Approval_Status__c!='Approved' && ord_v1.Level_1__c== true && 
                       ord_v1.Level_2__c== true && ord_v1.Level_3__c== false && ord_v1.Level_4__c== false && ord_v1.SBU1__c=='AA' || ord_v1.SBU1__c=='AB' 
                       || ord_v1.SBU1__c=='AC' || ord_v1.SBU1__c=='AF' || ord_v1.SBU1__c=='AH' || ord_v1.SBU1__c=='AG'){ 
                           system.debug('ord.Credit_Status__c===>'+ord.Credit_Status__c);
                           system.debug('ord_v1.Approval_Status__c===>'+ord_v1.Approval_Status__c);
                           system.debug('ord_v1.Level_1__c===>'+ord_v1.Level_1__c);
                           system.debug('ord_v1.Level_2__c===>'+ord_v1.Level_2__c);
                           system.debug('ord_v1.Level_3__c===>'+ord_v1.Level_3__c);
                           system.debug('ord_v1.SBU1__c===>'+ord_v1.SBU1__c);
                           
                    /* Chcking Record is locked or not for SBU1_Order_Credit Approval */       
                     if(Approval.isLocked(ord.id)){
                         
                     }else{
                           
                           Approval.ProcessSubmitRequest req1 =  new Approval.ProcessSubmitRequest();
                           req1.setObjectId(ord.id);
                           
                           // Submit the record to specific process and skip the criteria evaluation
                           req1.setProcessDefinitionNameOrId('SBU1_Order_Credit');
                           req1.setSkipEntryCriteria(false);
                        system.debug('req1===>'+req1);          
                           // Submit the approval request for the account
                           Approval.ProcessResult result = Approval.process(req1);
                     }     
                       }
                    /* SBU1_Order_Credit Approval calling end */ 
                    
                    /* SBU4_Order_Credit Approval calling  start*/ 
                    
                    If(ord.Credit_Status__c=='Need Approval' && ord_v1.Approval_Status__c=='Submitted' && ord_v1.Approval_Status__c!='Approved' && ord_v1.Level_1__c== true && 
                    ord_v1.Level_2__c== true && ord_v1.Level_3__c== false && ord_v1.Level_4__c== false && ord_v1.SBU1__c=='AD' || ord_v1.SBU1__c=='AE'){  
                        
                          /* Chcking Record is locked or not for SBU4_Order_Credit Approval */       
                     if(Approval.isLocked(ord.id)){
                         
                     }else{
                          Approval.ProcessSubmitRequest req1 =  new Approval.ProcessSubmitRequest();
                          req1.setObjectId(ord.id);
                          
                          // Submit the record to specific process and skip the criteria evaluation
                          req1.setProcessDefinitionNameOrId('SBU4_Order_Credit');
                          req1.setSkipEntryCriteria(false);
                        system.debug('req1===>'+req1);          
                          // Submit the approval request for the account
                          Approval.ProcessResult result = Approval.process(req1); 
                     }
                    }
                    
                    /* SBU4_Order_Credit Approval calling  end*/ 
                }
               
            }

        } catch (Exception e) {
            apiLog.Exception_Description__c=String.valueOf(e);

        }finally{
            insert apiLog;
        }
        

    }

    @AuraEnabled
    public static String APIcalloutCreditLimitExposure_v1(String SoId) {
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='Credit Limit- F31';
        HttpResponse resp;
        try {
            String allfields=HttpUtils.getAllFields('Order',SoId);
            // System.debug('allfields '+allfields);

            Order ord=Database.query(allfields);
            apiLog.Order__c=ord.Id;
            apiLog.Request__c='Credit Limit- F31';
            resp = HttpUtils.doPostWithBasicAuth('CreditLimitExposure',ord.Account.SAP_Customer_Code__c+'&Credit_Control_Area=1000', label.SAP_username, label.SAP_password);

            apiLog.Response_Code__c=resp.getStatus();
            apiLog.Response__c=resp.getBody();
            apiLog.Status__c=String.valueOf(resp.getStatusCode());
            system.debug('=====F31 Response======='+resp.getBody());
            string results='';

            if(resp.getStatusCode() == 200) {
                List<IntegrationRequestBuilder.CreditLimitExposure> soResponseList=IntegrationRequestBuilder.CreditLimitExposureRequestparse(resp.getBody());
                return JSON.serialize(soResponseList);
            }

        } catch (Exception e) {
            apiLog.Exception_Description__c=String.valueOf(e);
            return 'Something went wrong , please try again .';
        }finally{
            insert apiLog;
        }
        return '';
    }

    @AuraEnabled
    public static String APIcalloutCreditLimitExposure(String SoId){
        try {
            List<ProcessInstanceWorkitem> pworkitem=[Select Id,ProcessInstanceId FROM ProcessInstanceWorkitem WHERE Id=:SoId];
            ProcessInstance pi=new ProcessInstance();
            if(pworkitem.size()>0){
                pi=[Select Id,TargetObjectId  FROM ProcessInstance WHERE Id=:pworkitem[0].ProcessInstanceId];
            }

            String s=APIcalloutCreditLimitExposure_v1(pi.TargetObjectId);
            return s;
        } catch (Exception e) {
            return 'Something went wrong , please try again .';
        }

    }

    @AuraEnabled
    public static Order getL3Status(String SoId){
        try {
            ProcessInstanceWorkItem pworkitem = [Select Id, ProcessInstance.TargetObjectId FROM ProcessInstanceWorkItem WHERE Id =: SoId];

            Order ord = [SELECT Id, Level_2__c, AccountId, Account.SAP_Customer_Code__c, Account.Company_Code__r.Company_Code__c
                        FROM Order WHERE Id =: pworkitem.ProcessInstance.TargetObjectId];

            return ord;
        }
        catch (Exception e) {
            return null;
        }
    }

    @future(callout=true)
    public static void APIcalloutSalesOrderCreditRelease(Set<String> s){
        List<Order> od=[SELECT Id,SAP_Doc_no__c FROM Order WHERE Id IN : s];
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='Credit Release';
        apiLog.Order__c=od[0].Id;
        HttpResponse resp;
        try {
            //apiLog.Request__c='Credit Release';
            Map<String,String> mpRequest=new Map<String,String>();
            mpRequest.put('sale_order_no',od[0].SAP_Doc_no__c);
            resp = HttpUtils.doPostWithBasicAuth('CreditRelease',JSON.serialize(mpRequest), label.SAP_username, label.SAP_password);

            apiLog.Request__c=JSON.serialize(mpRequest);
            apiLog.Response_Code__c=resp.getStatus();
            apiLog.Response__c=resp.getBody();
            apiLog.Status__c=String.valueOf(resp.getStatusCode());
            system.debug('=====F31 Response======='+resp.getBody());
            string results='';

            if(resp.getStatusCode() == 200) {
                IntegrationRequestBuilder.CreditRelease soResponse=IntegrationRequestBuilder.CreditReleaseRequestparse(resp.getBody());
                if(soResponse.MSG_TYPE !='ERROR'){

                }
            }

        } catch (Exception e) {
            apiLog.Exception_Description__c=String.valueOf(e);
        }finally{
            insert apiLog;
        }

    }


    @AuraEnabled
    public static void APICalloutGetInvoices(String recordId) {
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='Get Invoices';
        apiLog.Order__c=recordId;

        HttpResponse resp;
        try {
            String SoId=recordId;
            String allfields=HttpUtils.getAllFields('Order',SoId);
            // System.debug('allfields '+allfields);
            Order ord_v1=Database.query(allfields);

            Map<String, Invoice__c> invoiceMap = new Map<String, Invoice__c>();
            for(Invoice__c inv : [SELECT Id, Invoice_No__c FROM Invoice__c WHERE Order__c =: recordId]) {
                invoiceMap.put(inv.Invoice_No__c, inv);
            }

            Map<Decimal, Id> sapLineNoWiseOrderItems = new Map<Decimal, Id>();
            for(OrderItem ordItem : [SELECT Id, SAP_Line_No__c FROM OrderItem WHERE OrderId =: recordId AND SAP_Line_No__c != null]) {
                sapLineNoWiseOrderItems.put(ordItem.SAP_Line_No__c, ordItem.Id);
            }

            Map<String, Id> salesUomMap = new Map<String, Id>();
            for(Base_UOM_Master__c baseUOM : [SELECT Name, Id FROM Base_UOM_Master__c]) {
                salesUomMap.put(baseUOM.Name, baseUOM.Id);
            }

           
            String param = '&VBELN='+ord_v1.SAP_Doc_no__c;
            system.debug('param'+param);
            system.debug('param2'+'&VBELN='+ord_v1.SAP_Doc_no__c);
             apiLog.Request__c=param;
            resp = HttpUtils.doPostWithBasicAuth('Invoice',  param /* ord_v1.SAP_Doc_no__c */, label.SAP_username, label.SAP_password);

            apiLog.Response_Code__c=resp.getStatus();
            apiLog.Status__c=String.valueOf(resp.getStatusCode());
            system.debug('=====FD32 Response======='+resp.getBody());
            apiLog.Response__c=resp.getBody();
            string results='';

            if(resp.getStatusCode() == 200) {
                System.debug(resp.getBody());
                List<IntegrationRequestBuilder.GetInvoiceResponse> invoiceResponse=IntegrationRequestBuilder.GetInvoiceResponseParse(resp.getBody());

                 Set<String> plantIds=new Set<String>();
      	        Set<String> ItemMasterIds=new Set<String>();
                  Set<String> doNo=new Set<String>();
                for(IntegrationRequestBuilder.GetInvoiceResponse row: invoiceResponse){
                    for(IntegrationRequestBuilder.ZINVOICE zinvoice: row.ZINVOICE){
                        plantIds.add(zinvoice.PLANT);
             	        ItemMasterIds.add(zinvoice.INV_MATERIAL);
                         doNo.add(zinvoice.DEL_NO);
                    }
                }
                List<Delivery_Order__c> doList=[Select Id,Name,Account__c FROM Delivery_Order__c WHERE Name IN:doNo];
                Map<String,String> mpDocId=new Map<String,String>();
                Map<String,String> mpAccountIds=new Map<String,String>();
                for(Delivery_Order__c row:doList){
                    mpDocId.put(row.Name,row.Id);
                    mpAccountIds.put(row.Name ,row.Account__c);
                }

                 List<Plant_Code__c> plantList=new List<Plant_Code__c>();
                plantList=[SELECT Id,Name FROM Plant_Code__c WHERE Name IN:plantIds];
                //get Plant code 
                Map<String,String> mpplantIds=new Map<String,String>();
                for(Plant_Code__c pc:plantList){
                    mpplantIds.put(pc.Name,pc.Id);
                }
                
                List<Product2> productList=new List<Product2>();
                productList=[SELECT Id,ProductCode FROM Product2 WHERE ProductCode IN:ItemMasterIds];
                //get item code 
                Map<String,String> mpproductListIds=new Map<String,String>();
                for(Product2 pc:productList){
                    mpproductListIds.put(pc.ProductCode,pc.Id);
                }

                List<Invoice__c> invoiceList=new List<Invoice__c>();
                for(IntegrationRequestBuilder.GetInvoiceResponse row: invoiceResponse){
                    for(IntegrationRequestBuilder.ZINVOICE zinvoice: row.ZINVOICE){
                        Invoice__c inv = new Invoice__c();
                        if(invoiceMap.containsKey(zinvoice.INVOICE)) {
                            inv.Id = invoiceMap.get(zinvoice.INVOICE).Id;
                        } else {
                            inv.Order__c = ord_v1.Id;
                        }
                        if(String.isNotBlank(zinvoice.ITM_NO)) {
                            if(sapLineNoWiseOrderItems.containsKey(Decimal.valueOf(zinvoice.ITM_NO))) {
                                inv.Order_Product__c = sapLineNoWiseOrderItems.get(Decimal.valueOf(zinvoice.ITM_NO));
                            }
                        }
                        inv.Quantity__c = Decimal.valueOf(zinvoice.QTY);
                        inv.Invoice_No__c = zinvoice.INVOICE;
                        if(String.isNotBlank(zinvoice.SALES_UOM)) {
                            if(salesUomMap.containsKey(zinvoice.SALES_UOM)) {
                                inv.Sales_UOM__c = salesUomMap.get(zinvoice.SALES_UOM);
                            }
                        }
                         if(mpproductListIds.get(zinvoice.INV_MATERIAL)!=null){
                            inv.Item_Master__c =mpproductListIds.get(zinvoice.INV_MATERIAL);
                        }
                         inv.Item_Discription__c=zinvoice.INV_MAT_DESC;
                        if(mpplantIds.get(zinvoice.PLANT)!=null){
                            inv.Plant_Code__c=mpplantIds.get(zinvoice.PLANT);
                        }
                        inv.Delivery_Order__c=  mpDocId.get(zinvoice.DEL_NO);
                        inv.Account__c=  mpAccountIds.get(zinvoice.DEL_NO);
                         inv.Delivery_No__c = zinvoice.DEL_NO;
                        inv.INV_MAT_DESC__c = zinvoice.INV_MAT_DESC;
                        inv.Batch__c = zinvoice.BATCH;

                        invoiceList.add(inv);
                    }
                }
                UPSERT invoiceList;
            }

        }
        catch(Exception e) {
            apiLog.Exception_Description__c=String.valueOf(e);
        }
        finally{
            insert apiLog;
        }
    }


    @AuraEnabled
    public static String APICalloutOutstandingReport(String recordId, String companyCode, String customerCode, String fromDate, String toDate) {
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='Customer Outstanding';
        apiLog.Account__c=recordId;
        HttpResponse resp;

        try {
            System.debug('outstanding report');
            apiLog.Request__c='&Companycode='+companyCode+'&FrmCustomer='+customerCode+'&ToCustomer='+customerCode+'&FrmDate='+fromDate+'&ToDate='+toDate;
            String param = '&Companycode='+companyCode+'&FrmCustomer='+customerCode+'&ToCustomer='+customerCode+'&FrmDate='+fromDate+'&ToDate='+toDate;
            resp = HttpUtils.doPostWithBasicAuth('OutstandingReport', param, label.SAP_username, label.SAP_password);

            apiLog.Response_Code__c=resp.getStatus();
            apiLog.Status__c=String.valueOf(resp.getStatusCode());

            if(resp.getStatusCode() == 200) {
                 apiLog.Response__c=resp.getBody();
                // if(String.isNotBlank(resp.getBody())) {
                    return resp.getBody();
                // } else {
                    // return '[{"COMPANYCODE":"1000","CUSTOMER":"0005000008","CUSTOMER_NAME":"Bengal Metal Industries","DOCUMENT_TYPE":"DR","DOCUMENT_NO":"1218000087","BILLNO":"","BASELINE_DATE":"2020-11-05","NETAMT_INR":153.52,"NOOF_DAYS":0,"DUE_DATE":"2020-11-05","ARREARS":"     1222","PROFIT_CENTER":"","TOTALITEM_DUE":0,"TOTALITEM_NOTDUE":153.52,"TOTALOPEN_ITEM":0,"TOTAL":153.52},{"COMPANYCODE":"1000","CUSTOMER":"0005000008","CUSTOMER_NAME":"Bengal Metal Industries","DOCUMENT_TYPE":"DR","DOCUMENT_NO":"1218000088","BILLNO":"","BASELINE_DATE":"2020-11-05","NETAMT_INR":10,"NOOF_DAYS":0,"DUE_DATE":"2020-11-05","ARREARS":"     1222","PROFIT_CENTER":"","TOTALITEM_DUE":0,"TOTALITEM_NOTDUE":10,"TOTALOPEN_ITEM":0,"TOTAL":163.52},{"COMPANYCODE":"1000","CUSTOMER":"0005000008","CUSTOMER_NAME":"Bengal Metal Industries","DOCUMENT_TYPE":"DR","DOCUMENT_NO":"1218000156","BILLNO":"","BASELINE_DATE":"2020-11-09","NETAMT_INR":230.61,"NOOF_DAYS":0,"DUE_DATE":"2020-11-09","ARREARS":"     1218","PROFIT_CENTER":"","TOTALITEM_DUE":0,"TOTALITEM_NOTDUE":230.61,"TOTALOPEN_ITEM":0,"TOTAL":394.13},{"COMPANYCODE":"1000","CUSTOMER":"0005000008","CUSTOMER_NAME":"Bengal Metal Industries","DOCUMENT_TYPE":"DR","DOCUMENT_NO":"1218000157","BILLNO":"","BASELINE_DATE":"2020-11-09","NETAMT_INR":230.61,"NOOF_DAYS":0,"DUE_DATE":"2020-11-09","ARREARS":"     1218","PROFIT_CENTER":"","TOTALITEM_DUE":0,"TOTALITEM_NOTDUE":230.61,"TOTALOPEN_ITEM":0,"TOTAL":624.74},{"COMPANYCODE":"1000","CUSTOMER":"0005000008","CUSTOMER_NAME":"Bengal Metal Industries","DOCUMENT_TYPE":"DR","DOCUMENT_NO":"1218000158","BILLNO":"","BASELINE_DATE":"2020-11-09","NETAMT_INR":230.61,"NOOF_DAYS":0,"DUE_DATE":"2020-11-09","ARREARS":"     1218","PROFIT_CENTER":"","TOTALITEM_DUE":0,"TOTALITEM_NOTDUE":230.61,"TOTALOPEN_ITEM":0,"TOTAL":855.35},{"COMPANYCODE":"1000","CUSTOMER":"0005000008","CUSTOMER_NAME":"Bengal Metal Industries","DOCUMENT_TYPE":"DR","DOCUMENT_NO":"1218000159","BILLNO":"","BASELINE_DATE":"2020-11-09","NETAMT_INR":230.61,"NOOF_DAYS":0,"DUE_DATE":"2020-11-09","ARREARS":"     1218","PROFIT_CENTER":"","TOTALITEM_DUE":0,"TOTALITEM_NOTDUE":230.61,"TOTALOPEN_ITEM":0,"TOTAL":1085.96}]';
                // }
            }
            return null;

        } catch (Exception e) {
            apiLog.Exception_Description__c=String.valueOf(e);
            throw new AuraHandledException(e.getMessage());
        } finally {
            insert apiLog;
        }
    }


    @AuraEnabled
    public static string APICalloutCreditControl(String accountId, String orderId, String companyCode, String customerCode, String fromYear, String toYear) {
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='Credit Control';
        apiLog.Account__c=accountId;
        apiLog.Order__c=orderId;

        try {
            apiLog.Request__c='Credit Control';
            String param = '&Companycode='+companyCode+'&FrmCustomer='+customerCode+'&ToCustomer='+customerCode+'&Frmyear='+fromYear+'&Toyear='+toYear;
            HttpResponse resp = HttpUtils.doPostWithBasicAuth('CreditControl', param, label.SAP_username, label.SAP_password);

            apiLog.Response_Code__c=resp.getStatus();
            apiLog.Status__c=String.valueOf(resp.getStatusCode());

            if(resp.getStatusCode() == 200) {
                 apiLog.Response__c=resp.getBody();
                return resp.getBody();
            }
            return null;
        }
        catch (Exception e) {
            apiLog.Exception_Description__c=String.valueOf(e);
            throw new AuraHandledException(e.getMessage());
        }
        finally {
            insert apiLog;
        }
    }


    @AuraEnabled
    public static string APICalloutCustomerAgeingReport(String accountId, String orderId, String companyCode, String customerCode, String fromYear, String toYear) {
        API_Log__c apiLog = new API_Log__c();
        apiLog.Log_Name__c='Customer Ageing Report';
        apiLog.Account__c=accountId;
        apiLog.Order__c=orderId;

        try {
            apiLog.Request__c='&Companycode='+companyCode+'&FrmCustomer='+customerCode+'&ToCustomer='+customerCode+'&Frmyear='+fromYear+'&Toyear='+toYear;
            String param = '&Companycode='+companyCode+'&FrmCustomer='+customerCode+'&ToCustomer='+customerCode+'&Frmyear='+fromYear+'&Toyear='+toYear;
            HttpResponse resp = HttpUtils.doPostWithBasicAuth('CustomerAgeing', param, label.SAP_username, label.SAP_password);

            apiLog.Response_Code__c=resp.getStatus();
            apiLog.Status__c=String.valueOf(resp.getStatusCode());

            if(resp.getStatusCode() == 200) {
                apiLog.Response__c=resp.getBody();
                return resp.getBody();
            }
            return null;
        }
        catch (Exception e) {
            apiLog.Exception_Description__c=String.valueOf(e);
            throw new AuraHandledException(e.getMessage());
        }
        finally {
            insert apiLog;
        }
    }



    @AuraEnabled
    public static string getInvoiceTrackingLinksExport(String orderId, List<String> trackingIds) {
        API_Log__c apiLog = new API_Log__c();
        apiLog = new API_Log__c();
        apiLog.Log_Name__c='GoComet';
        apiLog.Order__c=orderId;

        try {
            apiLog.Request__c='GoComet';
            String param;
            for(String tc : trackingIds) {
                if(String.isBlank(param)) {
                    param = 'tracking_numbers[]=' + tc;
                } else {
                    param = param + '&tracking_numbers[]=' + tc;
                }
            }

            HttpResponse res = HttpUtils.doGetGoCometWithAuth('GoCometLiveTracking', param, Label.GoComet_email, Label.GoComet_password, false);
            System.debug(res.getBody());

            return res.getBody();

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
        finally {
            insert apiLog;
        }
    }


    @AuraEnabled
    public static string getVIMLiveTrackingLink(String customer_code,String invoice_numbers) {
    try {
            return VIMTrackingAPI.getTrackingStatus( customer_code, invoice_numbers);

        } catch (Exception e) {
        
            throw new AuraHandledException(e.getMessage());
        }
    }
}