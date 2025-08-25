@istest
public class AddProductOnOpty_Test {
    public static testMethod void addProducttest() {
        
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
        
     /*   Discount_Group__c DG = new Discount_Group__c();
        DG.Account_Name__c  = ac.id;
        DG.Status__c = True;
        insert DG; */
        
       /* Item_Group__c igg = new Item_Group__c();
        igg.Item_Group_Master__c = ig.id;
        igg.Max_Free_Qty__c = 100;
        igg.Free_Qty__c = 70;
        igg.Discount_Group__c = DG.id;
        //ig.Name = 'Test Group';
        insert igg; */
        
    /*    UOM_Group__c ug = new UOM_Group__c();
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
        
         Condition_Type__c ct = new Condition_Type__c();
         ct.Active__c = true;
      //   ct.Name = 'Test';
         Insert ct;
         
         Condition__c cc = new Condition__c();
         cc.Condition_code__c = ct.id;
         cc.Document_Type__c  = 'Export';
         Insert cc;
         
         Enquiry_Condition__c ec = new Enquiry_Condition__c();
         ec.Name = 'Test';        
         ec.Enquiry__c = op.id;
         ec.Enquiry_Product__c = Oltm.id;
         Insert ec;
        
        String acctben=im.name;
        
        ApexPages.currentPage().getParameters().put('id',op.id);
        Test.StartTest();
        AddProductOnOpty p1 = new AddProductOnOpty();
        
        
        p1.oppty = op;
        p1.pid = im.id;
        p1.rid = op.id;
        p1.uom = bu.id;
        p1.qty = '10';
        p1.Related = 'All';
        p1.noOfRec = 10;
        p1.totalRec = 20;
        p1.showList = false;
        p1.showForm = true;
        p1.pageNo = 1;
        p1.isFirst =  false;
        p1.SearchText='sample';
        
        //wrapProduct.pricebookentry = pbee;
        
        Map<string,string> gf =new Map<string,string>();
      //  gf.put(ug.Alt_UOM__c,ug.Alt_UOM__c);
        
        Map<id,id> SelectPro =new Map<id,id>();
        SelectPro.put(pbee.id, pbee.id);
        
        
        
        list<OpportunityLineItem> oo = new  list<OpportunityLineItem>();
        list<OpportunityLineItem> olt = new  list<OpportunityLineItem>(); 
        // olt.add(Oltm);
        
        p1.bLineList = oo;
        
        // p1.getUnitPrice(pcb.id, im.id, bu.id);
        // p1.getdisc();
        //p1.Search();
        //p1.offset =0;
        for(AddProductOnOpty.wrapProduct wrpp : p1.wrapList )
        {
            wrpp.isChecked = True;
            wrpp.pro = pbee;
            
        }
        p1.Search();
        p1.nextPage();
        p1.prePage();
        // p1.AddRec();
        try{
            p1.saveRec();
        }Catch(Exception e){}
        p1.AddRec();
        
        p1.getdisc();
      //  p1.getUnitPrice(pcb.id, im.id, bu.id);
        p1.cancel();  
        p1.copyRow();
        try{
            p1.deleteRow();
        }Catch(Exception e){}
        AddProductOnOpty addprod = new AddProductOnOpty();
        addprod.sap = new List<Sales_Area_and_Plant__c>();
        List<SelectOption> options = addprod.saplist;
        Test.StopTest(); 
        
    }
    
     public static testMethod void addProducttest1() {
        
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
        // MUG.Base_UOM__c = bu.id;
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
     //   im.Pricing_UOM__c = bu.id;
        im.IsActive = True;
        im.Sales_UOM__c = bu.Id;
     //   im.Inventory_UOM_Name__c = bu.id;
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
      //  im2.Inventory_UOM_Name__c = bu.id;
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
       // ac.State_Code__c = 'MUM12';
      //  ac.Active__c= true;
        insert ac;
        
        contact c = new contact();
        c.AccountId = ac.id;
       // c.Primary__c = true;
        c.LastName = 'test';
        //c.Name = 'test Contact';
        insert c;
        
     /*   Discount_Group__c DG = new Discount_Group__c();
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
         
         Condition_Type__c ct = new Condition_Type__c();
         ct.Active__c = true;
      //   ct.Name = 'Test';
         Insert ct;
         
         Condition__c cc = new Condition__c();
         cc.Condition_code__c = ct.id;
         cc.Document_Type__c  = 'Export';
         Insert cc;
         
         Enquiry_Condition__c ec = new Enquiry_Condition__c();
         ec.Name = 'Test';        
         ec.Enquiry__c = op.id;
         ec.Enquiry_Product__c = Oltm.id;
         Insert ec;
         
        String acctben=im.name;
        
        ApexPages.currentPage().getParameters().put('id',op.id);
        Test.StartTest();
        AddProductOnOpty p1 = new AddProductOnOpty();
        
        
        p1.oppty = op;
        p1.pid = im.id;
        p1.rid = op.id;
        p1.uom = bu.id;
        p1.qty = '10';
        p1.Related = 'Ar wire';
        p1.noOfRec = 10;
        p1.totalRec = 20;
        p1.showList = false;
        p1.showForm = true;
        p1.pageNo = 1;
        p1.isFirst =  false;
        p1.SearchText='sample';
        
        //wrapProduct.pricebookentry = pbee;
        
        Map<string,string> gf =new Map<string,string>();
     //   gf.put(ug.Alt_UOM__c,ug.Alt_UOM__c);
        
        Map<id,id> SelectPro =new Map<id,id>();
        SelectPro.put(pbee.id, pbee.id);
        
        
        
        list<OpportunityLineItem> oo = new  list<OpportunityLineItem>();
        list<OpportunityLineItem> olt = new  list<OpportunityLineItem>(); 
        // olt.add(Oltm);
        
        p1.bLineList = oo;
        
        // p1.getUnitPrice(pcb.id, im.id, bu.id);
        // p1.getdisc();
        //p1.Search();
        //p1.offset =0;
        for(AddProductOnOpty.wrapProduct wrpp : p1.wrapList )
        {
            wrpp.isChecked = True;
            wrpp.pro = pbee;
            
        }
        p1.Search();
        p1.nextPage();
        p1.prePage();
        // p1.AddRec();
        try{
            p1.saveRec();
        }Catch(Exception e){}
        p1.AddRec();
        p1.copyRow();
        p1.getdisc();
     //   p1.getUnitPrice(pcb.id, im.id, bu.id);
        p1.cancel();  
        
        Test.StopTest(); 
        
    }
    
}