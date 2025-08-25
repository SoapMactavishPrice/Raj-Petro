@IsTest
public class addConditionOnOrder_Test {
   
    public static testmethod void test1(){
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
        
        Address_Information__c add = new Address_Information__c();
        add.Account__c = ac.id;
        add.Address_Type__c  = 'BP';
        Insert add;
        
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
        
       Enquiry_Condition__c ec = new Enquiry_Condition__c();
       ec.Name = 'T';
       ec.Enquiry__c = Op.id;
       ec.Enquiry_Product__c = Oltm.id;
       ec.Manual_Entry__c = false;
       Insert ec;
        
        Condition_Type__c ct = new Condition_Type__c();
        ct.Active__c = true;
        ct.Condition_code__c = 'CT';
        ct.Condition_Desc__c = 'CTD';
        Insert ct;
        
        Condition__c cc = new Condition__c();
        cc.Condition_code__c = ct.id;
        cc.Document_Type__c ='Export';
        Insert cc;
        
        
   
        
        Quote qo = new Quote();
        //qo.Account_Name__c = ac.id;
        qo.Name = 'Sample Quote';
        qo.OpportunityId = Op.id;
        qo.Pricebook2Id = pcb.id; 
       // qo.Account = ac.id;
        qo.ContactId = c.id;
        qo.Status ='Negotiation';
        qo.Quote_Status__c = 'Won';
        insert qo;
    
        qo.Status ='Accepted';
        Update qo;
    
        QuoteLineItem qline = new QuoteLineItem();
        qline.QuoteId = qo.id;
        qline.PricebookEntryId = pbee.id;
        qline.Product2Id = im.id;
        qline.UnitPrice = 200;
        qline.Quantity = 5;
        qline.Sales_UOM__c = Oltm.Sales_UOM__c;
        qline.OpportunityLineItemId = Oltm.id;
        insert qline; 
       
       Quote_Condition__c qc = new Quote_Condition__c();
       qc.Name = 'T';
       qc.Quote__c = qo.id;
       qc.Quote_Product__c = qline.id ;
       qc.Enquiry_Product__c = Oltm.id;
       Insert qc;
        
        Opportunity Oppx = new Opportunity();
        Oppx.id = qo.OpportunityId;
        
        update Oppx;   
        
        Id stExam = Schema.SObjectType.Order.getRecordTypeInfosByName().get('Export').getRecordTypeId();
        Order orh = new Order();
        orh.RecordtypeId= stExam;
        orh.Name= 'Rest';
        orh.Pricebook2Id = pcb.id;
        orh.OpportunityId= Op.id;
        orh.AccountId = ac.id;
        orh.QuoteId = qo.id;
        orh.Status = 'Draft';
        orh.EffectiveDate = System.today()+ 1;
        orh.Exchange_Rate__c = 1;
        insert orh;
        
        OrderItem oline = new OrderItem();
        oline.OrderId = orh.id;
        oline.PricebookEntryId = pbee.id;
        oline.Product2Id = im.id;
        oline.UnitPrice = 200;
        oline.Quantity = 5;
        oline.Sales_UOM__c = Oltm.Sales_UOM__c;
      //  oline.OpportunityLineItemId = Oltm.id;
        insert oline; 
        
       Order_Condition__c oc = new Order_Condition__c();
       oc.Name = 'T';
       oc.Order__c = orh.id;
       oc.Order_Product__c = oline.id;
       oc.Manual_Entry__c = false;
       Insert oc;  
        
      addConditionOnOrder acc = new addConditionOnOrder();
      addConditionOnOrder.getOrderLine(orh.id);
      addConditionOnOrder.getOrderCondition(orh.id,oline.id);
      String js ='[{"Id":"a0qF400000BBlh5IAD","Name":"Selling Price Inc MOM","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":10,"Condition_Type__c":"ZSPM","Calculation_Type__c":"Quantity","Document_Amount__c":600,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh6IAD","Name":"MOM","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":20,"Condition_Type__c":"ZVOF","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh7IAD","Name":"Freight","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":40,"Condition_Type__c":"ZFIN","Calculation_Type__c":"Fixed","Document_Amount__c":10,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh8IAD","Name":"Insurance","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":50,"Condition_Type__c":"ZINS","Calculation_Type__c":"Fixed","Document_Amount__c":15,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh9IAD","Name":"Palletization Cost","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":60,"Condition_Type__c":"ZPLC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhAIAT","Name":"legalization Value","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":70,"Condition_Type__c":"ZLEV","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhBIAT","Name":"Commission-1","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":80,"Condition_Type__c":"ZCM2","Calculation_Type__c":"Fixed","Document_Amount__c":10,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhCIAT","Name":"Commission-2","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":90,"Condition_Type__c":"ZCM3","Calculation_Type__c":"Fixed","Document_Amount__c":10,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhDIAT","Name":"Special Pack Charges","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":100,"Condition_Type__c":"ZSPC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhEIAT","Name":"Pack Charges","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":110,"Condition_Type__c":"ZLPC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhFIAT","Name":"Charges","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":120,"Condition_Type__c":"ZCHA","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhGIAT","Name":"Miscellaneous Charge","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":130,"Condition_Type__c":"ZMIS","Calculation_Type__c":"Fixed","Document_Amount__c":15,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhHIAT","Name":"Local Transport","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":150,"Condition_Type__c":"ZLTP","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhIIAT","Name":"Fobbing/Customs chrg","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":160,"Condition_Type__c":"ZFCC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"}]';
      String js1 = '[{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":10,"Calculation_Type__c":"Quantity","Condition_Type__c":"ZSPM","Name":"Selling Price Inc MOM","From_Step_No__c":10,"To_Step_No__c":10,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":100.23,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false,"Amount__c":8352.5},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":20,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZVOF","Name":"MOM","From_Step_No__c":20,"To_Step_No__c":20,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":40,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZFIN","Name":"Freight","From_Step_No__c":40,"To_Step_No__c":40,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":50,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZINS","Name":"Insurance","From_Step_No__c":50,"To_Step_No__c":50,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":60,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZPLC","Name":"Palletization Cost","From_Step_No__c":60,"To_Step_No__c":60,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":70,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZLEV","Name":"legalization Value","From_Step_No__c":70,"To_Step_No__c":70,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":80,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZCM2","Name":"Commission-1","From_Step_No__c":80,"To_Step_No__c":80,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":90,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZCM3","Name":"Commission-2","From_Step_No__c":90,"To_Step_No__c":90,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":100,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZSPC","Name":"Special Pack Charges","From_Step_No__c":100,"To_Step_No__c":100,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":110,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZLPC","Name":"Pack Charges","From_Step_No__c":110,"To_Step_No__c":110,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":120,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZCHA","Name":"Charges","From_Step_No__c":120,"To_Step_No__c":120,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":130,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZMIS","Name":"Miscellaneous Charge","From_Step_No__c":130,"To_Step_No__c":130,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":150,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZLTP","Name":"Local Transport","From_Step_No__c":150,"To_Step_No__c":150,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":160,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZFCC","Name":"Fobbing/Customs chrg","From_Step_No__c":160,"To_Step_No__c":160,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false}]'; 
      String js2 = '[{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":10,"Condition_Type__c":"ZSPM","Calculation_Type__c":"Quantity","Name":"Selling Price Inc MOM","From_Step_No__c":10,"To_Step_No__c":10,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":500,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false,"Amount__c":41666.67},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":20,"Condition_Type__c":"ZVOF","Calculation_Type__c":"Fixed","Name":"MOM","From_Step_No__c":20,"To_Step_No__c":20,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":40,"Condition_Type__c":"ZFIN","Calculation_Type__c":"Fixed","Name":"Freight","From_Step_No__c":40,"To_Step_No__c":40,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":50,"Condition_Type__c":"ZINS","Calculation_Type__c":"Fixed","Name":"Insurance","From_Step_No__c":50,"To_Step_No__c":50,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":60,"Condition_Type__c":"ZPLC","Calculation_Type__c":"Fixed","Name":"Palletization Cost","From_Step_No__c":60,"To_Step_No__c":60,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":70,"Condition_Type__c":"ZLEV","Calculation_Type__c":"Fixed","Name":"legalization Value","From_Step_No__c":70,"To_Step_No__c":70,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":80,"Condition_Type__c":"ZCM2","Calculation_Type__c":"Fixed","Name":"Commission-1","From_Step_No__c":80,"To_Step_No__c":80,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":90,"Condition_Type__c":"ZCM3","Calculation_Type__c":"Fixed","Name":"Commission-2","From_Step_No__c":90,"To_Step_No__c":90,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":100,"Condition_Type__c":"ZSPC","Calculation_Type__c":"Fixed","Name":"Special Pack Charges","From_Step_No__c":100,"To_Step_No__c":100,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":110,"Condition_Type__c":"ZLPC","Calculation_Type__c":"Fixed","Name":"Pack Charges","From_Step_No__c":110,"To_Step_No__c":110,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":120,"Condition_Type__c":"ZCHA","Calculation_Type__c":"Fixed","Name":"Charges","From_Step_No__c":120,"To_Step_No__c":120,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":130,"Condition_Type__c":"ZMIS","Calculation_Type__c":"Fixed","Name":"Miscellaneous Charge","From_Step_No__c":130,"To_Step_No__c":130,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":150,"Condition_Type__c":"ZLTP","Calculation_Type__c":"Fixed","Name":"Local Transport","From_Step_No__c":150,"To_Step_No__c":150,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":160,"Condition_Type__c":"ZFCC","Calculation_Type__c":"Fixed","Name":"Fobbing/Customs chrg","From_Step_No__c":160,"To_Step_No__c":160,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false}]';
      try{  
      addConditionOnOrder.saveOrderCondition(js2);
      }Catch(Exception e){}
   }
    public static testmethod void test2(){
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
        
        Address_Information__c add = new Address_Information__c();
        add.Account__c = ac.id;
        add.Address_Type__c  = 'BP';
        Insert add;
        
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
        
       Enquiry_Condition__c ec = new Enquiry_Condition__c();
       ec.Name = 'T';
       ec.Enquiry__c = Op.id;
       ec.Enquiry_Product__c = Oltm.id;
       ec.Manual_Entry__c = false;
    //   Insert ec;
        
        Condition_Type__c ct = new Condition_Type__c();
        ct.Active__c = true;
        ct.Condition_code__c = 'CT';
        ct.Condition_Desc__c = 'CTD';
        Insert ct;
        
        Condition__c cc = new Condition__c();
        cc.Condition_code__c = ct.id;
        cc.Document_Type__c ='Export';
        Insert cc;
        
        
   
        
        Quote qo = new Quote();
        //qo.Account_Name__c = ac.id;
        qo.Name = 'Sample Quote';
        qo.OpportunityId = Op.id;
        qo.Pricebook2Id = pcb.id; 
       // qo.Account = ac.id;
        qo.ContactId = c.id;
        qo.Status ='Negotiation';
        qo.Quote_Status__c = 'Won';
        insert qo;
    
        qo.Status ='Accepted';
        Update qo;
    
        QuoteLineItem qline = new QuoteLineItem();
        qline.QuoteId = qo.id;
        qline.PricebookEntryId = pbee.id;
        qline.Product2Id = im.id;
        qline.UnitPrice = 200;
        qline.Quantity = 5;
        qline.Sales_UOM__c = Oltm.Sales_UOM__c;
        qline.OpportunityLineItemId = Oltm.id;
        insert qline; 
       
       Quote_Condition__c qc = new Quote_Condition__c();
       qc.Name = 'T';
       qc.Quote__c = qo.id;
       qc.Quote_Product__c = qline.id ;
       qc.Enquiry_Product__c = Oltm.id;
       Insert qc;
        
        Opportunity Oppx = new Opportunity();
        Oppx.id = qo.OpportunityId;
        
        update Oppx;   
        
      Id stExam = Schema.SObjectType.Order.getRecordTypeInfosByName().get('Export').getRecordTypeId();
        Order orh = new Order();
        orh.RecordtypeId= stExam;
        orh.Name= 'Rest';
        orh.Pricebook2Id = pcb.id;
        orh.OpportunityId= Op.id;
        orh.AccountId = ac.id;
        orh.QuoteId = qo.id;
        orh.Status = 'Draft';
        orh.EffectiveDate = System.today()+ 1;
        orh.Exchange_Rate__c = 1;
        insert orh;
        
        OrderItem oline = new OrderItem();
        oline.OrderId = orh.id;
        oline.PricebookEntryId = pbee.id;
        oline.Product2Id = im.id;
        oline.UnitPrice = 200;
        oline.Quantity = 5;
        oline.Sales_UOM__c = Oltm.Sales_UOM__c;
      //  oline.OpportunityLineItemId = Oltm.id;
        insert oline; 
        
       Order_Condition__c oc = new Order_Condition__c();
       oc.Name = 'T';
       oc.Order__c = orh.id;
       oc.Order_Product__c = oline.id;
       oc.Manual_Entry__c = false;
      // Insert oc;    
        
      addConditionOnOrder acc = new addConditionOnOrder();
      addConditionOnOrder.getOrderLine(orh.id);
      try{
      addConditionOnOrder.getOrderCondition(orh.id,oline.id);
      }Catch(Exception e){}
      String js ='[{"Id":"a0qF400000BBlh5IAD","Name":"Selling Price Inc MOM","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":10,"Condition_Type__c":"ZSPM","Calculation_Type__c":"Quantity","Document_Amount__c":600,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh6IAD","Name":"MOM","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":20,"Condition_Type__c":"ZVOF","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh7IAD","Name":"Freight","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":40,"Condition_Type__c":"ZFIN","Calculation_Type__c":"Fixed","Document_Amount__c":10,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh8IAD","Name":"Insurance","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":50,"Condition_Type__c":"ZINS","Calculation_Type__c":"Fixed","Document_Amount__c":15,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlh9IAD","Name":"Palletization Cost","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":60,"Condition_Type__c":"ZPLC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhAIAT","Name":"legalization Value","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":70,"Condition_Type__c":"ZLEV","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhBIAT","Name":"Commission-1","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":80,"Condition_Type__c":"ZCM2","Calculation_Type__c":"Fixed","Document_Amount__c":10,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhCIAT","Name":"Commission-2","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":90,"Condition_Type__c":"ZCM3","Calculation_Type__c":"Fixed","Document_Amount__c":10,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhDIAT","Name":"Special Pack Charges","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":100,"Condition_Type__c":"ZSPC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhEIAT","Name":"Pack Charges","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":110,"Condition_Type__c":"ZLPC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhFIAT","Name":"Charges","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":120,"Condition_Type__c":"ZCHA","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhGIAT","Name":"Miscellaneous Charge","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":130,"Condition_Type__c":"ZMIS","Calculation_Type__c":"Fixed","Document_Amount__c":15,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhHIAT","Name":"Local Transport","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":150,"Condition_Type__c":"ZLTP","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"},{"Id":"a0qF400000BBlhIIAT","Name":"Fobbing/Customs chrg","Order_Product__c":"802F4000001YLTPIA4","Order__c":"801F4000001WS40IAG","Step_No__c":160,"Condition_Type__c":"ZFCC","Calculation_Type__c":"Fixed","Document_Amount__c":0,"Is_SubTotal_Column__c":false,"Manual_Entry__c":true,"CurrencyIsoCode":"USD"}]';
      String js1 = '[{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":10,"Calculation_Type__c":"Quantity","Condition_Type__c":"ZSPM","Name":"Selling Price Inc MOM","From_Step_No__c":10,"To_Step_No__c":10,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":100.23,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false,"Amount__c":8352.5},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":20,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZVOF","Name":"MOM","From_Step_No__c":20,"To_Step_No__c":20,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":40,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZFIN","Name":"Freight","From_Step_No__c":40,"To_Step_No__c":40,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":50,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZINS","Name":"Insurance","From_Step_No__c":50,"To_Step_No__c":50,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":60,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZPLC","Name":"Palletization Cost","From_Step_No__c":60,"To_Step_No__c":60,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":70,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZLEV","Name":"legalization Value","From_Step_No__c":70,"To_Step_No__c":70,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":80,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZCM2","Name":"Commission-1","From_Step_No__c":80,"To_Step_No__c":80,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":90,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZCM3","Name":"Commission-2","From_Step_No__c":90,"To_Step_No__c":90,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":100,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZSPC","Name":"Special Pack Charges","From_Step_No__c":100,"To_Step_No__c":100,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":110,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZLPC","Name":"Pack Charges","From_Step_No__c":110,"To_Step_No__c":110,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":120,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZCHA","Name":"Charges","From_Step_No__c":120,"To_Step_No__c":120,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":130,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZMIS","Name":"Miscellaneous Charge","From_Step_No__c":130,"To_Step_No__c":130,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":150,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZLTP","Name":"Local Transport","From_Step_No__c":150,"To_Step_No__c":150,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Enquiry_Product__c":"00kF4000009bkQgIAI","Enquiry__c":"006F400000IJszaIAD","Step_No__c":160,"Calculation_Type__c":"Fixed","Condition_Type__c":"ZFCC","Name":"Fobbing/Customs chrg","From_Step_No__c":160,"To_Step_No__c":160,"PlusMinus__c":1,"Quantity__c":1,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false}]'; 
      String js2 = '[{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":10,"Condition_Type__c":"ZSPM","Calculation_Type__c":"Quantity","Name":"Selling Price Inc MOM","From_Step_No__c":10,"To_Step_No__c":10,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":500,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false,"Amount__c":41666.67},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":20,"Condition_Type__c":"ZVOF","Calculation_Type__c":"Fixed","Name":"MOM","From_Step_No__c":20,"To_Step_No__c":20,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":40,"Condition_Type__c":"ZFIN","Calculation_Type__c":"Fixed","Name":"Freight","From_Step_No__c":40,"To_Step_No__c":40,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":50,"Condition_Type__c":"ZINS","Calculation_Type__c":"Fixed","Name":"Insurance","From_Step_No__c":50,"To_Step_No__c":50,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":60,"Condition_Type__c":"ZPLC","Calculation_Type__c":"Fixed","Name":"Palletization Cost","From_Step_No__c":60,"To_Step_No__c":60,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":70,"Condition_Type__c":"ZLEV","Calculation_Type__c":"Fixed","Name":"legalization Value","From_Step_No__c":70,"To_Step_No__c":70,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":80,"Condition_Type__c":"ZCM2","Calculation_Type__c":"Fixed","Name":"Commission-1","From_Step_No__c":80,"To_Step_No__c":80,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":90,"Condition_Type__c":"ZCM3","Calculation_Type__c":"Fixed","Name":"Commission-2","From_Step_No__c":90,"To_Step_No__c":90,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":100,"Condition_Type__c":"ZSPC","Calculation_Type__c":"Fixed","Name":"Special Pack Charges","From_Step_No__c":100,"To_Step_No__c":100,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":110,"Condition_Type__c":"ZLPC","Calculation_Type__c":"Fixed","Name":"Pack Charges","From_Step_No__c":110,"To_Step_No__c":110,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":120,"Condition_Type__c":"ZCHA","Calculation_Type__c":"Fixed","Name":"Charges","From_Step_No__c":120,"To_Step_No__c":120,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":130,"Condition_Type__c":"ZMIS","Calculation_Type__c":"Fixed","Name":"Miscellaneous Charge","From_Step_No__c":130,"To_Step_No__c":130,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":150,"Condition_Type__c":"ZLTP","Calculation_Type__c":"Fixed","Name":"Local Transport","From_Step_No__c":150,"To_Step_No__c":150,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false},{"Order_Product__c":"802F4000001YQ1lIAG","Order__c":"801F4000001WVYkIAO","Step_No__c":160,"Condition_Type__c":"ZFCC","Calculation_Type__c":"Fixed","Name":"Fobbing/Customs chrg","From_Step_No__c":160,"To_Step_No__c":160,"PlusMinus__c":1,"Quantity__c":10,"Exchange_Rate__c":0.012,"Document_Amount__c":0,"Is_SubTotal_Column__c":false,"CurrencyIsoCode":"USD","Input__c":0,"Manual_Entry__c":false}]';
      try{  
      addConditionOnOrder.saveOrderCondition(js2);
      }Catch(Exception e){}
        
   }
}