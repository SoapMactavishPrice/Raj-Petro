public class CreateQuoteController {
        
    public string recordID;
    public Id pid {get;set;}
    map<Id, Account> accList = new map<Id, Account>();
    public Opportunity opt;
    List<Id> conId = new List<id>();
    map<Id, List<OpportunityLineItem>> mapOpportProdItem = new map<Id, List<OpportunityLineItem>>();
    map<Id,id>ECQCIdMap = new map<Id,id>();
    map<Id, List<QuoteLineItem>> mapQLIm = new map<Id, List<QuoteLineItem>>();
    Map<Id, Id> maOppLine_QuoLi = new map<Id,Id>();
    
    public CreateQuoteController() {
        pid = ApexPages.currentPage().getparameters().get('id');
    }
    
    public Opportunity getOpportunity() {
        string query = 'Select Id,SBU1__c,Bill_to_Party__c,Bill_to_Party__r.Account__c,Ship_to_Party__c,Ship_to_Party__r.Account__c,Country__c,Name,Port_of_Destination__c,AccountId,Contact_Name__c,Contact_Name__r.Email,Contact_Name__r.Phone,Contact_Name__r.Fax,Account.BillingAddress ,Account.BillingStreet,Account.BillingState,Account.Company_Code__c,Account.BillingCity, Account.BillingCountry, Account.BillingCountryCode, Account.BillingPostalCode,Account.BillingStateCode,Account.ShippingAddress ,Account.ShippingStreet,Account.ShippingState,Account.ShippingCity, Account.ShippingCountry, Account.ShippingCountryCode,Account.ShippingPostalCode, Account.ShippingStateCode,Account_Distribution_Channel__c,AgeInDays,Amount,Budget_Confirmed__c,CampaignId,CloseDate,ContactId,ContractId,CreatedById,CreatedDate,CurrencyIsoCode,Customer_Sales_Area_Line_Item__c,Delivery_Plant__c,Description,Discovery_Completed__c,Distribution_Channel__c,Division__c,Div__c,Document_Currency__c,Document_upload__c,Enquiry_Document_Type__c,Exchange_Rate__c,Fiscal,FiscalQuarter,FiscalYear,ForecastCategory,ForecastCategoryName,Gross_Wt__c,HasOpenActivity,HasOpportunityLineItem,HasOverdueTask,Inco_Remark__c,Inco_Terms__c,Instruction_Description__c,Instruction_Type__c,IsClosed,IsDeleted,IsPriorityRecord,IsWon,LastActivityDate,LastActivityInDays,LastAmountChangedHistoryId,LastCloseDateChangedHistoryId,LastModifiedById,LastModifiedDate,LastReferencedDate,LastStageChangeDate,LastStageChangeInDays,LastViewedDate,LeadSource,Loss_Reason__c,Material_Freight_Group__c,Name_HPF__c,Net_Wt__c,NextStep,Order_Reason__c,Other_Payment_Terms__c,Over_Delivery_Tolerance__c,OwnerId,Partner_code__c,Partner_function__c,Payment_Terms__c,Plant_Code__c,PO_Date__c,PO_No__c,Pricebook2Id,Price_Book_Status__c,Probability,PushCount,	Required_Delivery_Date__c,ROI_Analysis_Completed__c,Route__c,Sales_Group__c,Sales_office__c,Sales_Organisation__c,Shipping_Plant__c,Srno_HS__c,Srno_HT__c,StageName,Status__c,SyncedQuoteId,SystemModstamp,Text_Description__c,Text_Type__c,Total_Wt__c,Type,Under_Delivery_Tolerance__c,UnLimited_Tolerance__c,Valid_from__c,Valid_To__c,Sales_District__c,Reason_for_Rejection__c from Opportunity where id =: pid';
        return database.query(query);
    }
    
    public List<OpportunityLineItem> getOpportunityProduct() {
        
        List<OpportunityLineItem> productList = new List<OpportunityLineItem>();
        string query = 'Select Id,Cust_ETA__c,Container_type__c,Name,No_of_drums__c,Material_Group_1_Temp__c,Batch_No__c,CreatedById,CreatedDate,CurrencyIsoCode,Description,Discount,Display_Name__c,First_Date__c,HSN_Code__c,IsDeleted,Item_Category__c,Item_Code_Temp__c,Item_Group_Temp__c,Item_HSN_Code__c,Item_Name_Temp__c,Item_No_Temp__c,Item_Plant_Code__c,LastModifiedById,LastModifiedDate,LastReferencedDate,LastViewedDate,Line_Item_No__c,ListPrice,OpportunityId,Plant_Code__c,PricebookEntryId,Product2Id,ProductCode,Product_Temp__c,Quantity,Sales_UOM__c,ServiceDate,SortOrder,SystemModstamp,Tax_Code__c,TotalPrice,UnitPrice,No_of_drums_Text__c,Pallet__c from OpportunityLineItem where OpportunityId =: pid order by SystemModstamp';
        return database.query(query);
    }
    
    public List<Enquiry_Condition__c> getEnquiryCondtion() {
        
        List<Enquiry_Condition__c> ecList = new List<Enquiry_Condition__c>();
        string query = 'Select Amount__c,Id,Name,Calculation_Type__c,Condition_Type__c,Document_Amount__c,Enquiry__c,Enquiry_Product__c,Exchange_Rate__c,From_Step_No__c,Input__c,Is_SubTotal_Column__c,Manual_Entry__c,PlusMinus__c,Quantity__c,Step_No__c,To_Step_No__c from Enquiry_Condition__c where Enquiry__c =: pid order by SystemModstamp';
        return database.query(query);
    }
    
    public List<Enquiry_Condition_Type_Line_Item_wise__c> getEnquiryCondtionLIW() {
        
        List<Enquiry_Condition_Type_Line_Item_wise__c> ecliwList = new List<Enquiry_Condition_Type_Line_Item_wise__c>();
        string query = 'Select Amount__c,Id,Name,Enquiry_Product__c,Calculation_Type__c,Condition_Type__c,Currency__c,From_Step_No__c,Name__c,PlusMinus__c,Step_No__c,To_Step_No__c,UOM__c from Enquiry_Condition_Type_Line_Item_wise__c';
        return database.query(query);
    }
    
    public List<Enquiry_Scheduling_Line_Item_wise__c> getEnquirySheduling() {
        
        List<Enquiry_Scheduling_Line_Item_wise__c> esList = new List<Enquiry_Scheduling_Line_Item_wise__c>();
        string query = 'Select Id,Name,Confirmed_Quantity__c,Delivery_Date__c,Order_Quantity__c,Enquiry_Product__c from Enquiry_Scheduling_Line_Item_wise__c';
        return database.query(query);
    }
    
    public List<Enquiry_Detail_Text__c> getDetailText() {
        
        List<Enquiry_Detail_Text__c> DTList = new List<Enquiry_Detail_Text__c>();
        string query = 'Select Id,Name,Document_upload__c,Srno__c,Text_Type__c,Enquiry_Product__c,Text_Description__c from Enquiry_Detail_Text__c';//
        return database.query(query);
    }
    
    public List<Enquiry_Checklist__c> getChecklist() {
        
        List<Enquiry_Checklist__c> EChecklist = new List<Enquiry_Checklist__c>();
        string query = 'Select Id,Name,Active__c,Checked__c,Type__c,Enquiry__c,Checklist_Master__c from Enquiry_Checklist__c where Enquiry__c =: pid order by SystemModstamp';
        return database.query(query);
    }
    
    public List<Enquiry_Header_Special_Instruction__c> getEHSIList() {
        
        List<Enquiry_Header_Special_Instruction__c> EChecklist = new List<Enquiry_Header_Special_Instruction__c>();
        string query = 'Select Id,Name,Instruction_Description__c,Instruction_Type__c,Enquiry__c from Enquiry_Header_Special_Instruction__c where Enquiry__c =: pid order by SystemModstamp';
        return database.query(query);
    }
    
    public List<Enquiry_Header_Text__c> getEHTList() {
        
        List<Enquiry_Header_Text__c> EChecklist = new List<Enquiry_Header_Text__c>();
        string query = 'Select Id,Name,Document_upload__c,Text_Description__c,Text_Type__c,Enquiry__c,Text_ID__c from Enquiry_Header_Text__c where Enquiry__c =: pid order by SystemModstamp';
        return database.query(query);
    }
    
    public List<Enquiry_Header_Partner_Function__c> getEHPFList() {
        
        List<Enquiry_Header_Partner_Function__c> EHPFlist = new List<Enquiry_Header_Partner_Function__c>();
        string query = 'Select Id,Name,Partner_code__c,Partner_function__c,Enquiry__c from Enquiry_Header_Partner_Function__c where Enquiry__c =: pid order by SystemModstamp';
        return database.query(query);
    }
    
    public Quote CreateQuoteController() {
        Account billingacc=[SELECT Id,Name,BillingCity,BillingCountry,BillingPostalCode,BillingStateCode,BillingCountryCode,BillingState,BillingStreet,
                            State__c,Street__c,City__c,Postal_Code__c,Country__c
                            FROM Account WHERE Id=:opt.AccountId];
        System.debug('Account billingacc country'+billingacc.Country__c);
        Account Shippingacc=[SELECT Id,Name,ShippingCity,ShippingCountry,ShippingPostalCode,ShippingStateCode,ShippingCountryCode,ShippingState,ShippingStreet,
                            State__c,Street__c,City__c,Postal_Code__c,Country__c
                            FROM Account WHERE Id=:opt.Ship_to_Party__r.Account__c];
        System.debug('Account Shippingacc country'+Shippingacc.Country__c);
        Quote qo = new Quote();
        qo.Name = 'QUO-'+opt.Name;
        qo.Country__c=opt.Country__c;
        qo.Account_Backend__c = opt.AccountId;
        qo.OpportunityId = opt.Id;
        qo.ContactId =opt.Contact_Name__c;
        qo.Email = opt.Contact_Name__r.Email;
        qo.Phone = opt.Contact_Name__r.Phone;
        qo.Fax = opt.Contact_Name__r.Fax;
        qo.BillingName = billingacc.Name;
        qo.BillingCity = billingacc.City__c;
       // qo.BillingCountry = billingacc.BillingCountry;
        qo.BillingPostalCode = billingacc.Postal_Code__c;
     //   qo.BillingStateCode = billingacc.BillingStateCode;
        qo.BillingCountryCode = billingacc.Country__c;
     //   qo.BillingState = billingacc.BillingState;
        qo.BillingStreet = billingacc.Street__c;
        
        qo.ShippingName = Shippingacc.Name;
        qo.ShippingCity = Shippingacc.City__c;
     //   qo.ShippingCountry = Shippingacc.ShippingCountry;
        qo.ShippingPostalCode = Shippingacc.Postal_Code__c;
    //    qo.ShippingStateCode = Shippingacc.ShippingStateCode;
        qo.ShippingCountryCode = Shippingacc.Country__c;
   //     qo.ShippingState = Shippingacc.ShippingState;
        qo.ShippingStreet = Shippingacc.Street__c;
        
        qo.Pricebook2Id = opt.Pricebook2Id;
        qo.CurrencyIsoCode = opt.CurrencyIsoCode;
        qo.Document_Type__c = 'Quote';
        qo.Port_of_Destination__c=opt.Port_of_Destination__c;
        qo.Description =opt.Description;
        qo.Status ='Draft';
        qo.Company_Master__c= opt.Account.Company_Code__c;
        qo.Quote_Date__c = system.today();
        qo.Quote_Document_Version__c ='V1';
        
        qo.Sales_Organisation__c= opt.Sales_Organisation__c;
        qo.Distribution_Channel__c = opt.Distribution_Channel__c;
        qo.Division__c = opt.Division__c;
        qo.Plant_Code__c = opt.Plant_Code__c;
        qo.Sales_office__c = opt.Sales_office__c;
        qo.Sales_Group__c = opt.Sales_Group__c;
        qo.Sales_District__c = opt.Sales_District__c;
        qo.Inco_Terms__c =opt.Inco_Terms__c;
        qo.Inco_Remark__c = opt.Inco_Remark__c;
        
        qo.Order_Reason__c= opt.Order_Reason__c;
        qo.Exchange_Rate__c = opt.Exchange_Rate__c;
        qo.Total_Wt__c = opt.Total_Wt__c;
        qo.Shipping_Plant__c = opt.Shipping_Plant__c;
        qo.Route__c = opt.Route__c;
        qo.Material_Freight_Group__c = opt.Material_Freight_Group__c;
        qo.Over_Delivery_Tolerance__c =opt.Over_Delivery_Tolerance__c;
        qo.Under_Delivery_Tolerance__c = opt.Under_Delivery_Tolerance__c;
        qo.UnLimited_Tolerance__c = opt.UnLimited_Tolerance__c;
        
        qo.Net_Wt__c= opt.Net_Wt__c;
        qo.Gross_Wt__c = opt.Gross_Wt__c;
        qo.Status__c = opt.Status__c;
        qo.PO_No__c = opt.PO_No__c;
        qo.PO_Date__c = opt.PO_Date__c;
        qo.Valid_To__c = opt.Valid_To__c;
        qo.Valid_from__c =opt.Valid_from__c;
        qo.Required_Delivery_Date__c = opt.Required_Delivery_Date__c;
        
        qo.Delivery_Plant__c= opt.Delivery_Plant__c;
        qo.Price_Book__c = opt.Pricebook2Id;
        qo.Payment_Terms__c = opt.Payment_Terms__c;
        qo.Other_Payment_Terms__c = opt.Other_Payment_Terms__c;
        qo.Bill_to_Party__c = opt.Bill_to_Party__c;
        qo.Ship_to_Party__c = opt.Ship_to_Party__c;
        qo.Reason_for_Rejection__c = opt.Reason_for_Rejection__c;
        qo.SBU1__c=opt.SBU1__c;
        insert qo;
        return qo;
        
    }
    
    public void createQuoteProduct(Quote q, List<OpportunityLineItem> oplim) {
        
        List<QuoteLineItem> quoteprodlist = new List<QuoteLineItem>();
        system.debug('oplim'+oplim.size());
        for(OpportunityLineItem optl : oplim) {
            QuoteLineItem qp = new QuoteLineItem();
            qp.QuoteId = q.Id;
            qp.Product2Id = optl.Product2Id;
            qp.Display_Name__c = optl.Display_Name__c;
            qp.Quantity = optl.Quantity;
            qp.PricebookEntryId = optl.PricebookEntryId;
            qp.UnitPrice = optl.UnitPrice;
            qp.ServiceDate = optl.ServiceDate;
            qp.Discount = optl.Discount;
            qp.Description = optl.Description;
            qp.Batch_No__c = optl.Batch_No__c;
            qp.First_Date__c = optl.First_Date__c;
            qp.HSN_Code__c = optl.HSN_Code__c;
            qp.Item_Category__c = optl.Item_Category__c;
            qp.Item_Code_Temp__c = optl.Item_Code_Temp__c;
            qp.Item_Group_Temp__c = optl.Item_Group_Temp__c;
            qp.Item_HSN_Code__c = optl.Item_HSN_Code__c;
            qp.Item_Name_Temp__c = optl.Item_Name_Temp__c;
            qp.Item_No_Temp__c = optl.Item_No_Temp__c;
            qp.Item_Plant_Code__c = optl.Item_Plant_Code__c;
            qp.Plant_Code__c = optl.Plant_Code__c;
            qp.Product_Temp__c = optl.Product_Temp__c;
            qp.Sales_UOM__c = optl.Sales_UOM__c;
            qp.Enquiry_Line_Item__c = optl.id;
            qp.Material_Group_1_Temp__c=optl.Material_Group_1_Temp__c;
            qp.Cust_ETA__c = optl.Cust_ETA__c;
            qp.Container_type__c = optl.Container_type__c;
            qp.No_of_drums__c=optl.No_of_drums__c;
            qp.No_of_drums_Text__c = optl.No_of_drums_Text__c;
            qp.Pallet__c=optl.Pallet__c;
            
            quoteprodlist.add(qp);
        }
        insert quoteprodlist;
        
        for(QuoteLineItem qli: quoteprodlist ){
            maOppLine_QuoLi.put(qli.Enquiry_Line_Item__c,qli.id);
        system.debug('maOppLine_QuoLi==>'+maOppLine_QuoLi.size());
        }
        system.debug('maOppLine_QuoLi==>'+maOppLine_QuoLi);
    }
 
    
    public void createEnquiryCondition(Quote q, List<Enquiry_Condition__c> oplim) {
        
        List<Quote_Condition__c> Conditionlist = new List<Quote_Condition__c>();
        system.debug('oplim'+oplim.size());
        
        for(Enquiry_Condition__c optl : oplim) {
            Quote_Condition__c	 qc = new Quote_Condition__c	();
            qc.Quote__c = q.Id;
            qc.Name = optl.Name;
            qc.Amount__c = optl.Amount__c;
            qc.Calculation_Type__c	 = optl.Calculation_Type__c	;
            qc.Condition_Type__c = optl.Condition_Type__c;
            qc.Document_Amount__c = optl.Document_Amount__c;
            qc.Exchange_Rate__c = optl.Exchange_Rate__c;
            qc.From_Step_No__c = optl.From_Step_No__c;
            qc.Input__c = optl.Input__c;
            qc.Is_SubTotal_Column__c = optl.Is_SubTotal_Column__c;
            qc.Manual_Entry__c = optl.Manual_Entry__c;
            qc.PlusMinus__c = optl.PlusMinus__c;
            qc.Quantity__c = optl.Quantity__c;
            qc.Step_No__c = optl.Step_No__c;
            qc.To_Step_No__c = optl.To_Step_No__c;
            qc.Enquiry_Product__c = optl.Enquiry_Product__c;
            qc.CurrencyIsoCode= optl.CurrencyIsoCode ;
            system.debug('Enquiry_Condition__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c));
            system.debug('Enquiry_Condition__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.get(optl.Enquiry_Product__c));
            if(maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c)) {
                qc.Quote_Product__c = maOppLine_QuoLi.get(optl.Enquiry_Product__c);
            }
            Conditionlist.add(qc);
        }
        insert Conditionlist;
    }
    
    public void createEnquiryConditionLIW(Quote q, List<Enquiry_Condition_Type_Line_Item_wise__c> oplim) {
        
        List<Quote_Condition_Type_Line_Item_wise__c> EConditionLIWlist = new List<Quote_Condition_Type_Line_Item_wise__c>();
        system.debug('oplim'+oplim.size());
        for(Enquiry_Condition_Type_Line_Item_wise__c optl : oplim) {
            Quote_Condition_Type_Line_Item_wise__c	 qc = new Quote_Condition_Type_Line_Item_wise__c();
            qc.Enquiry_Product__c = optl.Enquiry_Product__c;
            qc.Name = optl.Name;
            qc.Amount__c = optl.Amount__c;
            qc.Calculation_Type__c	 = optl.Calculation_Type__c	;
            qc.Condition_Type__c = optl.Condition_Type__c;
            qc.From_Step_No__c = optl.From_Step_No__c;
            qc.PlusMinus__c = optl.PlusMinus__c;
            qc.Step_No__c = optl.Step_No__c;
            qc.To_Step_No__c = optl.To_Step_No__c;
            system.debug('Enquiry_Condition_Type_Line_Item_wise__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c));
            system.debug('Enquiry_Condition_Type_Line_Item_wise__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.get(optl.Enquiry_Product__c));
            if(maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c)) {
                qc.Quote_Product__c = maOppLine_QuoLi.get(optl.Enquiry_Product__c);
            }
            
            EConditionLIWlist.add(qc);
        }
        insert EConditionLIWlist;
    }
    
    public void createEnquiryScheduling(Quote q, List<Enquiry_Scheduling_Line_Item_wise__c> oplim) {
        
        List<Quote_Scheduling_Line_Item_wise__c> Schedulinglist = new List<Quote_Scheduling_Line_Item_wise__c>();
        system.debug('oplim'+oplim.size());
        for(Enquiry_Scheduling_Line_Item_wise__c optl : oplim) {
            Quote_Scheduling_Line_Item_wise__c	 qs = new Quote_Scheduling_Line_Item_wise__c	();
            qs.Enquiry_Product__c = optl.Enquiry_Product__c;
            qs.Delivery_Date__c = optl.Delivery_Date__c;
            qs.Confirmed_Quantity__c = optl.Confirmed_Quantity__c;
            qs.Order_Quantity__c = optl.Order_Quantity__c;
            system.debug('Enquiry_Scheduling_Line_Item_wise__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c));
            system.debug('Enquiry_Scheduling_Line_Item_wise__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.get(optl.Enquiry_Product__c));
            if(maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c)) {
                qs.Quote_Product__c = maOppLine_QuoLi.get(optl.Enquiry_Product__c);
            }
            
            Schedulinglist.add(qs);
        }
        insert Schedulinglist;
    }
    
    public void createDetailText(Quote q, List<Enquiry_Detail_Text__c> oplim) {
        
        List<Quote_Detail_Text__c> DetailTextlist = new List<Quote_Detail_Text__c>();
        system.debug('oplim'+oplim.size());
        for(Enquiry_Detail_Text__c optl : oplim) {
            Quote_Detail_Text__c qs = new Quote_Detail_Text__c	();
            qs.Enquiry_Product__c = optl.Enquiry_Product__c;
            qs.Document_upload__c = optl.Document_upload__c;
            qs.Srno__c = optl.Srno__c;
            qs.Text_Description__c = optl.Text_Description__c;
            qs.Text_Type__c = optl.Text_Type__c;
            qs.Quote__c = q.Id;
            system.debug('Enquiry_Detail_Text__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c));
            system.debug('Enquiry_Detail_Text__c MAPP(optl.Enquiry_Product__c)==>'+maOppLine_QuoLi.get(optl.Enquiry_Product__c));
            if(maOppLine_QuoLi.containsKey(optl.Enquiry_Product__c)) {
                qs.Quote_Product__c = maOppLine_QuoLi.get(optl.Enquiry_Product__c);
            }
            
            DetailTextlist.add(qs);
        }
        insert DetailTextlist;
    }
    
    public void createChecklist(Quote q, List<Enquiry_Checklist__c> oplim) {
        
        List<Quote_Checklist__c> EChecklist = new List<Quote_Checklist__c>();
        system.debug('oplim'+oplim.size());
        for(Enquiry_Checklist__c optl : oplim) {
            Quote_Checklist__c qs = new Quote_Checklist__c	();
            qs.Quote__c = q.Id;
            qs.Checklist_Master__c=optl.Checklist_Master__c;
            qs.Name = optl.Name;
            qs.Active__c = optl.Active__c;
            qs.Checked__c = optl.Checked__c;
            qs.Type__c = optl.Type__c;
            EChecklist.add(qs);
        }
        insert EChecklist;
    }
    
    public void createEHSIlist(Quote q, List<Enquiry_Header_Special_Instruction__c> oplim) {
        
        List<Quote_Header_Special_Instruction__c> EHSIlist = new List<Quote_Header_Special_Instruction__c>();
        system.debug('oplim'+oplim.size());
        for(Enquiry_Header_Special_Instruction__c optl : oplim) {
            Quote_Header_Special_Instruction__c qs = new Quote_Header_Special_Instruction__c	();
            qs.Quote__c = q.Id;
            qs.Instruction_Description__c = optl.Instruction_Description__c;
            qs.Instruction_Type__c = optl.Instruction_Type__c;
            EHSIlist.add(qs);
        }
        insert EHSIlist;
    }
    
    public void createEHTlist(Quote q, List<Enquiry_Header_Text__c> oplim) {
        
        List<Quote_Header_Text__c> EHTlist = new List<Quote_Header_Text__c>();
        system.debug('oplim'+oplim.size());
        for(Enquiry_Header_Text__c optl : oplim) {
            Quote_Header_Text__c qs = new Quote_Header_Text__c	();
            qs.Quote__c = q.Id;
            qs.Document_upload__c = optl.Document_upload__c;
            qs.Text_Description__c = optl.Text_Description__c;
            qs.Text_Type__c = optl.Text_Type__c;
            qs.Text_ID__c = optl.Text_ID__c;
            EHTlist.add(qs);
        }
        insert EHTlist;
    }
    
    public void createEHPFlist(Quote q, List<Enquiry_Header_Partner_Function__c> oplim) {
        
        List<Quote_Header_Partner_Function__c> EHPFlist = new List<Quote_Header_Partner_Function__c>();
        system.debug('oplim'+oplim.size());
        for(Enquiry_Header_Partner_Function__c optl : oplim) {
            Quote_Header_Partner_Function__c qs = new Quote_Header_Partner_Function__c	();
            qs.Name=optl.Name;
            qs.Quote__c = q.Id;
            qs.Partner_code__c = optl.Partner_code__c;
            qs.Partner_function__c = optl.Partner_function__c;
            EHPFlist.add(qs);
        }
        insert EHPFlist;
    }
    
        public PageReference CreateQuoteFromOppo() {
        
        List<Quote> quotes = [select Id from Quote where OpportunityId =: pid];
        system.debug('size-->'+quotes.size());
      /*  if(quotes.size() > 0){
            ApexPages.addMessage(new ApexPages.message(ApexPages.Severity.ERROR, 'Quote already exist, please clone the Quote.'));
            return null;
        } */
        
        opt = getOpportunity();
        
        
        
        List<OpportunityLineItem> oppProList = getOpportunityProduct();
        List<Enquiry_Condition__c> EConditonList = getEnquiryCondtion();
        List<Enquiry_Condition_Type_Line_Item_wise__c> EConditonLIWList = getEnquiryCondtionLIW();
        List<Enquiry_Scheduling_Line_Item_wise__c> EShedulingList = getEnquirySheduling();
        List<Enquiry_Detail_Text__c> DetailTextList = getDetailText();
        List<Enquiry_Checklist__c> EChecklist = getChecklist();
        List<Enquiry_Header_Special_Instruction__c> EHSIlist = getEHSIList();
        List<Enquiry_Header_Text__c> EHTlist = getEHTList();
        List<Enquiry_Header_Partner_Function__c> EHPFlist = getEHPFList();
            
        if(oppProList == null || oppProList.size() == 0) {
            ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'Please add Enquiry Product before creating the Quote.'));
            return null;
        }
        
        try {
            Quote qt = new Quote();
            if(string.isBlank(opt.Account.BillingStreet) && string.isBlank(opt.Account.BillingState) && string.isBlank(opt.Account.BillingCity) && string.isBlank(opt.Account.BillingCountry) && 
               string.isBlank(opt.Account.BillingCountryCode) && string.isBlank(opt.Account.BillingPostalCode) && string.isBlank(opt.Account.BillingStateCode)){
                ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'Please Fill Account Billing Address'));
               return null; 
               }else if(string.isBlank(opt.Contact_Name__c)){
                   ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'Please Fill Contact Name'));
               return null;
               }
               else if(opt.StageName!='Closed Won'){
                   ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'Before Creating Quote Please Closed the Enquiry..!!!'));
               return null;
               }else{
               qt = CreateQuoteController(); 
               createQuoteProduct(qt, oppProList);
               createEnquiryCondition(qt, EConditonList);
               createEnquiryConditionLIW(qt, EConditonLIWList);
               createEnquiryScheduling(qt, EShedulingList);
               createDetailText(qt, DetailTextList);
               createChecklist(qt, EChecklist);
               createEHSIlist(qt, EHSIlist);
               createEHTlist(qt, EHTlist);
               createEHPFlist(qt, EHPFlist);
                return new PageReference('/'+qt.Id);
            }
             
            //return new PageReference('/'+qt.Id);
            
        } catch(Exception e) {
            ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'Failed to Create Quote'));
            ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, e.getMessage()));
            return null;
        } 
    }
    
    
    
    class parentProductWrapper{
        public string Name {get;set;}
        public string Line_Item_Id {get;set;}
        public string UOM {get;set;}
        public string Product_Name {get;set;}
        public string Product_Description {get;set;}
        public decimal Ceiling_Total_Sales_Price {get;set;}
        public string Ceiling_Total_Sales_Pricestring {get;set;}
        public Integer Quantity {get;set;}
        public boolean Is_Tax{get;set;}
        public decimal totalValue {get;set;}
        public string totalValueString {get;set;}
    }
    
}