@IsTest
public class NewEnquiryController_Test {
     public static testMethod void test1() {
        
        UOM_Master__c um = new UOM_Master__c();
        um.Name = 'Test 1';
        um.UOM_Group_Description__c = 'Piece 12*51';
        //um.CurrencyIsoCode = 'INR-Indian Rupee';
        insert um;        
        
        Base_UOM_Master__c bu = new Base_UOM_Master__c();
        bu.Name = 'KG1ksd';
        bu.Base_Code__c = 'KG1ksd';
        insert bu;
        
         Conversion_factor_for_Sales__c MUG = new Conversion_factor_for_Sales__c();
        //MUG.Name = 'Test 1';
       // MUG.UOM_Master__c = um.id;
        MUG.Base_UOM__c = bu.id;
        MUG.Base_Qty__c = 10;
        MUG.Alt_Quantity__c = 10;
        MUG.Alt_UOM__c = bu.id; 
        insert MUG;       
        
        Item_Group_Master__c ig = new Item_Group_Master__c();
        ig.Name = 'FG-CPVC Pipes369';
        ig.Item_Group_Code__c = '11099';
        insert ig;
        
        Product2 im = new Product2();
        im.Name = 'ITM2sdfgsdf5456';
        im.ProductCode = '1';
        im.List_Price_MRP_Price__c = 220;
        im.UOM_Master__c = um.id;
        im.Item_Group__c = ig.id;
       // im.Pricing_UOM__c = bu.id;
        im.IsActive = True;
        im.Sales_UOM__c = bu.Id;
      //  im.Inventory_UOM_Name__c = bu.id;
        insert im;
        
        Product2 im2 = new Product2();
        im2.Name = 'ITM2sdfgsdf5456_test';
        im.ProductCode = '2';
        im2.List_Price_MRP_Price__c = 220;
        im2.UOM_Master__c = um.id;
        im2.Item_Group__c = ig.id;
      //  im2.Pricing_UOM__c = bu.id;
        im2.IsActive = True;
        im2.Sales_UOM__c = bu.Id;
     //   im2.Inventory_UOM_Name__c = bu.id;
        insert im2;
        
         Id PID = Test.getStandardPricebookId();
        PricebookEntry standardPrice = new PricebookEntry(
            Pricebook2Id = PID, Product2Id = im.Id,
            UnitPrice = 10000, IsActive = true);
        insert standardPrice;
        
        Pricebook2 pcb = new Pricebook2();
        pcb.Name = 'Standard Pricesadgasfsd Book';
       // pcb.Factor__c = 5 ;
        pcb.IsActive = true ;
        pcb.Description = 'test';
        // pcb.Customer__c = ac.id;
        
        insert pcb;
        
        Id PID2 = Test.getStandardPricebookId();
        PricebookEntry standardPrice2 = new PricebookEntry(
            Pricebook2Id = PID2, Product2Id = im2.Id,
            UnitPrice = 10000, IsActive = true);
        insert standardPrice2;
        
        Pricebook2 pcb2 = new Pricebook2();
        pcb2.Name = 'Standard Pricesadgasfsd Book Test';
      //  pcb2.Factor__c = 5 ;
        pcb2.IsActive = true ;
        pcb2.Description = 'test';
        // pcb2.Customer__c = ac.id;
        
        insert pcb2;
        
        PricebookEntry pbee = new PricebookEntry();
        pbee.Pricebook2Id = pcb.id;
        pbee.Pricing_UOM__c = bu.id;
        pbee.Product2Id = im.id;
        pbee.UnitPrice = im.List_Price_MRP_Price__c;
        pbee.Base_Price__c = 200;
        pbee.IsActive = TRUE;
        
        insert pbee; 
        
        PricebookEntry pbee2 = new PricebookEntry();
        pbee2.Pricebook2Id = pcb.id;
        pbee2.Pricing_UOM__c = bu.id;
        pbee2.Product2Id = im2.id;
        pbee2.UnitPrice = im2.List_Price_MRP_Price__c;
        pbee2.Base_Price__c = 200;
        pbee2.IsActive = TRUE;
        
        insert pbee2;  
         
        Distribution_Channel__c dc = new Distribution_Channel__c();
        dc.Name = 'Exports';
        dc.Distribution_Code__c = '10';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = 'Exports';
        dv.Division_Code__c = '22';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = 'Export';
        so.Sales_Org_Name__c = 'Export';
        Insert so;
        
        Plant_Code__c pc = new Plant_Code__c();
        pc.Name = 'Raj Petro Specialities Pvt.Ltd';
        pc.Plant_Code_Name__c = '2000';
        Insert pc;
        
        Sales_Area_and_Plant__c sap = new Sales_Area_and_Plant__c();
        sap.Distribution_Channel__c = dc.id;
        sap.Sales_Org_Code__c = so.id;
        sap.Plant_Code__c = pc.id;
        sap.Active__c = true;
        Insert sap; 
         
         
          
        
         Account ac = new Account();
        ac.Name = 'Test Account1';
        ac.Price_Book__c = pcb.id;
      //  ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
        ac.Country__c = 'IN';
        ac.Sales_District__c = '00006';
        ac.SAP_Customer_Code__c = '0005100254';
        ac.Sales_Organisation__c =so.id;
        ac.Distribution_Channel_L__c = dc.id;
        ac.Division_L__c = dv.Id;
        ac.Account_Group__c='ZSHP';
        insert ac;
         
         Account ac1 = new Account();
        ac1.Name = 'Test Account1';
        ac1.Price_Book__c = pcb.id;
      //  ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
       // ac1.Country__c = 'IN';
        ac1.Sales_District__c = '00006';
        ac1.SAP_Customer_Code__c = '0005100254';
        ac1.Sales_Organisation__c =so.id;
        ac1.Distribution_Channel_L__c = dc.id;
        ac1.Division_L__c = dv.Id;
        ac1.Account_Group__c='ZEXP';
        insert ac1; 
         
        Customer_Sales_Area_Line_Item__c cs = new Customer_Sales_Area_Line_Item__c();
        cs.Account__c = ac.id;
        cs.Distribution_Channel__c = dc.id;
        cs.Division__c = dv.id;
        cs.Sales_Organisation__c = so.id;
        insert cs;
        
        contact c = new contact();
        c.AccountId = ac.id;
      //  c.Primary__c = true;
        c.LastName = 'test';
        //c.Name = 'test Contact';
        insert c;
        
        Address_Information__c ai = new Address_Information__c();
        ai.name ='VERUS OIL LLC';
        ai.Address_Type__c = 'RE';
        ai.Country__c = 'IN';
        ai.Partner_SAP_Code__c = '0005100254';
        ai.Account__c = ac.id;
        insert ai;
         
        Address_Information__c ai1 = new Address_Information__c();
        ai1.name ='VERUS OIL LLC';
        ai1.Address_Type__c = 'AG';
        ai1.Country__c = 'IN';
        ai1.Partner_SAP_Code__c = '0005100254';
        ai1.Account__c = ac.id;
        insert ai1; 
         
        Address_Information__c ai2 = new Address_Information__c();
        ai2.name ='VERUS OIL LLC';
        ai2.Address_Type__c = 'SH';
        ai2.Country__c = 'IN';
        ai2.Partner_SAP_Code__c = '0005100254';
        ai2.Account__c = ac.id;
        insert ai2;  
         
        Address_Information__c ai3 = new Address_Information__c();
        ai3.name ='VERUS OIL LLC';
        ai3.Address_Type__c = 'BP';
        ai3.Country__c = 'IN';
        ai3.Partner_SAP_Code__c = '0005100254';
        ai3.Account__c = ac.id;
        insert ai3;   
        
        Opportunity Op = new Opportunity();
        Op.Pricebook2Id = pcb.id;
        Op.Name = 'Test OPp';
        Op.CloseDate = System.today()+ 1;
        Op.StageName = 'New';
        Op.ContactId = c.id;
        Op.AccountId = ac.id;
        op.Port_of_Destination__c = 'Dubai';
        op.Bill_to_Party__c = ai3.id; 
        insert Op;
        
        
        
        OpportunityLineItem Oltm = new OpportunityLineItem();
        Oltm.OpportunityId = Op.id;
        Oltm.Sales_UOM__c = bu.id;
        //Oltm.Tax_Code__c = tc.id;
        Oltm.Discount = 10;
        Oltm.Product2Id = im.id;
        //Oltm.PricebookEntryId = standardPrice.id;
        Oltm.PricebookEntryId = pbee.id;
        Oltm.Quantity = 5;
        Oltm.TotalPrice = 2000;
        insert Oltm;
         
        SBU__c sb = new SBU__c();
        sb.Distribution_Channel__c = Op.Distribution_Channel__c;
        sb.Division__c =Op.Division__c;
        sb.Sales_Organizations__c = Op.Sales_Organisation__c;
        sb.SBU_Code__c = 'AA';
        Insert sb;
        
       Quote qo = new Quote();
        //qo.Account_Name__c = ac.id;
        qo.Name = 'Sample Quote';
        qo.OpportunityId = Op.id;
        qo.Pricebook2Id = pcb.id; 
       // qo.Account = ac.id;
        qo.ContactId = c.id;
       // qo.Status ='';
        insert qo;
        
        QuoteLineItem qline = new QuoteLineItem();
        qline.QuoteId = qo.id;
        qline.PricebookEntryId = pbee.id;
        qline.Product2Id = im.id;
        qline.UnitPrice = 200;
        qline.Quantity = 5;
        qline.Sales_UOM__c = Oltm.Sales_UOM__c;
        qline.OpportunityLineItemId = Oltm.id;
        insert qline; 
         
       Quote_Header_Partner_Function__c qhpf = new Quote_Header_Partner_Function__c();
       qhpf.Name = 'COMMERCIAL BANK OF DUBAI';
       qhpf.Quote__c =qo.id;
       insert qhpf;
        
        Opportunity Oppx = new Opportunity();
        Oppx.id = qo.OpportunityId;
        
        update Oppx;   
        
        Proforma_Invoice__c pi= new Proforma_Invoice__c();
        pi.Name = 'Test Pi 01';
        pi.Quote__c = qo.id;
        Insert pi;
        
        Proforma_Invoice_Line_Item__c pili = new Proforma_Invoice_Line_Item__c();
        pili.Proforma_Invoice__c = pi.id;
        pili.Item_Master__c = qline.Product2Id;
        pili.Sales_Price__c = qline.UnitPrice;
        pili.Qty__c = qline.Quantity;
        pili.Sales_UOM__c = qline.Sales_UOM__c;
        pili.Quote_Line_Item__c = qline.id;
        pili.Total_Value2__c = 1000;
        insert pili; 
         
       Proforma_Invoice_Header_Partner_Function__c pihpf = new Proforma_Invoice_Header_Partner_Function__c();
       pihpf.Name = 'COMMERCIAL BANK OF DUBAI';
       pihpf.Proforma_Invoice__c =pi.id;
       insert pihpf;
         
       Id stExam = Schema.SObjectType.Order.getRecordTypeInfosByName().get('Export').getRecordTypeId();

        Order od =  new Order();
        od.RecordtypeId= stExam; 
        od.AccountId = ac.id;
        od.Pricebook2Id = pcb.id;
        od.Status = 'Draft';
        od.EffectiveDate = system.today();
        od.Inco_Terms__c = 'AIR';
        od.Payment_Terms__c = 'Z001'; 
        insert od;
        
        OrderItem oi = new OrderItem();
        oi.OrderId = od.id;
        oi.PricebookEntryId = pbee.id;
        oi.Product2Id = im.id;
        oi.UnitPrice = 200;
        oi.Quantity = 5;
        oi.Sales_UOM__c = Oltm.Sales_UOM__c;
        Insert oi;
        
       Currency_Exchange_Rate_Master__c cexe = new Currency_Exchange_Rate_Master__c();
       cexe.Name = 'USD';
       cexe.CurrencyIsoCode = 'USD';
       cexe.Rate__c = '82.77000';
       insert cexe;
         
        
       String obj = 'Order';
       String obj1 = 'Inco_Terms__c';
       String obj2 = 'Payment_Terms__c';
       String ObjectName ='Quote_Header_Partner_Function__c';
       string pranetObjectName = 'Quote__c';
       String parentRecId ='qo.id';
       String ObjectName1 ='Proforma_Invoice_Header_Partner_Function__c';
       string pranetObjectName1 = 'Proforma_Invoice__c';
       String parentRecId1 ='pi.id';
         
       /* Approval.ProcessSubmitRequest app = new Approval.ProcessSubmitRequest();
         app.setObjectId(od.Id);
         Approval.ProcessResult result = Approval.process(app); */
         
         List<ProcessInstanceWorkitem> workItems = [
             SELECT Id, ProcessInstanceId 
             FROM ProcessInstanceWorkitem 
             WHERE ProcessInstance.TargetObjectId = :od.Id 
         ]; 
         
        NewEnquiryController nec = new NewEnquiryController();
        NewEnquiryController.getRecordTypeName(od.id);
        NewEnquiryController.getEnquiryCount();
        NewEnquiryController.getSalesOrganization();
        NewEnquiryController.getDistributionChannel();
        NewEnquiryController.getDivision();
        NewEnquiryController.getShipToParty(ac.id);
        NewEnquiryController.getBillToParty(ac.id);
        NewEnquiryController.getAddressInfo(ac.id);
        NewEnquiryController.getAddressInfo_v1(ac.id);
      //   try{
        NewEnquiryController.createPartnerFunction(ac.id,op.id);
      //   }Catch(Exception e){}
        NewEnquiryController.getDefaultSalesAreaPlant(so.id,dc.id);
        NewEnquiryController.getShipToAccount(so.id,dc.id,dv.id,cs.Account__r.Country__c,cs.Account__r.Sales_District__c);
        NewEnquiryController.getShipToAccount(so.id,dc.id,dv.id,'',ac.Sales_District__c);
        NewEnquiryController.getShipToAccount(so.id,dc.id,dv.id,ac.Country__c,'');
        NewEnquiryController.getShipToAccount(so.id,dc.id,dv.id,'','');
        NewEnquiryController.getSearchShipToAccount(ac.id);
        NewEnquiryController.getAccount(so.id,dc.id,dv.id,ac1.Country__c,ac.Sales_District__c,ai.Partner_SAP_Code__c,ac1.Id);
        NewEnquiryController.getAccount(so.id,dc.id,dv.id,ac1.Country__c,ac.Sales_District__c,'',ac1.Id);
        NewEnquiryController.getConversionRate('USD');
        NewEnquiryController.getConversionRate_frommaster(cexe.name);
        NewEnquiryController.getAccountBySapCode(ac.SAP_Customer_Code__c);
        NewEnquiryController.getQuoteData(qo.id);
        NewEnquiryController.getProfData(pi.id);
        NewEnquiryController.getPaymentTermsPicklistValues(obj,obj2);
        NewEnquiryController.getIncoTermsPicklistValues(obj,obj1);
        NewEnquiryController.getPicklistValues(obj,obj1);
        NewEnquiryController.getSObjectTypeFromObjectName(obj);
        NewEnquiryController.getRelatedList(ObjectName,pranetObjectName,parentRecId);
        NewEnquiryController.getRelatedList(ObjectName1,pranetObjectName1,parentRecId1);
        NewEnquiryController.GetPicklistFieldValues(obj,obj2);
       // NewEnquiryController.getOrderDetails(workItems[0].id);
       
    }

}