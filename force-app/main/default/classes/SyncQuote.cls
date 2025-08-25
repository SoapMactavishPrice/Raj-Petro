public class SyncQuote {
    Id recordId {get; set;}
    
    public SyncQuote() {
        recordId = Apexpages.currentPage().getParameters().get('id');
    }
    
    public PageReference syncQuoteOpp(){
        set<Id> qId = new set<Id>(); 
        set<Id> opptyId = new set<Id>(); 
        map<Id,Id> quoToOppty = new map<Id,Id>();
        
        string quote = 'Select Id,Name,AccountId,AdditionalAddress,AdditionalCity,AdditionalCountry,AdditionalCountryCode,AdditionalGeocodeAccuracy,AdditionalLatitude,AdditionalLongitude,AdditionalName,AdditionalPostalCode,AdditionalState,AdditionalStateCode,AdditionalStreet,BillingAddress,BillingCity,BillingCountry,BillingCountryCode,BillingGeocodeAccuracy,BillingLatitude,BillingLongitude,BillingName,BillingPostalCode,BillingState,BillingStateCode,BillingStreet,Bill_to_Party__c,CanCreateQuoteLineItems,Company_Master__c,ContactId,ContractId,CreatedById,CreatedDate,CurrencyIsoCode,Delivery_Plant__c,Description,Discount,Distribution_Channel__c,Division__c,Document_Currency__c,Document_Type__c,Document_upload__c,Email,Email__c,Enquiry_No__c,Exchange_Rate__c,ExpirationDate,Fax,GrandTotal,Gross_Wt__c,Inco_Remark__c,Inco_Terms__c,Instruction_Description__c,Instruction_Type__c,IsDeleted,IsSyncing,LastModifiedById,LastModifiedDate,LastReferencedDate,LastViewedDate,LineItemCount,Material_Freight_Group__c,Name_HPF__c,Net_Wt__c,OpportunityId,Order_Reason__c,Other_Payment_Terms__c,Over_Delivery_Tolerance__c,OwnerId,Partner_code__c,Partner_function__c,Payment_Terms__c,Phone,Phone__c,Plant_Code__c,PO_Date__c,PO_No__c,Pricebook2Id,Price_Book_Status__c,Price_Book__c,QuoteNumber,QuoteToAddress,QuoteToCity,QuoteToCountry,QuoteToCountryCode,QuoteToGeocodeAccuracy,QuoteToLatitude,QuoteToLongitude,QuoteToName,QuoteToPostalCode,QuoteToState,QuoteToStateCode,QuoteToStreet,Quote_Date__c,Quote_Document_No__c,Quote_Document_Version__c,Quote_Remarks__c,Rejection_Reason__c,Route__c,Sales_Group__c,Sales_office__c,Sales_Organisation__c,ShippingAddress,ShippingCity,ShippingCountry,ShippingCountryCode,ShippingGeocodeAccuracy,ShippingHandling,ShippingLatitude,ShippingLongitude,ShippingName,ShippingPostalCode,ShippingState,ShippingStateCode,ShippingStreet,Shipping_Plant__c,Ship_to_Party__c,Srno_HS__c,Srno_HT__c,Status,Status__c,Subject__c,Subtotal,SystemModstamp,Tax,Text_Description__c,Text_Type__c,TotalPrice,Total_Wt__c,Under_Delivery_Tolerance__c,UnLimited_Tolerance__c,Valid_from__c,Valid_To__c from Quote where Id  =:  recordId';
        Quote quo = database.query(Quote);//,Reqd_Del_Date__c
        string oppId = quo.OpportunityId;
        if(quo.Status != 'Accepted') {
            ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'Make Sure Quote Stage Is Accepted Before Sync'));
            return null;
        }
        
        string lineItem = 'Select Batch_No__c,CreatedById,CreatedDate,CurrencyIsoCode,Description,Discount,Display_Name__c,Enquiry_Document_Line_Item_No__c,Enquiry_Document_No__c,First_Date__c,HSN_Code__c,Id,IsDeleted,Item_Category__c,Item_Code_Temp__c,Item_Group_Temp__c,Item_HSN_Code__c,Item_Name_Temp__c,Item_No_Temp__c,Item_Plant_Code__c,LastModifiedById,LastModifiedDate,LastReferencedDate,LastViewedDate,LineNumber,ListPrice,OpportunityLineItemId,Plant_Code__c,PricebookEntryId,Product2Id,Product_Temp__c,Quantity,QuoteId,Sales_UOM__c,ServiceDate,SortOrder,Subtotal,SystemModstamp,TotalPrice,UnitPrice FROM QuoteLineItem where QuoteId =:  recordId order by SystemModstamp';
        List<QuoteLineItem> quoLineItem = database.query(lineItem);        
        system.debug('quoLineItem'+quoLineItem.size()+'  '+quoLineItem);
        
        string Qcrlist = 'Select Amount__c,Quote_Product__c,Product_Name__c,Calculation_Type__c,Condition_Type__c,CreatedById,CreatedDate,CurrencyIsoCode,Document_Amount__c,Enquiry_Product__c,Exchange_Rate__c,From_Step_No__c,Id,Input__c,IsDeleted,Is_SubTotal_Column__c,LastActivityDate,LastModifiedById,LastModifiedDate,Manual_Entry__c,Name,PlusMinus__c,Quantity__c,Quote__c,Step_No__c,SystemModstamp,To_Step_No__c FROM Quote_Condition__c where Quote__c =:  recordId order by SystemModstamp';
        List<Quote_Condition__c> QCLineItem = database.query(Qcrlist);  
        system.debug('Quote Condtion'+QCLineItem.size()+'  '+QCLineItem);
        
        List<Enquiry_Condition__c> UpdateECllist = new List<Enquiry_Condition__c>();
        string Ecrlist = 'Select Amount__c,Calculation_Type__c,Condition_Type__c,CreatedById,CreatedDate,CurrencyIsoCode,Document_Amount__c,Enquiry_Product__c,Enquiry__c,Exchange_Rate__c,From_Step_No__c,Id,Input__c,IsDeleted,Is_SubTotal_Column__c,LastActivityDate,LastModifiedById,LastModifiedDate,Manual_Entry__c,Name,PlusMinus__c,Quantity__c,Step_No__c,SystemModstamp,To_Step_No__c FROM Enquiry_Condition__c where Enquiry__c =: oppId order by SystemModstamp';
        List<Enquiry_Condition__c> ECline = database.query(Ecrlist);
        system.debug('Ebquiry Condtion'+ECline.size()+'  '+ECline);
        map<Id,Enquiry_Condition__c>EClineMap = new map<Id,Enquiry_Condition__c>();
        for(Enquiry_Condition__c  qp : ECline){
            EClineMap.put(qp.Enquiry_Product__c, qp);
        }
        system.debug('Ebquiry Condtion EClineMap'+EClineMap.size()+'  '+EClineMap);
        system.debug(QCLineItem.size());
        for(Quote_Condition__c optl : QCLineItem){
            if(EClineMap.containskey(optl.Enquiry_Product__c) && ECline.size() > 0){
                system.debug('inside if');
                Enquiry_Condition__c opt = new Enquiry_Condition__c();
                opt.Id = EClineMap.get(optl.Enquiry_Product__c).id;
                opt.Enquiry__c = quo.OpportunityId;
                opt.Name = optl.Name;
               opt.Amount__c = optl.Amount__c;
                opt.Calculation_Type__c = optl.Calculation_Type__c;
                opt.Condition_Type__c = optl.Condition_Type__c;
                opt.Document_Amount__c = optl.Document_Amount__c;
                opt.Enquiry_Product__c = optl.Enquiry_Product__c;
                opt.Exchange_Rate__c = optl.Exchange_Rate__c;
                opt.From_Step_No__c = optl.From_Step_No__c;
                opt.Input__c = optl.Input__c;
                opt.Is_SubTotal_Column__c = optl.Is_SubTotal_Column__c;
                opt.Manual_Entry__c = optl.Manual_Entry__c;
                opt.PlusMinus__c = optl.PlusMinus__c;
                opt.Quantity__c = optl.Quantity__c;
                opt.Step_No__c = optl.Step_No__c;
                opt.To_Step_No__c = optl.To_Step_No__c;
                
                UpdateECllist.add(opt);
            }
             else{
                system.debug('inside else');
                Enquiry_Condition__c opt = new Enquiry_Condition__c();
                opt.Enquiry__c = quo.OpportunityId;
                opt.Name = optl.Name;
                opt.Amount__c = optl.Amount__c;
                opt.Calculation_Type__c = optl.Calculation_Type__c;
                opt.Condition_Type__c = optl.Condition_Type__c;
                opt.Document_Amount__c = optl.Document_Amount__c;
                opt.Enquiry_Product__c = optl.Enquiry_Product__c;
                opt.Exchange_Rate__c = optl.Exchange_Rate__c;
                opt.From_Step_No__c = optl.From_Step_No__c;
                opt.Input__c = optl.Input__c;
                opt.Is_SubTotal_Column__c = optl.Is_SubTotal_Column__c;
                opt.Manual_Entry__c = optl.Manual_Entry__c;
                opt.PlusMinus__c = optl.PlusMinus__c;
                opt.Quantity__c = optl.Quantity__c;
                opt.Step_No__c = optl.Step_No__c;
                opt.To_Step_No__c = optl.To_Step_No__c;
                
                UpdateECllist.add(opt); 
            }
          
        }
        
        if(UpdateECllist.size() > 0){
            upsert UpdateECllist;
        }

        
        
        List<OpportunityLineItem> UpdateQpllist = new List<OpportunityLineItem>();

        string opptylineItem = 'Select Batch_No__c,CreatedById,CreatedDate,CurrencyIsoCode,Description,Discount,Display_Name__c,First_Date__c,HSN_Code__c,Id,IsDeleted,Item_Category__c,Item_Code_Temp__c,Item_Group_Temp__c,Item_HSN_Code__c,Item_Name_Temp__c,Item_No_Temp__c,Item_Plant_Code__c,LastModifiedById,LastModifiedDate,LastReferencedDate,LastViewedDate,Line_Item_No__c,ListPrice,Name,OpportunityId,Plant_Code__c,PricebookEntryId,Product2Id,ProductCode,Product_Temp__c,Quantity,Sales_UOM__c,ServiceDate,SortOrder,SystemModstamp,Tax_Code__c,TotalPrice,UnitPrice FROM OpportunityLineItem where OpportunityId =: oppId order by SystemModstamp';
        List<OpportunityLineItem> optyline = database.query(opptylineItem);
        map<Id,OpportunityLineItem>lineMap = new map<Id,OpportunityLineItem>();
        for(OpportunityLineItem  qp : optyline){
            lineMap.put(qp.Product2Id, qp);
        }
        Opportunity op = new Opportunity();
        op.Id = oppId;
        
        op.Delivery_Plant__c = quo.Delivery_Plant__c;
        op.Sales_Organisation__c= quo.Sales_Organisation__c;
        op.Distribution_Channel__c = quo.Distribution_Channel__c;
        op.Division__c = quo.Division__c;
        op.Plant_Code__c = quo.Plant_Code__c;
        op.Sales_office__c = quo.Sales_office__c;
        op.Sales_Group__c = quo.Sales_Group__c;
        op.Inco_Terms__c =quo.Inco_Terms__c;
        op.Inco_Remark__c = quo.Inco_Remark__c;
        
        op.Order_Reason__c= quo.Order_Reason__c;
        op.Exchange_Rate__c = quo.Exchange_Rate__c;
        op.Total_Wt__c = quo.Total_Wt__c;
        op.Shipping_Plant__c = quo.Shipping_Plant__c;
        op.Route__c = quo.Route__c;
        op.Material_Freight_Group__c = quo.Material_Freight_Group__c;
        op.Over_Delivery_Tolerance__c =quo.Over_Delivery_Tolerance__c;
        op.Under_Delivery_Tolerance__c = quo.Under_Delivery_Tolerance__c;
        
        op.Net_Wt__c= quo.Net_Wt__c;
        op.Gross_Wt__c = quo.Gross_Wt__c;
        op.Status__c = quo.Status__c;
        op.PO_No__c = quo.PO_No__c;
        op.PO_Date__c = quo.PO_Date__c;
        op.Valid_To__c = quo.Valid_To__c;
        op.Valid_from__c =quo.Valid_from__c;
       // op.Reqd_Del_Date__c = quo.Reqd_Del_Date__c;
        
        op.Delivery_Plant__c= quo.Delivery_Plant__c;
        op.Payment_Terms__c = quo.Payment_Terms__c;
        op.Other_Payment_Terms__c = quo.Other_Payment_Terms__c;
        op.Bill_to_Party__c = quo.Bill_to_Party__c;
        op.Ship_to_Party__c = quo.Ship_to_Party__c;
        
        system.debug(quoLineItem.size());
        for(QuoteLineItem optl : quoLineItem){
            if(lineMap.containskey(optl.Product2Id) && optyline.size() > 0){
                system.debug('inside if');
                OpportunityLineItem opt = new OpportunityLineItem();
                opt.OpportunityId = quo.OpportunityId;
                opt.Id = lineMap.get(optl.Product2Id).Id;
                opt.UnitPrice = optl.UnitPrice;
                opt.Quantity = optl.Quantity;
                //opt.PricebookEntryId = optl.PricebookEntryId;
                opt.Discount = optl.Discount;
                opt.Description = optl.Description;
                opt.Batch_No__c = optl.Batch_No__c;
                opt.Display_Name__c = optl.Display_Name__c;
                opt.First_Date__c = optl.First_Date__c;
                opt.HSN_Code__c = optl.HSN_Code__c;
                opt.Item_Category__c = optl.Item_Category__c;
                opt.Item_Code_Temp__c = optl.Item_Code_Temp__c;
                opt.Item_Group_Temp__c = optl.Item_Group_Temp__c;
                opt.Item_HSN_Code__c = optl.Item_HSN_Code__c;
                opt.Item_Name_Temp__c = optl.Item_Name_Temp__c;
                opt.Item_No_Temp__c = optl.Item_No_Temp__c;
                opt.Item_Plant_Code__c = optl.Item_Plant_Code__c;
                opt.Plant_Code__c = optl.Plant_Code__c;
                opt.Product_Temp__c = optl.Product_Temp__c;
                opt.Sales_UOM__c = optl.Sales_UOM__c;
                UpdateQpllist.add(opt);
            }
             else{
                system.debug('inside else');
                OpportunityLineItem opt = new OpportunityLineItem();
                opt.OpportunityId = quo.OpportunityId;
                opt.Product2Id = optl.Product2Id;
                opt.UnitPrice = optl.UnitPrice;
                opt.Quantity = optl.Quantity;
                opt.Discount = optl.Discount;
                opt.Description = optl.Description;
                opt.PricebookEntryId = optl.PricebookEntryId;
                opt.Batch_No__c = optl.Batch_No__c;
                opt.Display_Name__c = optl.Display_Name__c;
                opt.First_Date__c = optl.First_Date__c;
                opt.HSN_Code__c = optl.HSN_Code__c;
                opt.Item_Category__c = optl.Item_Category__c;
                opt.Item_Code_Temp__c = optl.Item_Code_Temp__c;
                opt.Item_Group_Temp__c = optl.Item_Group_Temp__c;
                opt.Item_HSN_Code__c = optl.Item_HSN_Code__c;
                opt.Item_Name_Temp__c = optl.Item_Name_Temp__c;
                opt.Item_No_Temp__c = optl.Item_No_Temp__c;
                opt.Item_Plant_Code__c = optl.Item_Plant_Code__c;
                opt.Plant_Code__c = optl.Plant_Code__c;
                opt.Product_Temp__c = optl.Product_Temp__c;
                opt.Sales_UOM__c = optl.Sales_UOM__c;
                UpdateQpllist.add(opt);
            }
          
        }
        
        if(UpdateQpllist.size() > 0){
            upsert UpdateQpllist;
        }
        update op;
        
        PageReference pgref = new PageReference('/'+quo.OpportunityId);
        pgref.setRedirect(true);
        return pgref;
    }
}