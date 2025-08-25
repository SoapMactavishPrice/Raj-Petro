@IsTest
public class DeliveryOrderWebservice_Test {
public static testMethod void addProducttest() {
    
        Test.startTest();
        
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
        
         Account ac = new Account();
        ac.Name = 'Test Account1';
        ac.Price_Book__c = pcb.id;
      //  ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
        insert ac;
        
        contact c = new contact();
        c.AccountId = ac.id;
      //  c.Primary__c = true;
        c.LastName = 'test';
        //c.Name = 'test Contact';
        insert c;
        
      /*  Discount_Group__c DG = new Discount_Group__c();
        DG.Account_Name__c  = ac.id;
        DG.Status__c = True;
        insert DG;
        
        Item_Group__c igg = new Item_Group__c();
        igg.Item_Group_Master__c = ig.id;
        igg.Max_Free_Qty__c = 100;
        igg.Free_Qty__c = 70;
        igg.Discount_Group__c = DG.id;
        //ig.Name = 'Test Group';
        insert igg;
        
        UOM_Group__c ug = new UOM_Group__c();
        ug.Product__c = pbee.Product2Id;
        // ug.Alt_UOM__c = bu.id;
        insert ug; */
        
        Opportunity Op = new Opportunity();
        Op.Pricebook2Id = pcb.id;
        Op.Name = 'Test OPp';
        Op.CloseDate = System.today()+ 1;
        Op.StageName = 'New';
        Op.ContactId = c.id;
        Op.AccountId = ac.id;
        op.Port_of_Destination__c = 'Dubai';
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
        
        Opportunity Oppx = new Opportunity();
        Oppx.id = qo.OpportunityId;
        
        update Oppx;   
        
        /* Tax_Determination__c td = new Tax_Determination__c();
        //td.Name = 'Test';
        // td.IsDeleted = false;
        td.Key_Field_1__c = 'test';
        
        insert td;
        
        Tax_Determination_Line_Item__c tdli = new Tax_Determination_Line_Item__c();
        tdli.Item_Group__c = ig.id;
        tdli.Item_Master__c = im.id;
        tdli.Tax_Determination__c = td.id;
        insert tdli; */
        
        Order od =  new Order();
        od.AccountId = ac.id;
        od.Pricebook2Id = pcb.id;
        od.Status = 'Draft';
        od.EffectiveDate = system.today();
        insert od;
        
        OrderItem oi = new OrderItem();
        oi.OrderId = od.id;
        oi.PricebookEntryId = pbee.id;
        oi.Product2Id = im.id;
        oi.UnitPrice = 200;
        oi.Quantity = 5;
        oi.Sales_UOM__c = Oltm.Sales_UOM__c;
        Insert oi;
    
        Delivery_Order__c do1 = new Delivery_Order__c();
        do1.Name = 'xyz123';
        do1.Sales_Order_Number__c =od.id;
        do1.Sales_Order_Line_Item_No__c = oi.id;
        Insert do1;
            
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/deliveryOrder/';

       string js= '{"DATA":[{"SFDC_ORDER_ID":"'+od.id+'","SFDC_LINE_ITEM_ID":"802F4000001YPa9IAG","SFDC_DO_ID":"","SALES_ORDER":"0013003929","DEL_NO":"0110001547","DEL_DATE":"2024-06-02","CUST_NO":"0005006504","ITEM_NO":900001,"MATERIAL":"000000000400013444","DEL_QTY":10.000,"PICKED_QTY":0,"SHIPPING_POINT":"1000","UNIT":"NOS","DESCRIPTION":"KYROS WAYLUBE 220-20G210LT MS BL","BATCH":"1000240001","PLANT":"1000","STORAGE_LOC":"1000","MOVEMENT_TYPE":"601","INCO_TERMS":"ZTP","DEL_STATUS":"Not delivered","OVER_STATUS":"Being processed","CR_STATUS":"Not approved","USER_STATUS":"0001"}]}';
       // string js ='{"SFDC_ORDER_ID":"801H2000001dSEPIA2","SFDC_LINE_ITEM_ID":"802H20000048gBFIAY","SFDC_DO_ID":"","SALES_ORDER":"0013121654","DEL_NO":"0110127958","DEL_DATE":"2024-07-31","CUST_NO":"0005005229","ITEM_NO":900001,"MATERIAL":"000000000400014794","DEL_QTY":1.000,"PICKED_QTY":1.000,"SHIPPING_POINT":"9008","UNIT":"L","DESCRIPTION":"KYROS CORROBAN 1182DW - 20G210LTMSBL","BATCH":"2100230008","PLANT":"9008","STORAGE_LOC":"9000","MOVEMENT_TYPE":"601","INCO_TERMS":"ZIN","OVER_STATUS":"Completed","REJ_STATUS":"Nothing rejected","DEL_STATUS":"Fully delivered","O_DEL_STAS":"","CR_STATUS":"Released","O_BLKD_STATUS":"Not blocked","USER_STATUS":"0002"}';
     //  String js ='{"DATA":[{"SFDC_ORDER_ID":"'+od.id+'","SFDC_LINE_ITEM_ID":"802H20000048gSGIAY","SFDC_DO_ID":"","SALES_ORDER":"0013121710","DEL_NO":"0110127970","DEL_DATE":"2024-08-07","CUST_NO":"0005005229","ITEM_NO":900001,"MATERIAL":"000000000400014794","DEL_QTY":2.000,"PICKED_QTY":2.000,"SHIPPING_POINT":"9008","UNIT":"L","DESCRIPTION":"KYROS CORROBAN 1182DW - 20G210LTMSBL","BATCH":"2100230008","PLANT":"9008","STORAGE_LOC":"9000","MOVEMENT_TYPE":"601","INCO_TERMS":"ZIN","OVER_STATUS":"Being processed","REJ_STATUS":"Nothing rejected","DEL_STATUS":"Partially delivered","O_DEL_STAS":"Partially completed","CR_STATUS":"Released","O_BLKD_STATUS":"Not blocked","USER_STATUS":"0001"}]}';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
      //  DeliveryOrderWebservice.parse(js);
        DeliveryOrderWebservice.doPost();

        Test.stopTest(); 
}
}