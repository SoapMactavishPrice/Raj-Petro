@Istest
public class Snop_Test {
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

        
        Order orh = new Order();
        orh.Name= 'Rest';
        orh.Ship_to_Party__c= add.id;
        orh.Bill_to_Party__c = add.id;
        orh.Pricebook2Id = pcb.id;
        orh.OpportunityId= Op.id;
        orh.AccountId = ac.id;
        orh.QuoteId = qo.id;
        orh.Status = 'Draft';
        orh.EffectiveDate = System.today()+ 1;
        RecordType rec=[SELECT Id,Name FROM RecordType WHERE DeveloperName='Export' AND sObjectType='Order'];
        orh.RecordTypeId=rec.Id;
        insert orh;
        
        
        Order_Header_Text__c oht = new Order_Header_Text__c();
        oht.Order__c = orh.id;
        oht.Text_ID__c = 'Z005';
        insert oht;
        
        List<OrderItem> oit = new list<OrderItem>(); 
        
        OrderItem oi = new OrderItem();
        oi.OrderId =orh.id;
        oi.PricebookEntryId =pbee.id;
        oi.Quantity =10;
        oi.UnitPrice = 100;
        insert oi;
        
        oit.add(oi);
   
        string odata = (string) JSON.serialize(oit);
        List<string> odata1 = new list<string>();
        odata1.add(odata);
        Partial_Disptach_Qty__c pdq = new Partial_Disptach_Qty__c();
        pdq.Name ='3qty Will be dispacthed on 2024-05-31 00:00:00';
        pdq.Order__c = orh.id;
        insert pdq;
        

       
      Map<String, Object> filter = new Map<String, Object>{
            'SBU1__c' => '',
            'Distribution_Channel__c' => '',
            'Division__c' => '',
            'Plant_Code__c' => '',
            'soStatus' => '',
            'Id' => '801F4000001WWMjIAO',
            'EffectiveDate' => '',
            'Sales_Executive__c' => '',
            'AccountId' => '',
            'Ship_to_Party__c' => '',
            'Sales_District__c' => '',
            'City__c' => '',
            'Material_Group_3__c' => '',
            'Product2Id' => '',
            'First_Date__c' => '',
            'Order_Clearance_Date__c' => '',
            'inspectionOrder' => '',
            'Customer_Raj_Petro_Vehical__c' => '',
            'customerExpectedDate' => ''
            };
                
                
      string js = '[{"Id":"802F4000001YQedIAG","First_Date__c":"2024-05-28","Pending_Volume__c":20,"TotalPrice":3000,"Quantity":20,"Sales_UOM__c":"a03F400000TZvLcIAL","UnitPrice":150,"Product2Id":"01tF4000008K7rBIAS","OrderId":"801F4000001WWEPIA4","Plant_Code__c":"a0bF400000CYzUuIAL","Planning_RM_Confirmation__c":"Yes","Planning_Ready_by_Date__c":"2024-05-29","Planning_Dispatch_Remark__c":"planning dis. test","Planning_Remark__c":"planning rm test","Logistics_Vehicle_Placement_Date__c":"2024-05-29","Logistics_Remark__c":"logistics test","Cust_ETA__c":"2024-05-25","SAP_Line_No__c":10,"Sales_UOM__r":{"Name":"NOS","Id":"a03F400000TZvLcIAL"},"Product2":{"Name":"KYROS LUBRITEK AP00","ProductCode":"000000000400013447","Id":"01tF4000008K7rBIAS"},"Plant_Code__r":{"Name":"1000","Plant_Code_Name__c":"Raj Petro Specialities-Manali","Id":"a0bF400000CYzUuIAL"},"Name":"KYROS LUBRITEK AP00 (000000000400013447)","edit_record":true}]';          
      
      string datalist = '[{"index":1,"Id":"create-1","Disptach_Qty__c":null,"Planning_Ready_by_Date__c":null,"Planning_Dispatch_Remark__c":null}]';
          
        
      Snop sno = new Snop();
      Snop.getSOData(orh.id,rec.name);
      Snop.getSearchSOData(odata1,JSON.serialize(filter),rec.Name);
    //  Snop.getSOLineItem(odata);
      Snop.getSOLineItem(odata1);
      Snop.getSOLineItems(odata1,filter);
      Snop.saveline(js);  
      Snop.savePartialDisptach(orh.id,oi.id,datalist);
      Snop.getPartialData(orh.id,oi.id);
      Snop.getDisptachList(datalist);
      Snop.removeALlPartialData(orh.id,oi.id);
      Snop.removeRowPartialData(pdq.id);
   }

}