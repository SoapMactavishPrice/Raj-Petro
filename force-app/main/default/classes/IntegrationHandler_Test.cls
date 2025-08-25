@IsTest 
public class IntegrationHandler_Test {
    public static testMethod void test1() {
        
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
        dc.Name = 'Domestic';
        dc.Distribution_Code__c = '90';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = '90';
        dv.Division_Code__c = '90';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = '1000';
        so.Sales_Org_Name__c = '1000';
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
         
        Sales_area_Document_Type__c sad = new Sales_area_Document_Type__c();
        sad.All_Dispatch_Location__c = true;
        sad.Sales_Organizations_Code__c = so.id;
        sad.Distribution_Channel_Name__c = dc.id;
        sad.Division_Name__c = dv.id;
        sad.Dispatch_location__c = pc.id;
        sad.All_Division__c = true;
        Insert sad;
        
        Sales_area_Document_Type__c sad1 = new Sales_area_Document_Type__c();
        sad1.All_Dispatch_Location__c = true;
        sad1.Sales_Organizations_Code__c = so.id;
      //  sad1.Distribution_Channel_Name__c = dc.id;
        sad1.Division_Name__c = dv.id;
        sad1.Dispatch_location__c = pc.id;
        sad1.All_Division__c = true;
        Insert sad1;
          
        
         Account ac = new Account();
        ac.Name = 'Test Account1';
        ac.Price_Book__c = pcb.id;
      //  ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
        ac.Country__c = 'IN';
        ac.Sales_District__c = '00006';
        ac.Plant_Code__c = pc.id;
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
        
        Order od =  new Order();
        od.AccountId = ac.id;
        od.Pricebook2Id = pcb.id;
        od.Status = 'Draft';
        od.EffectiveDate = system.today();
        od.PoNumber = '123';
        od.PoDate = system.today();
        od.Reqd_Del_Date__c = system.today();
        od.SAP_Doc_no__c = '001312148';
        insert od;
        od.Level_2__c = true;
        Update od;
        od.Level_3__c = true;
        Update od;        
        String soid = od.id;
        
        
         Order od1 =  new Order();
        od1.AccountId = ac.id;
        od1.Pricebook2Id = pcb.id;
        od1.Status = 'Draft';
        od1.EffectiveDate = system.today();
        od1.PoNumber = '123';
        od1.PoDate = system.today();
        od1.SAP_Doc_no__c = '001312148';
        insert od1;
        
        Order od2=  new Order();
        od2.AccountId = ac.id;
        od2.Pricebook2Id = pcb.id;
        od2.Status = 'Draft';
        od2.EffectiveDate = system.today();
        od2.PoNumber = '123';
        od2.PoDate = system.today();
        od.Reqd_Del_Date__c = system.today();
        insert od2;
        
        
        OrderItem oi = new OrderItem();
        oi.OrderId = od.id;
        oi.PricebookEntryId = pbee.id;
        oi.Product2Id = im.id;
        oi.UnitPrice = 200;
        oi.Quantity = 5;
        oi.Sales_UOM__c = Oltm.Sales_UOM__c;
     //   oi.Plant_Code__c = pc.id;
        oi.SAP_Line_No__c = 10;
        Insert oi;
        
        API_log__c ap = new API_log__c();
       // ap.Name = 'Test';
        ap.Order__c = od.id;
        Insert ap;
        
        Order_Condition__c oc = new Order_Condition__c();
        oc.Name = 'Test';
        oc.Order__c = od.id;
        oc.Order_Product__c = oi.id;
        Insert oc;
        
        Order_Header_Text__c oh = new Order_Header_Text__c();
        oh.Order__c = od.id;
        oh.Text_ID__c = 'Z001';
        Insert oh;
        
        Order_Checklist__c ock = new Order_Checklist__c();
        ock.Checked__c = true;
        ock.Order__c = od.id;
        ock.Name = 'test';
        Insert ock;
        
        Order_Scheduling_Line_Item_wise__c osli = new Order_Scheduling_Line_Item_wise__c();
        osli.Order__c = od.Id;
        osli.Order_Product__c = oi.Id;
        Insert osli;
        
        String companyCode = '1234';
        String customer_code = '1234';
        String invoice_numbers = '1234';
        String fromDate = '';
        String toDate = '';
        List<String> trackingIds = new List<String>();
        Set<String> soids = new Set<String>();
        soids.add(od.Id);
        
        
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new HttpMockFactory());
       /* String apiKey = 'ODg3OTc4MzYxMCM0MjkxMjc3';
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setHeader('content-type', 'application/json');
        req.setHeader('Authorization', 'OAuth ' + UserInfo.getSessionId());
        req.setEndpoint('http://13.201.205.110:8000/sap/bc/abap/ZSFDC_SO_CHANGE/SOC/?sap-client=999');
      //  req.setBody('{"SFDC_ID":"801F4000001WUQpIAO","DOC_NUM":"0055000630","CUSTOMER_NO":"0005100003","SHIP_TO_PARTY":"0005100003","BILL_TO_PARTY":"0005100003","ORDER_DATE":"2024-05-09","CREATED_BY":"RPSDEVL2","CUSTOMER_GROUP":"09","SALES_DISTRICT":"00005","COUNTRY":"SA","SALES_EXECUTIVE":"01003077","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","SALES_DOC_TYPE":"ZEXO","CUST_PURC_NO":"PO 05","PMNTRMS":"Z031","INCOTERMS1":"CFR","INCOTERMS2":"Inclusive","ORD_REASON":"Z05","SALES_OFF":"2000","SALES_GRP":"100","PO_DATE":"2024-05-08","VALID_FROM":"----","VALID_TO":"----","DOCUMENT_CURRENCY":"USD","EXCHG_RATE":83.33333,"REQD_DEL_DATE":"2024-05-30","PORT_DICRG":"","PORT_DESTN":"maxcio","PKT_TYPE":"","PALLET":"NO","CUST_BANK":"","PLANT_BANK":"","DOC_SENT":"","VARIABLE_PRICE":"","PARTNERLIST":[{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Sold-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Bill-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Payer","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Ship-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Co. Ltd","PARTNER_FUNCTION":"Commission Agent-1","PARTNER_CODE":"0003001274"},{"PARTNER_NAME":"Venkat Rathan KumarB","PARTNER_FUNCTION":"Regional Manager","PARTNER_CODE":"01002144"},{"PARTNER_NAME":"NagalakshmiV","PARTNER_FUNCTION":"Sr. Sales Executive","PARTNER_CODE":"01002138"},{"PARTNER_NAME":"SwapnilC.Mane","PARTNER_FUNCTION":"Customer Executive","PARTNER_CODE":"01003077"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Port Customer","PARTNER_CODE":"0005100003"}],"HEADERTEXT":[{"TEXT_ID":"Z021","LANGU":"EN","TEXT_LINE":"handle with care"},{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"By RP"}],"CHECK_LIST":[],"ITEMS":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","DOC_NUM":"0055000630","FREE_ITEM":0,"ITEM_NUM":10,"MATERIAL":"000000000400013442","CUSTOMER_MATERIAL_NUMBER":"ABC","STORAGE_LOC":"","PLANT":"2000","UOM":"NOS","WBS_ELEM":"","CUST_PURC_NO":"PO 05","PRICE":150000.000000000,"UNLMT_TOL":"f","SHIP_POINT":"2000","ROUTE":"S00029","MAT_FRT_GRP":"","OVER_DEL_TOL":0,"UNDER_DEL_TOL":0,"GROSS_WT":100.000,"NET_WT":80.000,"REASON_REJ":"","ITM_DESC":"KYROS WAYLUBE 220-20G210LT MS BLl","QTY":20.000,"ITEM_CATEG":"ZEXO","PRICE_LIST":"02","SALES_UOM":"NOS","ITEM_TEXT":[{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"123"}],"ITEM_CONDITION":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RGIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Selling Pric Inc MOM","COND_TYPE":"ZSPM","COND_VALUE":3000000.00,"STEP_NUM":10,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RHIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"MOM","COND_TYPE":"ZVOF","COND_VALUE":0,"STEP_NUM":20,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RIIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":40,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RJIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Freight","COND_TYPE":"ZFIN","COND_VALUE":-200000.00,"STEP_NUM":50,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RKIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Insurance","COND_TYPE":"ZINS","COND_VALUE":-100000.00,"STEP_NUM":60,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RLIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":70,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RMIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Palletization Cost","COND_TYPE":"ZPLC","COND_VALUE":0,"STEP_NUM":80,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RNIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"legalization Value","COND_TYPE":"ZLEV","COND_VALUE":0,"STEP_NUM":90,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2ROIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-1","COND_TYPE":"ZCM2","COND_VALUE":-100000.00,"STEP_NUM":100,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RPIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-2","COND_TYPE":"ZCM3","COND_VALUE":0,"STEP_NUM":110,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RQIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Special Pack Charges","COND_TYPE":"ZSPC","COND_VALUE":0,"STEP_NUM":120,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RRIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Pack Charges","COND_TYPE":"ZLPC","COND_VALUE":0,"STEP_NUM":130,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Charges","COND_TYPE":"ZCHA","COND_VALUE":0,"STEP_NUM":140,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Miscelleneous Charge","COND_TYPE":"ZMIS","COND_VALUE":-200000.00,"STEP_NUM":150,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RTIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":2700000.00,"STEP_NUM":160,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":135000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Local Transport","COND_TYPE":"ZLTP","COND_VALUE":0,"STEP_NUM":180,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Fobbing/Customs chrg","COND_TYPE":"ZFCC","COND_VALUE":0,"STEP_NUM":190,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":0,"STEP_NUM":210,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":253,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"GST Taxable Amount","COND_TYPE":"ZTXV","COND_VALUE":3000000.00,"STEP_NUM":260,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":275,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Internal price","COND_TYPE":"VPRS","COND_VALUE":1125.00,"STEP_NUM":290,"COND_CURRENCY":"INR","COND_UNIT":"L","CAL_TYPE":"Quantity","RATE":45.00}],"SCHED_LINES":[{"SF_SCHDULELINEID":"","ITEM_NO":10,"DELIVERY_DATE":"2024-05-30","ORD_QTY":20.000,"CONF_QTY":20.000}]}],"MESSAGE":"","USER_ID":"","CREATED_ON":"","MODIFY_ON":"","L2":""}');
         req.setBody('[{ "SFDC_ID": "801H2000001dJeQ", "SALE_ORDER_NO": "001312148", "MSG_TYPE": "SUCCESS", "MESSAGE": "sales order number 0013003556 updated successfully" }]');

        Http http = new Http();
        HTTPResponse res = http.send(req);
        String respond = res.getBody();*/
        
        Test.stopTest();
        
        IntegrationHandler ih = new IntegrationHandler();
        IntegrationHandler.APIcalloutSalesOrder(od.id);
        IntegrationHandler.APIcalloutSalesOrder(od2.id);
        IntegrationHandler.APIcalloutSalesOrder(od1.id);
        IntegrationHandler.APIcalloutSalesOrder_v1(soids);
        IntegrationHandler.APIcalloutCreditStatus(customer_code,soid,soid);
        try{
        IntegrationHandler.APICalloutOutstandingReport(ac.id,companyCode,customer_code,fromDate,toDate);
        }Catch(exception e){}
         try{
        IntegrationHandler.APICalloutCreditControl(ac.id,od.Id,companyCode,customer_code,fromDate,toDate);
        }Catch(exception e){}
         try{
        IntegrationHandler.APICalloutCustomerAgeingReport(ac.id,od.Id,companyCode,customer_code,fromDate,toDate);
        }Catch(exception e){}
        IntegrationHandler.APIcalloutCreditLimitExposure_v1(od.id);
        IntegrationHandler.APIcalloutCreditLimitExposure(od.id);
        IntegrationHandler.getL3Status(od.id);
        IntegrationHandler.APICalloutGetInvoices(od.id);
        try{
        IntegrationHandler.getVIMLiveTrackingLink(customer_code,invoice_numbers);
        }Catch(Exception e){}
        try{
        IntegrationHandler.getInvoiceTrackingLinksExport(od.id,trackingIds);
        }Catch(Exception e){}
        
    }
    public static testMethod void test2() {
        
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
        dc.Name = 'Domestic';
        dc.Distribution_Code__c = '90';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = '90';
        dv.Division_Code__c = '90';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = '1000';
        so.Sales_Org_Name__c = '1000';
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
         
        Sales_area_Document_Type__c sad = new Sales_area_Document_Type__c();
        sad.All_Dispatch_Location__c = true;
        sad.Sales_Organizations_Code__c = so.id;
        sad.Distribution_Channel_Name__c = dc.id;
        sad.Division_Name__c = dv.id;
        sad.Dispatch_location__c = pc.id;
        sad.All_Division__c = true;
        Insert sad;
        
        Sales_area_Document_Type__c sad1 = new Sales_area_Document_Type__c();
        sad1.All_Dispatch_Location__c = true;
        sad1.Sales_Organizations_Code__c = so.id;
      //  sad1.Distribution_Channel_Name__c = dc.id;
        sad1.Division_Name__c = dv.id;
        sad1.Dispatch_location__c = pc.id;
        sad1.All_Division__c = true;
        Insert sad1;
          
        
         Account ac = new Account();
        ac.Name = 'Test Account1';
        ac.Price_Book__c = pcb.id;
      //  ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
        ac.Country__c = 'IN';
        ac.Sales_District__c = '00006';
        ac.Plant_Code__c = pc.id;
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
        
        Order od2=  new Order();
        od2.AccountId = ac.id;
        od2.Pricebook2Id = pcb.id;
        od2.Status = 'Draft';
        od2.EffectiveDate = system.today();
        od2.PoNumber = '123';
        od2.PoDate = system.today();
        od2.Reqd_Del_Date__c = system.today();
        insert od2;
        
        
        OrderItem oi = new OrderItem();
        oi.OrderId = od2.id;
        oi.PricebookEntryId = pbee.id;
        oi.Product2Id = im.id;
        oi.UnitPrice = 200;
        oi.Quantity = 5;
        oi.Sales_UOM__c = Oltm.Sales_UOM__c;
     //   oi.Plant_Code__c = pc.id;
        oi.SAP_Line_No__c = 10;
        Insert oi;
        
        API_log__c ap = new API_log__c();
       // ap.Name = 'Test';
        ap.Order__c = od2.id;
        Insert ap;
        
        Order_Condition__c oc = new Order_Condition__c();
        oc.Name = 'Test';
        oc.Order__c = od2.id;
        oc.Order_Product__c = oi.id;
        Insert oc;
        
        Order_Header_Text__c oh = new Order_Header_Text__c();
        oh.Order__c = od2.id;
        oh.Text_ID__c = 'Z001';
        Insert oh;
        
        Order_Checklist__c ock = new Order_Checklist__c();
        ock.Checked__c = true;
        ock.Order__c = od2.id;
        ock.Name = 'test';
        Insert ock;
        
        Order_Scheduling_Line_Item_wise__c osli = new Order_Scheduling_Line_Item_wise__c();
        osli.Order__c = od2.Id;
        osli.Order_Product__c = oi.Id;
        Insert osli;
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new HttpMockFactory());
        Test.stopTest();
        IntegrationHandler.APIcalloutSalesOrder(od2.id);
        
    }
    
    public static testMethod void test3() {
        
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
        dc.Name = 'Domestic';
        dc.Distribution_Code__c = '90';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = '90';
        dv.Division_Code__c = '90';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = '1000';
        so.Sales_Org_Name__c = '1000';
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
         
        Sales_area_Document_Type__c sad = new Sales_area_Document_Type__c();
        sad.All_Dispatch_Location__c = true;
        sad.Sales_Organizations_Code__c = so.id;
        sad.Distribution_Channel_Name__c = dc.id;
        sad.Division_Name__c = dv.id;
        sad.Dispatch_location__c = pc.id;
        sad.All_Division__c = true;
        Insert sad;
        
        Sales_area_Document_Type__c sad1 = new Sales_area_Document_Type__c();
        sad1.All_Dispatch_Location__c = true;
        sad1.Sales_Organizations_Code__c = so.id;
      //  sad1.Distribution_Channel_Name__c = dc.id;
        sad1.Division_Name__c = dv.id;
        sad1.Dispatch_location__c = pc.id;
        sad1.All_Division__c = true;
        Insert sad1;
          
        
         Account ac = new Account();
        ac.Name = 'Test Account1';
        ac.Price_Book__c = pcb.id;
      //  ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
        ac.Country__c = 'IN';
        ac.Sales_District__c = '00006';
        ac.Plant_Code__c = pc.id;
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
        
        Order od2=  new Order();
        od2.AccountId = ac.id;
        od2.Pricebook2Id = pcb.id;
        od2.Status = 'Draft';
        od2.EffectiveDate = system.today();
        od2.PoNumber = '123';
        od2.PoDate = system.today();
        od2.Reqd_Del_Date__c = system.today();
        insert od2;
        
        
        OrderItem oi = new OrderItem();
        oi.OrderId = od2.id;
        oi.PricebookEntryId = pbee.id;
        oi.Product2Id = im.id;
        oi.UnitPrice = 200;
        oi.Quantity = 5;
        oi.Sales_UOM__c = Oltm.Sales_UOM__c;
     //   oi.Plant_Code__c = pc.id;
        oi.SAP_Line_No__c = 10;
        Insert oi;
        
        API_log__c ap = new API_log__c();
       // ap.Name = 'Test';
        ap.Order__c = od2.id;
        Insert ap;
        
        Order_Condition__c oc = new Order_Condition__c();
        oc.Name = 'Test';
        oc.Order__c = od2.id;
        oc.Order_Product__c = oi.id;
        Insert oc;
        
        Order_Header_Text__c oh = new Order_Header_Text__c();
        oh.Order__c = od2.id;
        oh.Text_ID__c = 'Z001';
        Insert oh;
        
        Order_Checklist__c ock = new Order_Checklist__c();
        ock.Checked__c = true;
        ock.Order__c = od2.id;
        ock.Name = 'test';
        Insert ock;
        
        Order_Scheduling_Line_Item_wise__c osli = new Order_Scheduling_Line_Item_wise__c();
        osli.Order__c = od2.Id;
        osli.Order_Product__c = oi.Id;
        Insert osli;
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new HttpMockFactory());
        IntegrationHandler.APIcalloutCreditStatus('',od2.Id,'');
        IntegrationHandler.APIcalloutCreditLimitExposure_v1(od2.Id);
        Test.stopTest();
        
        
    }
    
     public static testMethod void test4() {
        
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
        dc.Name = 'Domestic';
        dc.Distribution_Code__c = '90';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = '90';
        dv.Division_Code__c = '90';
        Insert dv;
        
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = '1000';
        so.Sales_Org_Name__c = '1000';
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
         
        Sales_area_Document_Type__c sad = new Sales_area_Document_Type__c();
        sad.All_Dispatch_Location__c = true;
        sad.Sales_Organizations_Code__c = so.id;
        sad.Distribution_Channel_Name__c = dc.id;
        sad.Division_Name__c = dv.id;
        sad.Dispatch_location__c = pc.id;
        sad.All_Division__c = true;
        Insert sad;
        
        Sales_area_Document_Type__c sad1 = new Sales_area_Document_Type__c();
        sad1.All_Dispatch_Location__c = true;
        sad1.Sales_Organizations_Code__c = so.id;
      //  sad1.Distribution_Channel_Name__c = dc.id;
        sad1.Division_Name__c = dv.id;
        sad1.Dispatch_location__c = pc.id;
        sad1.All_Division__c = true;
        Insert sad1;
          
        
         Account ac = new Account();
        ac.Name = 'Test Account1';
        ac.Price_Book__c = pcb.id;
      //  ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
        ac.Country__c = 'IN';
        ac.Sales_District__c = '00006';
        ac.Plant_Code__c = pc.id;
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
        
        Order od2=  new Order();
        od2.AccountId = ac.id;
        od2.Pricebook2Id = pcb.id;
        od2.Status = 'Draft';
        od2.EffectiveDate = system.today();
        od2.PoNumber = '123';
        od2.PoDate = system.today();
        od2.Reqd_Del_Date__c = system.today();
        insert od2;
        
        
        OrderItem oi = new OrderItem();
        oi.OrderId = od2.id;
        oi.PricebookEntryId = pbee.id;
        oi.Product2Id = im.id;
        oi.UnitPrice = 200;
        oi.Quantity = 5;
        oi.Sales_UOM__c = Oltm.Sales_UOM__c;
     //   oi.Plant_Code__c = pc.id;
        oi.SAP_Line_No__c = 10;
        Insert oi;
        
        API_log__c ap = new API_log__c();
       // ap.Name = 'Test';
        ap.Order__c = od2.id;
        Insert ap;
        
        Order_Condition__c oc = new Order_Condition__c();
        oc.Name = 'Test';
        oc.Order__c = od2.id;
        oc.Order_Product__c = oi.id;
        Insert oc;
        
        Order_Header_Text__c oh = new Order_Header_Text__c();
        oh.Order__c = od2.id;
        oh.Text_ID__c = 'Z001';
        Insert oh;
        
        Order_Checklist__c ock = new Order_Checklist__c();
        ock.Checked__c = true;
        ock.Order__c = od2.id;
        ock.Name = 'test';
        Insert ock;
        
        Order_Scheduling_Line_Item_wise__c osli = new Order_Scheduling_Line_Item_wise__c();
        osli.Order__c = od2.Id;
        osli.Order_Product__c = oi.Id;
        Insert osli;
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new HttpMockFactory());
        IntegrationHandler.APICalloutGetInvoices(od2.Id);
        Test.stopTest();
        
        
    }
    
}