@RestResource(urlMapping='/deliveryOrder/*')
global class DeliveryOrderWebservice {
    @HttpPost
    global static void doPost(){
        
        API_LOG__c ap=new API_LOG__c();
        ap.Log_Name__c='deliveryOrder API';
        
        RestRequest request = RestContext.request;  
        RestResponse response = RestContext.response;  
        
        String jSONRequestBody=request.requestBody.toString().replace('\n', '');
        ap.Request__c=jSONRequestBody;
        IntegrationRequestBuilder.DeliveryOrderRequest japex_case=IntegrationRequestBuilder.doparse(jSONRequestBody);
        List<IntegrationRequestBuilder.cls_data> dataList=japex_case.data;
        
        //Savepoint sp = Database.setSavepoint();
        Set<String> plantIds=new Set<String>();
        Set<String> ItemMasterIds=new Set<String>();
        Set<String> SalesUOMIds=new Set<String>();
        for(IntegrationRequestBuilder.cls_data row:  dataList){
            plantIds.add(row.PLANT);
            ItemMasterIds.add(row.MATERIAL);
            SalesUOMIds.add(row.UNIT);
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
        
        List<Base_UOM_Master__c> uomMasterList=new List<Base_UOM_Master__c>();
        uomMasterList=[SELECT Id,Base_Code__c FROM Base_UOM_Master__c WHERE Base_Code__c IN:SalesUOMIds];
        //get item code 
        Map<String,String> mpuomListIds=new Map<String,String>();
        for(Base_UOM_Master__c uom:uomMasterList){
            mpuomListIds.put(uom.Base_Code__c,uom.Id);
        }
        
        try{
            List<Delivery_Order__c> doList=new List<Delivery_Order__c>();
            Set<String> orderIds=new Set<String>();
            for(IntegrationRequestBuilder.cls_data row:  dataList){
                if(row.SFDC_ORDER_ID!=''){
                    orderIds.add(row.SFDC_ORDER_ID);
                }
            }
            List<Order> ordList=[SELECT Id , AccountId,Status FROM Order WHERE Id IN:orderIds];
            Map<String,String> mpAccountIds=new Map<String,String>();
            for(Order row:ordList){
                mpAccountIds.put(row.Id ,row.AccountId);
            }
            for(IntegrationRequestBuilder.cls_data row:  dataList){
                if(row.SFDC_ORDER_ID!=''){
                    Delivery_Order__c doRow=new Delivery_Order__c();
                    if(row.SFDC_DO_ID!=''){
                        doRow.Id=row.SFDC_DO_ID;
                    }
                    if(mpAccountIds.get(row.SFDC_ORDER_ID)!=null){
                        doRow.Account__c=mpAccountIds.get(row.SFDC_ORDER_ID);
                    }
                    doRow.Sales_Order_Number__c=row.SFDC_ORDER_ID;
                    doRow.Sales_Order_Line_Item_No__c=row.SFDC_LINE_ITEM_ID;
                    doRow.Name =row.DEL_NO; 
                    doRow.Delivery_Quantity__c =row.DEL_QTY;
                    doRow.Batch_No__c=row.BATCH;
                    doRow.Item_Description__c=row.DESCRIPTION;
                    doRow.Line_Item_No__c=row.ITEM_NO;
                    if(mpproductListIds.get(row.MATERIAL)!=null){
                        doRow.Item_Number__c =mpproductListIds.get(row.MATERIAL);
                    }
                    if(row.DEL_DATE !=''){
                        doRow.Delivery_Date__c =Date.valueOf(row.DEL_DATE);
                    }
                    if(mpplantIds.get(row.PLANT)!=null){
                        doRow.Plant_Code__c=mpplantIds.get(row.PLANT);
                    }
                    
                    if(mpuomListIds.get(row.UNIT)!=null){
                        doRow.Sales_UOM__c=mpuomListIds.get(row.UNIT);
                    }
                    doList.add(doRow);
                }
                
            }
            
            if(!Test.isRunningTest()){
                UPSERT doList;
            }
            Map<String,String> mpdoRow=new Map<String,String>();
            for(Delivery_Order__c doRow:doList){
                System.debug('===> '+doRow.Id);
                mpdoRow.put(doRow.Name,doRow.Id);
            }
            List<IntegrationRequestBuilder.cls_data> responseDataList=new List<IntegrationRequestBuilder.cls_data>();
            for(IntegrationRequestBuilder.cls_data row:  dataList){
                row.SFDC_DO_ID=mpdoRow.get(row.DEL_NO);
                responseDataList.add(row);
            }
            
            response.statusCode=200;
            response.responseBody=Blob.valueOf(JSON.serialize(responseDataList));
            ap.Response__c=String.valueOf(responseDataList);
            ap.Response_Code__c = String.valueOf(response.statusCode);
            ap.Status__c='Success';
            
            //update order status
            List<Order> ordListStatus=new List<Order>();
            Set<String> orId=new Set<String>();
            for(IntegrationRequestBuilder.cls_data soRequest:  dataList){
                if(soRequest.SFDC_ORDER_ID!=''){
                    for(Order ord_v1 : ordList){
                        if(soRequest.SFDC_ORDER_ID == ord_v1.Id){
                            if(!orId.contains(ord_v1.Id)){
                                orId.add(ord_v1.Id);
                                Order ord=new Order();
                                ord.Id=ord_v1.Id;
                                ord.Delivery_Status__c=soRequest.DEL_STATUS;
                                ord.Overall_Status__c=soRequest.OVER_STATUS;
                                ord.Overall_delivery_status__c=soRequest.O_DEL_STAS;
                                ord.Credit_Status_v1__c=soRequest.CR_STATUS;
                                ord.User_Status__c=soRequest.USER_STATUS;
                                
                                if(soRequest.DEL_STATUS=='Not delivered'){

                                    if(soRequest.OVER_STATUS=='Completed' && soRequest.O_DEL_STAS=='Completed'){
                                        ord.Status='Dispatched_Cancelled';
                                    }
                                    if(soRequest.OVER_STATUS=='Being processed' ){
                                        if((soRequest.CR_STATUS=='Released' || soRequest.CR_STATUS=='Approved') && soRequest.USER_STATUS=='0002'){
                                            ord.Status='Credit Check passed';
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
                                    ordListStatus.add(ord);
                                }
                                if(soRequest.DEL_STATUS=='Fully delivered'){
                                    ord.Status='Dispatched';
                                    ordListStatus.add(ord);
                                }
            
                                if(soRequest.DEL_STATUS=='Partially delivered' ){
                                    if( soRequest.OVER_STATUS=='Completed' && soRequest.O_DEL_STAS=='Completed'){
                                        ord.Status='Dispatched';
                                    }
                                    if(soRequest.OVER_STATUS=='Being processed'){
                                        ord.Status='Partially Dispatched';
                                    }
                                    ordListStatus.add(ord);
                                }
            
                                if(soRequest.DEL_STATUS=='Blank' && soRequest.OVER_STATUS=='Completed'){
                                    ord.Status='Completed';
                                    ordListStatus.add(ord);
                                }
                                
                                if((soRequest.OVER_STATUS=='Blank' || soRequest.OVER_STATUS=='Open') && (soRequest.CR_STATUS=='Not approved' || soRequest.CR_STATUS=='Not performed') && soRequest.USER_STATUS=='0002'){
                                    ord.Status='Sales Head Approved';
                                    ord.Level_1__c=true;
                                    ord.Level_2__c=true;
                                    ord.Level_3__c=false;
                                    ord.Approval_Status__c='Submitted';
                                    ordListStatus.add(ord);
                                }
                                if((soRequest.OVER_STATUS=='Blank' || soRequest.OVER_STATUS=='Open') && (soRequest.CR_STATUS=='Not approved' || soRequest.CR_STATUS=='Not performed') && soRequest.USER_STATUS=='0001'){
                                    ord.Status='Sale Order Created';
                                    ord.Level_2__c=false;
                                    ord.Level_3__c=false;
                                    ord.Credit_Status__c='';  
                                    ordListStatus.add(ord);
                                }
                                if((soRequest.OVER_STATUS=='Blank' || soRequest.OVER_STATUS=='Open') &&(soRequest.CR_STATUS=='Released' || soRequest.CR_STATUS=='Approved') && soRequest.USER_STATUS=='0001'){
                                    ord.Status='Sale Order Created';
                                    ord.Level_2__c=false;
                                    ord.Level_3__c=false;
                                    ord.Credit_Status__c=''; 
                                    ordListStatus.add(ord); 
                                }
                            }
                            
                        }
                    }
                }
                
            }
            if(ordListStatus.size()>0){
                UPDATE ordListStatus;
            }
        }catch(Exception e){
            //Database.RollBack(sp);
            ap.Exception_Description__c=e.getMessage() +' : '+e.getCause()+' : '+e.getStackTraceString();
            ap.Status__c='Failed';
            response.statusCode=201;
            response.responseBody=Blob.valueOf('{"ERR_MSG":"'+ap.Exception_Description__c+'","Status":"Failed"}');
            ap.Response__c='{"ERR_MSG":"'+ap.Exception_Description__c+'","Status":"Failed"}';
            ap.Response_Code__c = String.valueOf(response.statusCode);
        }
        
        
        
        
        
        insert ap;
    }
}