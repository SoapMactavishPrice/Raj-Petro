@IsTest
public class NotificationTrigger_Test {
    public static testmethod void test1(){
        Test.startTest();
        
        User u = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id,
            LastName = 'last',
            Email = 'puser000@amamama.com',
            Username = 'puser000@amamama.com' + System.currentTimeMillis(),
            CompanyName = 'TEST',
            Title = 'title',
            Alias = 'alias',
            TimeZoneSidKey = 'America/Los_Angeles',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            SAP_User_Id__c = '01005018'    
        );
        Insert u;
        
        UOM_Master__c um = new UOM_Master__c();
        um.Name = 'Test 1';
        um.UOM_Group_Description__c = 'Piece 12*51';
        //um.CurrencyIsoCode = 'INR-Indian Rupee';
        insert um;        
        
        Base_UOM_Master__c bu = new Base_UOM_Master__c();
        bu.Name = 'NOS';
        bu.Base_Code__c = 'NOS';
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
        im.ProductCode = '400013447';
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
        im.ProductCode = '400013447';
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
        pcb.Name = 'Raj Petro Domestic Price Book';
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
        pcb2.Name = 'Raj Petro Domestic Price Book 2';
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
        dc.Distribution_Code__c = '90';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = '90';
        dv.Division_Code__c = '90';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = '2000';
        so.Sales_Org_Name__c = '2000';
        Insert so;
        
        Plant_Code__c pc = new Plant_Code__c();
        pc.Name = 'Raj Petro Specialities Pvt.Ltd';
        pc.Plant_Code_Name__c = '1000';
        Insert pc;
        
        Sales_Area_and_Plant__c sap = new Sales_Area_and_Plant__c();
        sap.Distribution_Channel__c = dc.id;
        sap.Sales_Org_Code__c = so.id;
        sap.Plant_Code__c = pc.id;
        sap.Active__c = true;
        Insert sap; 
        
        SBU__c sbu = new SBU__c();
        sbu.Sales_Organizations__c = so.Id;
        sbu.Distribution_Channel__c = dc.Id;
        sbu.Division__c = dv.id;
        sbu.SBU_Code__c = 'AA';
        Insert sbu;
        
        
        Account ac = new Account();
        ac.Name = 'Test Account1';
        ac.Price_Book__c = pcb.id;
        //  ac.State_Code__c = 'MUM12';
        //  ac.Active__c= true;
        ac.Country__c = 'IN';
        ac.Sales_District__c = '00006';
        ac.SAP_Customer_Code__c = '0005006504';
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
        ac1.SAP_Customer_Code__c = '0005006504';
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
        c.Is_Prmary__c=true;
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
        od.CurrencyIsoCode ='INR';
        od.RecordtypeId= stExam; 
        od.AccountId = ac.id;
        od.Pricebook2Id = pcb.id;
        od.Status = 'Draft';
        od.EffectiveDate = system.today();
        od.Inco_Terms__c = 'AIR';
        od.Payment_Terms__c = 'Z001';
        od.Sales_Executive__c = u.id;
        insert od;
        
        OrderItem oi = new OrderItem();
        oi.OrderId = od.id;
        oi.PricebookEntryId = pbee.id;
        oi.Product2Id = im.id;
        oi.UnitPrice = 200;
        oi.Quantity = 5;
        oi.Sales_UOM__c = Oltm.Sales_UOM__c;
        oi.Plant_Code__c = pc.id;
        oi.SAP_Line_No__c = 10;
        Insert oi;
        oi.First_Date__c = system.today();
        oi.Planning_Ready_by_Date__c = system.today();
      //  oi.Logistics_Vehicle_Placement_Date__c = system.today();
       oi.Planning_RM_Confirmation__c = 'No';
        Update oi;
        
        Order_Header_Partner_Function__c ohpf = new Order_Header_Partner_Function__c();
        ohpf.Order__c = od.id;
        ohpf.Order_Product__c = oi.id;
        ohpf.Partner_code__c = '0005100254';
        ohpf.Partner_function__c = '0005100254';
        Insert ohpf;
        
        Order_Header_Text__c oht = new Order_Header_Text__c();
        oht.Order__c = od.id;
        oht.Text_ID__c = 'Z005';
        insert oht;
        
        Currency_Exchange_Rate_Master__c cexe = new Currency_Exchange_Rate_Master__c();
        cexe.Name = 'USD';
        cexe.CurrencyIsoCode = 'USD';
        cexe.Rate__c = '82.77000';
        insert cexe;
        
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
        
        req.requestURI = '/services/apexrest/SaleOrder/';
        
        string js4 = '{"SFDC_ID":"'+od.id+'","DEL_STATUS":"Not delivered","DOC_NUM":"0013003965","CUSTOMER_NO":"'+ac.SAP_Customer_Code__c+'","SHIP_TO_PARTY":"0005006504","BILL_TO_PARTY":"0005006504","ORDER_DATE":"2024-05-28","CREATED_BY":"RPSDEVL2","CUSTOMER_GROUP":"06","SALES_DISTRICT":"00006","COUNTRY":"IN","SALES_EXECUTIVE":"'+u.SAP_User_Id__c+'","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","SALES_DOC_TYPE":"ZDCO","CUST_PURC_NO":"Test push 189","PMNTRMS":"Z007","INCOTERMS1":"ZTP","INCOTERMS2":"To pay","ORD_REASON":"001","SALES_OFF":"9008","SALES_GRP":"100","PO_DATE":"2024-05-28","VALID_FROM":"","VALID_TO":"","DOCUMENT_CURRENCY":"INR","EXCHG_RATE":1.00000,"PKT_TYPE":"","PALLET":"","REQD_DEL_DATE":"2024-05-28","CUST_BANK":"","PLANT_BANK":"","VARIABLE_PRICE":"","DELIVERY_BLOCK":"Mumbai","BILLING_BLOCK":"","PARTNERLIST":[{"PARTNER_NAME":"Wheels India Ltd-Wardha","PARTNER_FUNCTION":"Sold-to party","PARTNER_CODE":"0005006504"},{"PARTNER_NAME":"Wheels India Ltd-Wardha","PARTNER_FUNCTION":"Bill-to party","PARTNER_CODE":"0005006504"},{"PARTNER_NAME":"Wheels India Ltd-Wardha","PARTNER_FUNCTION":"Payer","PARTNER_CODE":"0005006504"},{"PARTNER_NAME":"Wheels India Ltd-Wardha","PARTNER_FUNCTION":"Ship-to party","PARTNER_CODE":"0005006504"},{"PARTNER_NAME":"RatneshKumar Lal","PARTNER_FUNCTION":"Country Head","PARTNER_CODE":"01002020"},{"PARTNER_NAME":"MohammedSayeed Ansari","PARTNER_FUNCTION":"Sales Manager","PARTNER_CODE":"01003020"},{"PARTNER_NAME":"SwapnilC.Mane","PARTNER_FUNCTION":"Customer Executive","PARTNER_CODE":"01003077"}],"HEADERTEXT":[{"TEXT_ID":"Z005","LANGU":"EN","TEXT_LINE":"test 01"}],"CHECK_LIST":[{"ZTYPE":"C","ZNUMBER":"01","ZCHK_LIST":"LEGALISATION REQUIRED"},{"ZTYPE":"C","ZNUMBER":"02","ZCHK_LIST":"ATTESTATION REQUIRED"},{"ZTYPE":"L","ZNUMBER":"01","ZCHK_LIST":"PALLETIZED CARGO"},{"ZTYPE":"L","ZNUMBER":"04","ZCHK_LIST":"SHIPMENT BY SEA"},{"ZTYPE":"L","ZNUMBER":"07","ZCHK_LIST":"CUSTOMER BRANDED DRUM"},{"ZTYPE":"L","ZNUMBER":"13","ZCHK_LIST":"SASO INSPECTION"},{"ZTYPE":"Q","ZNUMBER":"01","ZCHK_LIST":"AS PER OUR SPECIFICATION"},{"ZTYPE":"Q","ZNUMBER":"02","ZCHK_LIST":"AS PER LAST SUPPLY"},{"ZTYPE":"Q","ZNUMBER":"04","ZCHK_LIST":"INSPECTION REQUIRED"}],"ITEMS":[{"SFDC_LINE_ITEM_ID":"'+oi.id+'","DOC_NUM":"0013003965","FREE_ITEM":0,"ITEM_NUM":10,"MATERIAL":"400013447","CUSTOMER_MATERIAL_NUMBER":"ABC","FIRST_DATE":"2024-05-28","SCHEDULE_DATE":"2024-06-13","PLANT":"Raj Petro Specialities Pvt.Ltd","STORAGE_LOC":"","UOM":"NOS","WBS_ELEM":"","CUST_PURC_NO":"Test push 189","PRICE":150.000000000,"NET_VALUE":7500.00,"UNLMT_TOL":"","CUST_ETD":"2024-05-20","SHIP_POINT":"1000","ROUTE":"Y00374","ROUTE_LABEL_NAME":"Manali TO Ambarnath","BILLING_BLOCK":"","MAT_FRT_GRP":"","OVER_DEL_TOL":0,"UNDER_DEL_TOL":0,"GROSS_WT":2500.000,"NET_WT":2000.000,"REASON_REJ":"","ITM_DESC":"KYROS LUBRITEK AP00","QTY":50.000,"ITEM_CATEG":"ZDCO","PRICE_LIST":"","SALES_UOM":"NOS","ITEM_TEXT":[],"ITEM_CONDITION":[{"SFDC_LINE_ITEM_ID":"'+oi.id+'","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Institutional Price","COND_TYPE":"ZINP","COND_VALUE":7500.00,"STEP_NUM":30,"COND_CURRENCY":"INR","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150.00},{"SFDC_LINE_ITEM_ID":"802F4000001YQSSIA4","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"GST Taxable Amount","COND_TYPE":"ZTXV","COND_VALUE":7500.00,"STEP_NUM":160,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":100.00},{"SFDC_LINE_ITEM_ID":"802F4000001YQSSIA4","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"In: Integrated GST","COND_TYPE":"JOIG","COND_VALUE":1350.00,"STEP_NUM":200,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":18.00},{"SFDC_LINE_ITEM_ID":"802F4000001YQSSIA4","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"IN: TCS Base","COND_TYPE":"JTCB","COND_VALUE":8850.00,"STEP_NUM":211,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":100.00},{"SFDC_LINE_ITEM_ID":"802F4000001YQSSIA4","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"IN:206C Others","COND_TYPE":"JTC2","COND_VALUE":0,"STEP_NUM":213,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YQSSIA4","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"IN:206C Others","COND_TYPE":"","COND_VALUE":8850.00,"STEP_NUM":215,"COND_CURRENCY":"INR","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":177.00},{"SFDC_LINE_ITEM_ID":"802F4000001YQSSIA4","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Rounding Off","COND_TYPE":"DIFF","COND_VALUE":0,"STEP_NUM":250,"COND_CURRENCY":"INR","COND_UNIT":"","CAL_TYPE":"Fixed","RATE":0}],"SCHED_LINES":[{"SF_SCHDULELINEID":"","ITEM_NO":10,"DELIVERY_DATE":"2024-05-28","ORD_QTY":50.000,"CONF_QTY":50.000}]}],"MESSAGE":"","USER_ID":"","CREATED_ON":"","MODIFY_ON":"","L2":""}';      
        
        
        req.requestBody = Blob.valueof(js4);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
        
        SaleOrder.createPartnerFunction(ac.id,od.Id);
        SaleOrder.doPost();
        Test.stopTest();     
    }
    
}