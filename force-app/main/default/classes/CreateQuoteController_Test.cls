@IsTest(SeeAllData=True)
public class CreateQuoteController_Test {
    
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
        add.Name = 'Bill To Mumbai';
        add.Address_Type__c = 'BP';
        add.Account__c = ac.id;
        Insert add;
        
        Address_Information__c add1 = new Address_Information__c();
        add1.Name = 'Ship To Mumbai';
        add1.Address_Type__c = 'SP';
        add1.Account__c = ac.id;
        Insert add1;
        
        Opportunity Op = new Opportunity();
        Op.Pricebook2Id = pcb.id;
        Op.Name = 'Test OPP';
        Op.StageName = 'New';
        Op.CloseDate = System.today()+ 1;
        Op.ContactId = c.id;
        Op.AccountId = ac.id;
        op.Port_of_Destination__c = 'Dubai';
        op.Country__c = 'IN';
        op.Bill_to_Party__c =add.id;
        op.Ship_to_Party__c =add1.id;
        op.Contact_Name__c = c.id;
        Insert Op;
        
        Update ac;
        
       // Op.StageName = 'Closed Won';
        Update op;

        OpportunityLineItem Oltm = new OpportunityLineItem();
        Oltm.OpportunityId = Op.id;
        Oltm.Sales_UOM__c = bu.id;
        Oltm.UnitPrice = 200;
        //Oltm.Tax_Code__c = tc.id;
        Oltm.Discount = 10;
        Oltm.Product2Id = im.id;
        //Oltm.PricebookEntryId = standardPrice.id;
        Oltm.PricebookEntryId = pbee.id;
        Oltm.Quantity = 10;
       // Oltm.TotalPrice = 2000;
        insert Oltm;
        
        Enquiry_Condition__c ec = new Enquiry_Condition__c();
        ec.name = 'Test';
        ec.Enquiry__c = op.id;
        ec.Enquiry_Product__c = Oltm.id;
        Insert ec;
        
        Enquiry_Condition_Type_Line_Item_wise__c  ectli = new Enquiry_Condition_Type_Line_Item_wise__c();
        ectli.name = 'Test';
        ectli.Enquiry_Product__c = Oltm.id;
        Insert ectli;
        
        Enquiry_Scheduling_Line_Item_wise__c esli= new Enquiry_Scheduling_Line_Item_wise__c();
        esli.Enquiry_Product__c = Oltm.id;
        Insert esli;
        
        Enquiry_Header_Partner_Function__c ehpf= new Enquiry_Header_Partner_Function__c();
        ehpf.name = 'Test';
        ehpf.Enquiry__c = op.id;
        Insert ehpf;
        
        Enquiry_Header_Text__c eht= new Enquiry_Header_Text__c();
        eht.Enquiry__c = op.id;
        eht.Text_ID__c = 'Z001';
        Insert eht;
        
        Enquiry_Header_Special_Instruction__c ehsi= new Enquiry_Header_Special_Instruction__c();
        ehsi.Enquiry__c = op.id;
        Insert ehsi;
        
        Enquiry_Checklist__c ecli= new Enquiry_Checklist__c();
        ecli.name = 'Test';
        ecli.Enquiry__c = op.id;
        Insert ecli;
        
        Enquiry_Detail_Text__c edt= new Enquiry_Detail_Text__c();
        edt.Enquiry_Product__c = Oltm.id;
        Insert edt;

        
        Quote qo = new Quote();
        //qo.Account_Name__c = ac.id;
        qo.Name = 'Sample Quote';
        qo.OpportunityId = Op.id;
        qo.name = 'QUO-'+Op.Name;
        op.Country__c = 'IN';
        qo.Pricebook2Id = pcb.id; 
        // qo.Account = ac.id;
        qo.ContactId = Op.ContactId;
        // qo.Status ='';
        qo.Email = Op.Contact_Name__r.Email;
        qo.Phone = Op.Contact_Name__r.Phone;
        qo.Fax = Op.Contact_Name__r.Fax;
        insert qo;
        
        QuoteLineItem qline = new QuoteLineItem();
        qline.QuoteId = qo.id;
        qline.PricebookEntryId = pbee.id;
        qline.Product2Id = im.id;
        qline.UnitPrice = 200;
        qline.Quantity = 10;
        qline.Sales_UOM__c = Oltm.Sales_UOM__c;
        qline.OpportunityLineItemId = Oltm.id;
        insert qline; 
        
        ApexPages.currentPage().getParameters().put('Id',Op.id);
        CreateQuoteController co = new CreateQuoteController();
        co.pid = Op.id;
        co.opt = op;
       // co.CreateQuoteController();
       // co.getOpportunityAccount();
       // co.getOpportunityContact();
       // co.getOpportunityContract();
        co.getOpportunity();
        co.getOpportunityProduct();
        co.getEnquiryCondtion();
        co.getOpportunity();
        co.getEnquiryCondtionLIW();
        co.getEnquirySheduling();
        co.getDetailText();
        co.getChecklist();
        co.getEHSIList();
        co.getEHTList();
        co.getEHPFList();
      //  co.CreateQuoteController();
       // co.createQuoteProduct();
        co.createQuoteProduct(qo,new List<OpportunityLineItem>{Oltm});
        co.createEnquiryCondition(qo,new List<Enquiry_Condition__c>{ec});
        co.createEnquiryConditionLIW(qo,new List<Enquiry_Condition_Type_Line_Item_wise__c>{ectli});
        co.createEnquiryScheduling(qo,new List<Enquiry_Scheduling_Line_Item_wise__c>{esli});
        co.createDetailText(qo,new List<Enquiry_Detail_Text__c>{edt});
        co.createChecklist(qo,new List<Enquiry_Checklist__c>{ecli});
        co.createEHSIlist(qo,new List<Enquiry_Header_Special_Instruction__c>{ehsi});
        co.createEHTlist(qo,new List<Enquiry_Header_Text__c>{eht});
        co.createEHPFlist(qo,new List<Enquiry_Header_Partner_Function__c>{ehpf});
        co.CreateQuoteFromOppo();
        co.CreateQuoteController();
    }
}