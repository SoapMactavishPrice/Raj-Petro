@IsTest
public class SaleOrderExport_Test {
public static testmethod void test1(){
       Test.startTest();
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
    //user us =new user();
    //us.ProfileId = UserInfo.getUserId();
    //us.SAP_User_Id__c = '01005017';
    //insert us;
    
       Currency_Exchange_Rate_Master__c cexe = new Currency_Exchange_Rate_Master__c();
       cexe.Name = 'USD';
       cexe.CurrencyIsoCode = 'USD';
       cexe.Rate__c = '82.77000';
       insert cexe;
    
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/SaleOrderExport/';

        //string js = '{"SFDC_ID":"'+od.id+'","DOC_NUM":"0055000626","CUSTOMER_NO":"'+ac.SAP_Customer_Code__c+'","SHIP_TO_PARTY":"0005100003","BILL_TO_PARTY":"0005100003","ORDER_DATE":"2024-05-09","CREATED_BY":"RPSDEVL2","CUSTOMER_GROUP":"09","SALES_DISTRICT":"00005","COUNTRY":"SA","SALES_EXECUTIVE":"'+u.SAP_User_Id__c+'","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","SALES_DOC_TYPE":"ZEXO","CUST_PURC_NO":"PO-11","PMNTRMS":"Z031","INCOTERMS1":"CFR","INCOTERMS2":"Inclusive","ORD_REASON":"Z05","SALES_OFF":"2000","SALES_GRP":"100","PO_DATE":"2024-05-09","VALID_FROM":"----","VALID_TO":"----","DOCUMENT_CURRENCY":"USD","EXCHG_RATE":83.33333,"REQD_DEL_DATE":"2024-05-31","PORT_DICRG":"","PORT_DESTN":"MAXCIO","PKT_TYPE":"","PALLET":"YES","CUST_BANK":"","PLANT_BANK":"","DOC_SENT":"0000000000","VARIABLE_PRICE":"","PARTNERLIST":[{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Sold-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Bill-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Payer","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Ship-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Co. Ltd","PARTNER_FUNCTION":"Commission Agent-1","PARTNER_CODE":"0003001274"},{"PARTNER_NAME":"Sanjay B","PARTNER_FUNCTION":"Commission Agent-2","PARTNER_CODE":"0001005017"},{"PARTNER_NAME":"Venkat Rathan KumarB","PARTNER_FUNCTION":"Regional Manager","PARTNER_CODE":"01002144"},{"PARTNER_NAME":"NagalakshmiV","PARTNER_FUNCTION":"Sr. Sales Executive","PARTNER_CODE":"01002138"},{"PARTNER_NAME":"SwapnilC.Mane","PARTNER_FUNCTION":"Customer Executive","PARTNER_CODE":"01003077"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Port Customer","PARTNER_CODE":"0005100003"}],"HEADERTEXT":[{"TEXT_ID":"Z021","LANGU":"EN","TEXT_LINE":"1000"},{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"BY RP"}],"CHECK_LIST":[],"ITEMS":[{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","DOC_NUM":"0055000626","FREE_ITEM":0,"ITEM_NUM":10,"MATERIAL":"000000000400013442","CUSTOMER_MATERIAL_NUMBER":"ABC 1","STORAGE_LOC":"","PLANT":"2000","UOM":"NOS","WBS_ELEM":"","CUST_PURC_NO":"PO-11","PRICE":150000.000000000,"UNLMT_TOL":"f","SHIP_POINT":"2000","ROUTE":"S00029","MAT_FRT_GRP":"","OVER_DEL_TOL":0,"UNDER_DEL_TOL":0,"GROSS_WT":100.000,"NET_WT":80.000,"REASON_REJ":"","ITM_DESC":"KYROS WAYLUBE 220-20G210LT MS BLl","QTY":20.000,"ITEM_CATEG":"ZEXO","PRICE_LIST":"02","SALES_UOM":"NOS","ITEM_TEXT":[],"ITEM_CONDITION":[{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PFIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZSPM","COND_VALUE":3000000.00,"STEP_NUM":10,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PGIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZVOF","COND_VALUE":200000.00,"STEP_NUM":20,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PHIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":40,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PIIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZFIN","COND_VALUE":0,"STEP_NUM":50,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PJIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZINS","COND_VALUE":-200000.00,"STEP_NUM":60,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PKIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":70,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PLIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZPLC","COND_VALUE":0,"STEP_NUM":80,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PMIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZLEV","COND_VALUE":0,"STEP_NUM":90,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PNIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":1,"COND_TYPE":"ZCM2","COND_VALUE":-200000.00,"STEP_NUM":100,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2POIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":2,"COND_TYPE":"ZCM3","COND_VALUE":-200000.00,"STEP_NUM":110,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PPIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZSPC","COND_VALUE":0,"STEP_NUM":120,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PQIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZLPC","COND_VALUE":0,"STEP_NUM":130,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PQIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZCHA","COND_VALUE":0,"STEP_NUM":140,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PRIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZMIS","COND_VALUE":-100000.00,"STEP_NUM":150,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"","COND_VALUE":2500000.00,"STEP_NUM":160,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":125000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZLTP","COND_VALUE":0,"STEP_NUM":180,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZFCC","COND_VALUE":0,"STEP_NUM":190,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"","COND_VALUE":0,"STEP_NUM":210,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":253,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"ZTXV","COND_VALUE":3000000.00,"STEP_NUM":260,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":275,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPE5IAO","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2PSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":0,"COND_TYPE":"VPRS","COND_VALUE":1125.00,"STEP_NUM":290,"COND_CURRENCY":"INR","COND_UNIT":"L","CAL_TYPE":"Quantity","RATE":45.00}],"SCHED_LINES":[{"SF_SCHDULELINEID":"","ITEM_NO":10,"DELIVERY_DATE":"2024-05-31","ORD_QTY":20.000,"CONF_QTY":20.000}]}],"MESSAGE":"","USER_ID":"","CREATED_ON":"","MODIFY_ON":"","L2":""}';
        //string js1 = '{"SFDC_ID":"'+od.id+'","DOC_NUM":"0055000630","CUSTOMER_NO":"'+ac.SAP_Customer_Code__c+'","SHIP_TO_PARTY":"0005100003","BILL_TO_PARTY":"0005100003","ORDER_DATE":"2024-05-09","CREATED_BY":"RPSDEVL2","CUSTOMER_GROUP":"09","SALES_DISTRICT":"00005","COUNTRY":"SA","SALES_EXECUTIVE":"'+u.SAP_User_Id__c+'","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","SALES_DOC_TYPE":"ZEXO","CUST_PURC_NO":"PO 05","PMNTRMS":"Z031","INCOTERMS1":"CFR","INCOTERMS2":"Inclusive","ORD_REASON":"Z05","SALES_OFF":"2000","SALES_GRP":"100","PO_DATE":"2024-05-08","VALID_FROM":"----","VALID_TO":"----","DOCUMENT_CURRENCY":"INR","EXCHG_RATE":83.33333,"REQD_DEL_DATE":"2024-05-30","PORT_DICRG":"","PORT_DESTN":"maxcio","PKT_TYPE":"","PALLET":"NO","CUST_BANK":"","PLANT_BANK":"","DOC_SENT":"","VARIABLE_PRICE":"","PARTNERLIST":[{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Sold-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Bill-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Payer","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Ship-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Co. Ltd","PARTNER_FUNCTION":"Commission Agent-1","PARTNER_CODE":"0003001274"},{"PARTNER_NAME":"Venkat Rathan KumarB","PARTNER_FUNCTION":"Regional Manager","PARTNER_CODE":"01002144"},{"PARTNER_NAME":"NagalakshmiV","PARTNER_FUNCTION":"Sr. Sales Executive","PARTNER_CODE":"01002138"},{"PARTNER_NAME":"SwapnilC.Mane","PARTNER_FUNCTION":"Customer Executive","PARTNER_CODE":"01003077"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Port Customer","PARTNER_CODE":"0005100003"}],"HEADERTEXT":[{"TEXT_ID":"Z021","LANGU":"EN","TEXT_LINE":"handle with care"},{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"By RP"}],"CHECK_LIST":[],"ITEMS":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","DOC_NUM":"0055000630","FREE_ITEM":0,"ITEM_NUM":10,"MATERIAL":"000000000400013442","CUSTOMER_MATERIAL_NUMBER":"ABC","STORAGE_LOC":"","PLANT":"2000","UOM":"NOS","WBS_ELEM":"","CUST_PURC_NO":"PO 05","PRICE":150000.000000000,"UNLMT_TOL":"f","SHIP_POINT":"2000","ROUTE":"S00029","MAT_FRT_GRP":"","OVER_DEL_TOL":0,"UNDER_DEL_TOL":0,"GROSS_WT":100.000,"NET_WT":80.000,"REASON_REJ":"","ITM_DESC":"KYROS WAYLUBE 220-20G210LT MS BLl","QTY":20.000,"ITEM_CATEG":"ZEXO","PRICE_LIST":"02","SALES_UOM":"NOS","ITEM_TEXT":[{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"123"}],"ITEM_CONDITION":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RGIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Selling Pric Inc MOM","COND_TYPE":"ZSPM","COND_VALUE":3000000.00,"STEP_NUM":10,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RHIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"MOM","COND_TYPE":"ZVOF","COND_VALUE":0,"STEP_NUM":20,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RIIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":40,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RJIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Freight","COND_TYPE":"ZFIN","COND_VALUE":-200000.00,"STEP_NUM":50,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RKIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Insurance","COND_TYPE":"ZINS","COND_VALUE":-100000.00,"STEP_NUM":60,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RLIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":70,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RMIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Palletization Cost","COND_TYPE":"ZPLC","COND_VALUE":0,"STEP_NUM":80,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RNIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"legalization Value","COND_TYPE":"ZLEV","COND_VALUE":0,"STEP_NUM":90,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2ROIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-1","COND_TYPE":"ZCM2","COND_VALUE":-100000.00,"STEP_NUM":100,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RPIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-2","COND_TYPE":"ZCM3","COND_VALUE":0,"STEP_NUM":110,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RQIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Special Pack Charges","COND_TYPE":"ZSPC","COND_VALUE":0,"STEP_NUM":120,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RRIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Pack Charges","COND_TYPE":"ZLPC","COND_VALUE":0,"STEP_NUM":130,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Charges","COND_TYPE":"ZCHA","COND_VALUE":0,"STEP_NUM":140,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Miscelleneous Charge","COND_TYPE":"ZMIS","COND_VALUE":-200000.00,"STEP_NUM":150,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RTIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":2700000.00,"STEP_NUM":160,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":135000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Local Transport","COND_TYPE":"ZLTP","COND_VALUE":0,"STEP_NUM":180,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Fobbing/Customs chrg","COND_TYPE":"ZFCC","COND_VALUE":0,"STEP_NUM":190,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":0,"STEP_NUM":210,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":253,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"GST Taxable Amount","COND_TYPE":"ZTXV","COND_VALUE":3000000.00,"STEP_NUM":260,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":275,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Internal price","COND_TYPE":"VPRS","COND_VALUE":1125.00,"STEP_NUM":290,"COND_CURRENCY":"INR","COND_UNIT":"L","CAL_TYPE":"Quantity","RATE":45.00}],"SCHED_LINES":[{"SF_SCHDULELINEID":"","ITEM_NO":10,"DELIVERY_DATE":"2024-05-30","ORD_QTY":20.000,"CONF_QTY":20.000}]}],"MESSAGE":"","USER_ID":"","CREATED_ON":"","MODIFY_ON":"","L2":""}';
        //string js2 = '{"SFDC_ID":"'+od.id+'","DOC_NUM":"0055000630","CUSTOMER_NO":"'+ac.SAP_Customer_Code__c+'","SHIP_TO_PARTY":"0005100003","BILL_TO_PARTY":"0005100003","ORDER_DATE":"2024-05-09","CREATED_BY":"RPSDEVL2","CUSTOMER_GROUP":"09","SALES_DISTRICT":"00005","COUNTRY":"SA","SALES_EXECUTIVE":"'+u.SAP_User_Id__c+'","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","SALES_DOC_TYPE":"ZEXO","CUST_PURC_NO":"PO 05","PMNTRMS":"Z031","INCOTERMS1":"CFR","INCOTERMS2":"Inclusive","ORD_REASON":"Z05","SALES_OFF":"2000","SALES_GRP":"100","PO_DATE":"2024-05-08","VALID_FROM":"----","VALID_TO":"----","DOCUMENT_CURRENCY":"INR","EXCHG_RATE":83.33333,"REQD_DEL_DATE":"2024-05-30","PORT_DICRG":"","PORT_DESTN":"maxcio","PKT_TYPE":"","PALLET":"NO","CUST_BANK":"","PLANT_BANK":"","DOC_SENT":"","VARIABLE_PRICE":"","PARTNERLIST":[{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Sold-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Bill-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Payer","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Ship-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Co. Ltd","PARTNER_FUNCTION":"Commission Agent-1","PARTNER_CODE":"0003001274"},{"PARTNER_NAME":"Venkat Rathan KumarB","PARTNER_FUNCTION":"Regional Manager","PARTNER_CODE":"01002144"},{"PARTNER_NAME":"NagalakshmiV","PARTNER_FUNCTION":"Sr. Sales Executive","PARTNER_CODE":"01002138"},{"PARTNER_NAME":"SwapnilC.Mane","PARTNER_FUNCTION":"Customer Executive","PARTNER_CODE":"01003077"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Port Customer","PARTNER_CODE":"0005100003"}],"HEADERTEXT":[{"TEXT_ID":"Z021","LANGU":"EN","TEXT_LINE":"handle with care"},{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"By RP"}],"CHECK_LIST":[],"ITEMS":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","DOC_NUM":"0055000630","FREE_ITEM":0,"ITEM_NUM":10,"MATERIAL":"000000000400013442","CUSTOMER_MATERIAL_NUMBER":"ABC","STORAGE_LOC":"","PLANT":"'+pc.name+'","UOM":"NOS","WBS_ELEM":"","CUST_PURC_NO":"PO 05","PRICE":150000.000000000,"UNLMT_TOL":"f","SHIP_POINT":"2000","ROUTE":"S00029","MAT_FRT_GRP":"","OVER_DEL_TOL":0,"UNDER_DEL_TOL":0,"GROSS_WT":100.000,"NET_WT":80.000,"REASON_REJ":"","ITM_DESC":"KYROS WAYLUBE 220-20G210LT MS BLl","QTY":20.000,"ITEM_CATEG":"ZEXO","PRICE_LIST":"02","SALES_UOM":"NOS","ITEM_TEXT":[{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"123"}],"ITEM_CONDITION":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RGIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Selling Pric Inc MOM","COND_TYPE":"ZSPM","COND_VALUE":3000000.00,"STEP_NUM":10,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RHIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"MOM","COND_TYPE":"ZVOF","COND_VALUE":0,"STEP_NUM":20,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RIIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":40,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RJIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Freight","COND_TYPE":"ZFIN","COND_VALUE":-200000.00,"STEP_NUM":50,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RKIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Insurance","COND_TYPE":"ZINS","COND_VALUE":-100000.00,"STEP_NUM":60,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RLIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":70,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RMIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Palletization Cost","COND_TYPE":"ZPLC","COND_VALUE":0,"STEP_NUM":80,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RNIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"legalization Value","COND_TYPE":"ZLEV","COND_VALUE":0,"STEP_NUM":90,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2ROIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-1","COND_TYPE":"ZCM2","COND_VALUE":-100000.00,"STEP_NUM":100,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RPIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-2","COND_TYPE":"ZCM3","COND_VALUE":0,"STEP_NUM":110,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RQIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Special Pack Charges","COND_TYPE":"ZSPC","COND_VALUE":0,"STEP_NUM":120,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RRIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Pack Charges","COND_TYPE":"ZLPC","COND_VALUE":0,"STEP_NUM":130,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Charges","COND_TYPE":"ZCHA","COND_VALUE":0,"STEP_NUM":140,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Miscelleneous Charge","COND_TYPE":"ZMIS","COND_VALUE":-200000.00,"STEP_NUM":150,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RTIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":2700000.00,"STEP_NUM":160,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":135000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Local Transport","COND_TYPE":"ZLTP","COND_VALUE":0,"STEP_NUM":180,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Fobbing/Customs chrg","COND_TYPE":"ZFCC","COND_VALUE":0,"STEP_NUM":190,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":0,"STEP_NUM":210,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":253,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"GST Taxable Amount","COND_TYPE":"ZTXV","COND_VALUE":3000000.00,"STEP_NUM":260,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":275,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Internal price","COND_TYPE":"VPRS","COND_VALUE":1125.00,"STEP_NUM":290,"COND_CURRENCY":"INR","COND_UNIT":"L","CAL_TYPE":"Quantity","RATE":45.00}],"SCHED_LINES":[{"SF_SCHDULELINEID":"","ITEM_NO":10,"DELIVERY_DATE":"2024-05-30","ORD_QTY":20.000,"CONF_QTY":20.000}]}],"MESSAGE":"","USER_ID":"","CREATED_ON":"","MODIFY_ON":"","L2":""}';
        //string js3 ='{"SFDC_ID":"'+od.id+'","DOC_NUM":"0055000630","CUSTOMER_NO":"'+ac.SAP_Customer_Code__c+'","SHIP_TO_PARTY":"0005100003","BILL_TO_PARTY":"0005100003","ORDER_DATE":"2024-05-09","CREATED_BY":"RPSDEVL2","CUSTOMER_GROUP":"09","SALES_DISTRICT":"00005","COUNTRY":"SA","SALES_EXECUTIVE":"'+u.SAP_User_Id__c+'","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","SALES_DOC_TYPE":"ZEXO","CUST_PURC_NO":"PO 05","PMNTRMS":"Z031","INCOTERMS1":"CFR","INCOTERMS2":"Inclusive","ORD_REASON":"Z05","SALES_OFF":"2000","SALES_GRP":"100","PO_DATE":"2024-05-08","VALID_FROM":"----","VALID_TO":"----","DOCUMENT_CURRENCY":"INR","EXCHG_RATE":83.33333,"REQD_DEL_DATE":"2024-05-30","PORT_DICRG":"","PORT_DESTN":"maxcio","PKT_TYPE":"","PALLET":"NO","CUST_BANK":"","PLANT_BANK":"","DOC_SENT":"","VARIABLE_PRICE":"","PARTNERLIST":[{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Sold-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Bill-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Payer","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Ship-to party","PARTNER_CODE":"0005100003"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Co. Ltd","PARTNER_FUNCTION":"Commission Agent-1","PARTNER_CODE":"0003001274"},{"PARTNER_NAME":"Venkat Rathan KumarB","PARTNER_FUNCTION":"Regional Manager","PARTNER_CODE":"01002144"},{"PARTNER_NAME":"NagalakshmiV","PARTNER_FUNCTION":"Sr. Sales Executive","PARTNER_CODE":"01002138"},{"PARTNER_NAME":"SwapnilC.Mane","PARTNER_FUNCTION":"Customer Executive","PARTNER_CODE":"01003077"},{"PARTNER_NAME":"Yusuf Bin Ahmed Kanoo Company","PARTNER_FUNCTION":"Port Customer","PARTNER_CODE":"0005100003"}],"HEADERTEXT":[{"TEXT_ID":"Z021","LANGU":"EN","TEXT_LINE":"handle with care"},{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"By RP"}],"CHECK_LIST":[],"ITEMS":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","DOC_NUM":"0055000630","FREE_ITEM":0,"ITEM_NUM":10,"MATERIAL":"000000000400013442","CUSTOMER_MATERIAL_NUMBER":"ABC","STORAGE_LOC":"","PLANT":"'+pc.name+'","UOM":"NOS","WBS_ELEM":"","CUST_PURC_NO":"PO 05","PRICE":150000.000000000,"UNLMT_TOL":"f","SHIP_POINT":"2000","ROUTE":"S00029","MAT_FRT_GRP":"","OVER_DEL_TOL":0,"UNDER_DEL_TOL":0,"GROSS_WT":100.000,"NET_WT":80.000,"REASON_REJ":"","ITM_DESC":"KYROS WAYLUBE 220-20G210LT MS BLl","QTY":20.000,"ITEM_CATEG":"ZEXO","PRICE_LIST":"02","SALES_UOM":"'+bu.Name+'","ITEM_TEXT":[{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"123"}],"ITEM_CONDITION":[{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RGIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Selling Pric Inc MOM","COND_TYPE":"ZSPM","COND_VALUE":3000000.00,"STEP_NUM":10,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RHIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"MOM","COND_TYPE":"ZVOF","COND_VALUE":0,"STEP_NUM":20,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RIIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":40,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RJIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Freight","COND_TYPE":"ZFIN","COND_VALUE":-200000.00,"STEP_NUM":50,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RKIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Insurance","COND_TYPE":"ZINS","COND_VALUE":-100000.00,"STEP_NUM":60,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RLIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":70,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RMIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Palletization Cost","COND_TYPE":"ZPLC","COND_VALUE":0,"STEP_NUM":80,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RNIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"legalization Value","COND_TYPE":"ZLEV","COND_VALUE":0,"STEP_NUM":90,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2ROIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-1","COND_TYPE":"ZCM2","COND_VALUE":-100000.00,"STEP_NUM":100,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-5000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RPIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-2","COND_TYPE":"ZCM3","COND_VALUE":0,"STEP_NUM":110,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RQIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Special Pack Charges","COND_TYPE":"ZSPC","COND_VALUE":0,"STEP_NUM":120,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RRIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Pack Charges","COND_TYPE":"ZLPC","COND_VALUE":0,"STEP_NUM":130,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Charges","COND_TYPE":"ZCHA","COND_VALUE":0,"STEP_NUM":140,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RSIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Miscelleneous Charge","COND_TYPE":"ZMIS","COND_VALUE":-200000.00,"STEP_NUM":150,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":-10000.00},{"SFDC_LINE_ITEM_ID":"802F4000001YPFSIA4","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BC2RTIA1","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":2700000.00,"STEP_NUM":160,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":135000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Local Transport","COND_TYPE":"ZLTP","COND_VALUE":0,"STEP_NUM":180,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Fobbing/Customs chrg","COND_TYPE":"ZFCC","COND_VALUE":0,"STEP_NUM":190,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":0,"STEP_NUM":210,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":253,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"GST Taxable Amount","COND_TYPE":"ZTXV","COND_VALUE":3000000.00,"STEP_NUM":260,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":3000000.00,"STEP_NUM":275,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":150000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Internal price","COND_TYPE":"VPRS","COND_VALUE":1125.00,"STEP_NUM":290,"COND_CURRENCY":"INR","COND_UNIT":"L","CAL_TYPE":"Quantity","RATE":45.00}],"SCHED_LINES":[{"SF_SCHDULELINEID":"","ITEM_NO":10,"DELIVERY_DATE":"2024-05-30","ORD_QTY":20.000,"CONF_QTY":20.000}]}],"MESSAGE":"","USER_ID":"","CREATED_ON":"","MODIFY_ON":"","L2":""}';
        string js4 = '{"SFDC_ID":"'+od.id+'","DOC_NUM":"0055000631","CUSTOMER_NO":"'+ac.SAP_Customer_Code__c+'","DEL_STATUS":"Not delivered","OVER_STATUS":"Being processed","SHIP_TO_PARTY":"0005100003","BILL_TO_PARTY":"0005100003","ORDER_DATE":"2024-05-31","CREATED_BY":"RPSDEVL2","CUSTOMER_GROUP":"11","SALES_DISTRICT":"00003","COUNTRY":"BD","SALES_EXECUTIVE":"'+u.SAP_User_Id__c+'","SALES_ORG":"2000","DISTR_CHANN":"90","DIVISION":"90","SALES_DOC_TYPE":"ZEXO","CUST_PURC_NO":"PO-31-05-2024","PMNTRMS":"Z039","INCOTERMS1":"CFR","INCOTERMS2":"Inclusive","ORD_REASON":"008","SALES_OFF":"1000","SALES_GRP":"100","PO_DATE":"2024-05-31","VALID_FROM":"----","VALID_TO":"----","DOCUMENT_CURRENCY":"INR","EXCHG_RATE":83.33333,"REQD_DEL_DATE":"2024-06-08","PORT_DICRG":"","PORT_DESTN":"maxcio-2","PKT_TYPE":"","PALLET":"NO","CUST_BANK":"","PLANT_BANK":"","DOC_SENT":"0000000000","VARIABLE_PRICE":"","DELIVERY_BLOCK":"","BILLING_BLOCK":"","PARTNERLIST":[{"PARTNER_NAME":"A.A.Corporation","PARTNER_FUNCTION":"Sold-to party","PARTNER_CODE":"0005100508"},{"PARTNER_NAME":"A.A.Corporation","PARTNER_FUNCTION":"Bill-to party","PARTNER_CODE":"0005100508"},{"PARTNER_NAME":"A.A.Corporation","PARTNER_FUNCTION":"Payer","PARTNER_CODE":"0005100508"},{"PARTNER_NAME":"A.A.Corporation","PARTNER_FUNCTION":"Ship-to party","PARTNER_CODE":"0005100508"},{"PARTNER_NAME":"Trade Venture Ltd","PARTNER_FUNCTION":"Commission Agent-1","PARTNER_CODE":"0003001285"},{"PARTNER_NAME":"RamkumarA.V","PARTNER_FUNCTION":"Regional Manager","PARTNER_CODE":"01002014"},{"PARTNER_NAME":"GayathriV","PARTNER_FUNCTION":"Asst. Manager","PARTNER_CODE":"01002129"},{"PARTNER_NAME":"SanjayB","PARTNER_FUNCTION":"Customer Executive","PARTNER_CODE":"01005017"},{"PARTNER_NAME":"A.A.Corporation","PARTNER_FUNCTION":"Port Customer","PARTNER_CODE":"0005100508"}],"HEADERTEXT":[{"TEXT_ID":"Z021","LANGU":"EN","TEXT_LINE":"Handle with care"},{"TEXT_ID":"Z001","LANGU":"EN","TEXT_LINE":"1234"}],"CHECK_LIST":[{"ZTYPE":"C","ZNUMBER":"12","ZCHK_LIST":"AIFTA CERTIFICATE REQUIRED"},{"ZTYPE":"L","ZNUMBER":"01","ZCHK_LIST":"PALLETIZED CARGO"},{"ZTYPE":"L","ZNUMBER":"04","ZCHK_LIST":"SHIPMENT BY SEA"},{"ZTYPE":"L","ZNUMBER":"05","ZCHK_LIST":"SHIPMENT BY AIR"},{"ZTYPE":"Q","ZNUMBER":"03","ZCHK_LIST":"AS PER ENCLOSED SPECIFICATION"},{"ZTYPE":"Q","ZNUMBER":"06","ZCHK_LIST":"COA"}],"ITEMS":[{"SFDC_LINE_ITEM_ID":"'+oi.id+'","DOC_NUM":"0055000631","FREE_ITEM":0,"ITEM_NUM":10,"MATERIAL":"000000000400442","CUSTOMER_MATERIAL_NUMBER":"ABC","STORAGE_LOC":"","PLANT":"Raj Petro Specialities Pvt.Ltd","UOM":"NOS","WBS_ELEM":"","CUST_PURC_NO":"PO-31-05-2024","PRICE":155250.000000000,"UNLMT_TOL":"f","SHIP_POINT":"1000","ROUTE":"X00025","BILLING_BLOCK":"","MAT_FRT_GRP":"","OVER_DEL_TOL":0,"UNDER_DEL_TOL":0,"GROSS_WT":7500.000,"NET_WT":6000.000,"REASON_REJ":"","ITM_DESC":"KYROS WAYLUBE 220-20G210LT MS BLl","QTY":1500.000,"ITEM_CATEG":"ZEXO","PRICE_LIST":"02","SALES_UOM":"NOS","ITEM_TEXT":[{"TEXT_ID":"ZCMI","LANGU":"EN","TEXT_LINE":"sample id"}],"ITEM_CONDITION":[{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmRIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Selling Pric Inc MOM","COND_TYPE":"ZSPM","COND_VALUE":1800000.00,"STEP_NUM":10,"COND_CURRENCY":"INR","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":100.00},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmSIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"MOM","COND_TYPE":"ZVOF","COND_VALUE":0,"STEP_NUM":20,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"MOM %","COND_TYPE":"ZPOF","COND_VALUE":0,"STEP_NUM":30,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmTIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":234675000.00,"STEP_NUM":40,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":156450.00},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmUIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Freight","COND_TYPE":"ZFIN","COND_VALUE":0,"STEP_NUM":50,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmVIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Insurance","COND_TYPE":"ZINS","COND_VALUE":0,"STEP_NUM":60,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmWIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":234675000.00,"STEP_NUM":70,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":156450.00},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmXIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Palletization Cost","COND_TYPE":"ZPLC","COND_VALUE":0,"STEP_NUM":80,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmYIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"legalization Value","COND_TYPE":"ZLEV","COND_VALUE":0,"STEP_NUM":90,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmZIAX","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-1","COND_TYPE":"ZCM2","COND_VALUE":0,"STEP_NUM":100,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmaIAH","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Commission-2","COND_TYPE":"ZCM3","COND_VALUE":0,"STEP_NUM":110,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmbIAH","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Special Pack Charges","COND_TYPE":"ZSPC","COND_VALUE":0,"STEP_NUM":120,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmcIAH","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Pack Charges","COND_TYPE":"ZLPC","COND_VALUE":0,"STEP_NUM":130,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Charges","COND_TYPE":"ZCHA","COND_VALUE":0,"STEP_NUM":140,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmdIAH","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Miscelleneous Charge","COND_TYPE":"ZMIS","COND_VALUE":0,"STEP_NUM":150,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"802F4000001YR0hIAG","SFDC_LINE_ITEM_CONDITION_ID":"a0qF400000BCFmeIAH","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":227175000.00,"STEP_NUM":160,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":151450.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"FOB Price","COND_TYPE":"ZFOB","COND_VALUE":227175000.00,"STEP_NUM":170,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Local Transport","COND_TYPE":"ZLTP","COND_VALUE":0,"STEP_NUM":180,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Fobbing/Customs chrg","COND_TYPE":"ZFCC","COND_VALUE":0,"STEP_NUM":190,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Other Charges","COND_TYPE":"ZOTH","COND_VALUE":0,"STEP_NUM":200,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":0},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":227175000.00,"STEP_NUM":210,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":151450.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Exworks Price","COND_TYPE":"ZEXW","COND_VALUE":227175000.00,"STEP_NUM":220,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":234675000.00,"STEP_NUM":253,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":156450.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"GST Taxable Amount","COND_TYPE":"ZTXV","COND_VALUE":234675000.00,"STEP_NUM":260,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":1000.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"In: Integrated GST","COND_TYPE":"JOIG","COND_VALUE":42241500.00,"STEP_NUM":270,"COND_CURRENCY":"","COND_UNIT":"","CAL_TYPE":"Percentage","RATE":180.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"","COND_TYPE":"","COND_VALUE":276916500.00,"STEP_NUM":275,"COND_CURRENCY":"USD","COND_UNIT":"NOS","CAL_TYPE":"Quantity","RATE":184611.00},{"SFDC_LINE_ITEM_ID":"","SFDC_LINE_ITEM_CONDITION_ID":"","DOC_NUM":"","ITEM_NUM":10,"COND_NUM":"Internal price","COND_TYPE":"VPRS","COND_VALUE":93750.00,"STEP_NUM":290,"COND_CURRENCY":"INR","COND_UNIT":"L","CAL_TYPE":"Quantity","RATE":50.00}],"SCHED_LINES":[{"SF_SCHDULELINEID":"","ITEM_NO":10,"DELIVERY_DATE":"2024-06-08","ORD_QTY":1500.000,"CONF_QTY":1500.000}]}],"MESSAGE":"","USER_ID":"","CREATED_ON":"","MODIFY_ON":"","L2":""}';
        req.requestBody = Blob.valueof(js4);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        SaleOrderExport.createPartnerFunction(ac.id,od.Id);
        SaleOrderExport.doPost();
        Test.stopTest();     
       }

}