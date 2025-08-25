@IsTest
public class OrderChecklistTrigger_Test {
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
        
        
        Enquiry_Checklist__c ec = new Enquiry_Checklist__c();
        ec.Name = 'Rest';
        ec.Type__c = 'C';
        ec.Active__c = true;
        ec.Enquiry__c = Op.id;
        Insert ec;
    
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
        
        Checklist_Master__c cm = new Checklist_Master__c();
        cm.Name = 'Rest';
        cm.Active__c = true;
        insert cm;
        
        Id clinicRecordTypeId = Schema.SObjectType.Order.getRecordTypeInfosByName().get('Export').getRecordTypeId();
        system.debug('clinicRecordTypeId==>'+clinicRecordTypeId);
        
        Order orh = new Order();
        orh.Name= 'Rest';
        orh.Pricebook2Id = pcb.id;
        orh.OpportunityId= Op.id;
        orh.AccountId = ac.id;
        orh.QuoteId = qo.id;
        orh.Status = 'Draft';
        orh.EffectiveDate = System.today()+ 1;
        orh.RecordTypeId = clinicRecordTypeId;
        orh.Customer_Raj_Petro_Vehical__c = 'Customer';
        insert orh;
        
        Order_Checklist__c oc = new Order_Checklist__c();
        oc.Name = 'CUSTOMER VEHICLE';
        oc.Type__c = 'C';
        oc.Active__c = true;
        oc.Order__c = orh.id;
        Insert oc;
        
        Id clinicRecordTypeId1 = Schema.SObjectType.Order.getRecordTypeInfosByName().get('Direct').getRecordTypeId();
        system.debug('clinicRecordTypeId1==>'+clinicRecordTypeId1);
        
        Order orh1 = new Order();
        orh1.Name= 'Rest';
        orh1.Pricebook2Id = pcb.id;
        orh1.OpportunityId= Op.id;
        orh1.AccountId = ac.id;
        orh1.QuoteId = qo.id;
        orh1.Status = 'Draft';
        orh1.EffectiveDate = System.today()+ 1;
        orh1.RecordTypeId = clinicRecordTypeId1;
        orh1.Customer_Raj_Petro_Vehical__c = 'Raj Petro';
        orh1.Inspection_Required__c = false;
        insert orh1;
        
        Order_Checklist__c oc1 = new Order_Checklist__c();
        oc1.Name = 'INSPECTION REQUIRED';
        oc1.Type__c = 'C';
        oc1.Active__c = true;
        oc1.Order__c = orh.id;
        oc1.Checked__c = true;
        Insert oc1;
        
    }
  
}