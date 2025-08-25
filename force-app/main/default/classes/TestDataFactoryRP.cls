@istest
public with sharing class TestDataFactoryRP {

    public static User createUser(Boolean flag){

        User u = new User(
            ProfileId = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id,
            lastName = 'D_Last',
            Email = 'puser000@amam.com',
            Username = 'puser000@ama.com' + System.currentTimeMillis(),
            CompanyName = 'Fine',
            Title = 'dev',
            Alias = 'fined',
            TimeZoneSidKey = 'America/Los_Angeles',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US'
            
        );
        if(flag){
            insert u;
        }
        return u;
    }
    
      public static Company_Master__c createCompanyMaster(Boolean flag) {
        
        Company_Master__c cm = new Company_Master__c();
        cm.Name ='Comapny 1';
        cm.Company_Address__c='Address of company';
        cm.Company_State__c='13 :- Maharashtra';
        cm.Email__c='email@test.com';
        cm.Facebook__c='www.face.com';
        cm.Fax__c='3265418';
        cm.Phone_1__c='78888888';
        cm.Website__c='www.urltest.com';
        cm.Factory_Region__c='India';
        
        if(flag){
            insert cm;
        }
        return cm;
    }
    
    public static 	Account  createAccount(Boolean flag) {
        	Account acc = new Account();
       acc.Name='Comapny 1';
       acc.Account_Group__c='Domestic Customer';

        if(flag){
            insert acc;
        }
        return acc;
    }
   
    Public static HSN_Master__c creatHSNmaster(Boolean flag){
        HSN_Master__c hsn = new HSN_Master__c();
        hsn.Active__c  =True;
        hsn.SAP_HSN_Code__c='39239090';
        hsn.Name='632541';
        
        if(flag){
            insert hsn;
        }
        return hsn;
        
    }
    Public static Base_UOM_Master__c creatBaseUOMMaster(Boolean flag){
        Base_UOM_Master__c bum =new Base_UOM_Master__c();
        bum.Base_Code__c='123';
        bum.Name='KG';
        bum.Type__c='Base UOM';
        if(flag){
            insert bum;
        }
        return bum;
    }
    
    public static UOM_Master__c cerateUOMMaster(Boolean flag){
        UOM_Master__c um = new UOM_Master__c();
        um.Name='Sqm';
        um.UOM_Group_Description__c='SQUARE METERS';
        if(flag){
            insert um;
        }
        return um;
    }
    
    
    Public static Plant_Code__c  createplantcode(Boolean flag){       
        Plant_Code__c pc =new Plant_Code__c();
        pc.Plant_Code_Name__c='Mumbai';
        pc.Name='P-01';        
        
        if(flag){
            insert pc;
        }
        return pc;
    }
    
    Public static Campaign creatCampaign(Boolean flag){
        Campaign c =new Campaign();
        c.Name='Test';
        c.IsActive=True;
        //c.CurrencyIsoCode='INR';
        c.Status='Planned';
        if(flag){
            insert c;
        }
        return c;
    }
    
    public static Sales_Organisation__c createSalesOrganisation(Boolean flag){
        Sales_Organisation__c so = new Sales_Organisation__c();
        //so.CurrencyIsoCode='INR - Indian Rupee';
        so.Name='3000';
        so.Sales_Org_Name__c='Domestic';
        if(flag){
            insert so;
        }
        return so;
    }
    
    Public static Division__c creatDivision (string SalesOrganisationid, Boolean flag){
        Division__c d = new Division__c();
        d.Division_Code__c='Test 1';
        d.Sales_Organisation__c=SalesOrganisationid;
        if(flag){
            insert d;
        }
        return d;
    }
    
   
    Public static Distribution_Channel__c creatDistributionChannel(String Divisionid, Boolean flag){
        Distribution_Channel__c dc =new Distribution_Channel__c();
        dc.Distribution_Code__c='40';
        dc.Name='STO';
        dc.Division__c=Divisionid;
        if(flag){
            insert dc;
        }
        
       return dc;
    }
    
    Public static Lead creatLead(String DistributionChannelid,string Divisionid,string SalesOrganisationid, Boolean flag){
        Lead l = new Lead();
        l.any_other_document_pls_specify__c='Adhar';
        l.Approval_Status__c='Approved';
        l.LastName='Test';
        l.Company='Test2';
        l.Distribution_Channel__c=DistributionChannelid;
        l.Division__c=Divisionid;
        l.Sales_Organisation__c=SalesOrganisationid;
        if(flag){
            insert l;
        }
        return l;
        
    }
    
    Public static Address_Information__c createAddressInformation(String Accountid,String Leadid,Boolean flag){
        Address_Information__c ai =new Address_Information__c();
        ai.Account__c=Accountid;
        ai.Address_Type__c='Bill To';
        ai.Country__c='IN :-India';
        ai.Lead__c=Leadid;
        ai.District__c='Kanyakumari';
        if(flag){
            insert ai;
        }
        return ai;
    }
    
  /*  public static Pricebook2 createPricebook2(Boolean flag){
        Pricebook2 pri = new Pricebook2();
        pri.IsActive = true;
        pri.Description = 'test';
        pri.Name = 'Standard Price Book';
        pri.Valid_From__c = Date.today().addDays(5);
        pri.Valid_To__c = Date.today().addDays(6);
        if(flag)
        {insert pri;}
        
        return pri;            
             
    }
    
     public static PricebookEntry createPricebookEntry(string createPricebook2id, Boolean flag){
        PricebookEntry pre = new PricebookEntry();
        pre.pricebook2Id = createPricebook2id;
        pre.IsActive = true;
        if(flag)
        {insert pre;}
        
        return pre;            
    } */
    
    Public static Item_Group_Master__c creatItemGroupMaster(Boolean flag){
        Item_Group_Master__c igm = new Item_Group_Master__c();
        igm.Item_Group_Code__c='123';
        igm.Name='Geonet';
        if (flag){
            insert igm;
        }
        return igm;
    }
   
    Public static Contract creatContract(string Accountid,Boolean flag){
        Contract cn =new Contract();
        cn.AccountId=Accountid;
       // cn.Pricebook2Id=Pricebook2id;
        cn.Status='Draft';
       // cn.OwnerExpirationNotice='days';
        if(flag){
            insert cn;
        }
       return cn; 
        
    }
    
    
    public static Customer_Sales_Area__c creatCustomerSalesArea(string Accountid,Boolean flag){
        Customer_Sales_Area__c cs =new Customer_Sales_Area__c();
        cs.Account__c=Accountid;
        if(flag){
            insert cs;
        }
        return cs;
    }
    
    Public static Customer_Sales_Area_Line_Item__c creatCustomerSalesAreaLineItem(string Accountid,Boolean flag){
        Customer_Sales_Area_Line_Item__c csl = new Customer_Sales_Area_Line_Item__c();
        csl.Account__c=Accountid;
        if (flag){
            insert csl;
        }
        return csl;
    }
    
    public static Account_Customer_Division__c creatAccountCustomerDivision(string 	Divisionid,string CustomerSalesAreaid, Boolean flag){
        Account_Customer_Division__c acd =new Account_Customer_Division__c();
        acd.Customer_Sales_Area_Line_Item__c=CustomerSalesAreaid;
        acd.Division__c=Divisionid;
        if(flag){
            insert acd;
        }
        return acd;
    }
    
    public static Account_Distribution_Channel__c creatAccountDistributionChannel(string AccountCustomerDivisionid,string DistributionChannelid, string Accountid,Boolean flag){
        Account_Distribution_Channel__c adc =new Account_Distribution_Channel__c();
        adc.Account__c=Accountid;
        adc.Account_Customer_Division__c=AccountCustomerDivisionid;
        adc.Distribution_Channel__c=DistributionChannelid;
        if(flag){
            insert adc;
        }
        return adc;
    }
     Public static Opportunity creatOpportunity (string SalesOrganisationid,string Campaignid,string plantcodid,string Divisionid,string AccountCustomerDivisionid,string DistributionChannelid,string CustomerSalesAreaLineItemid,string Contracid,string AddressInformationid, string Accountid,string AccountDistributionChannelid,Boolean flag){
        Opportunity o =new Opportunity();
        o.Name='Sourav';
        o.Account_Distribution_Channel__c=AccountDistributionChannelid;
        o.AccountId=Accountid;
        o.Bill_to_Party__c=AddressInformationid;
        o.ContractId=Contracid;
        o.Customer_Sales_Area_Line_Item__c=CustomerSalesAreaLineItemid;
        o.Distribution_Channel__c=DistributionChannelid;
        o.Div__c=AccountCustomerDivisionid;
        o.Division__c=Divisionid;
        o.StageName='Needs Analysis';
        o.Plant_Code__c=plantcodid;
        o.CloseDate=Date.today().addDays(21);
       // o.Pricebook2Id=Pricebook2id;
        o.CampaignId=Campaignid;
        o.Sales_Organisation__c=SalesOrganisationid;
       // o.Ship_to_Party__c=AddressInformationid;
        //o.SyncedQuoteId=Quoteid;
         if(flag){
             insert o;
         }
         return o;
    }
    
    Public static Quote creatQuote (string Opportunityid,string Accountid,string AddressInformationid,string Divisionid,string DistributionChannelid, Boolean flag){
        Quote q =new Quote();
        //q.AccountId=createAccount.id;
        q.Name='Test';
        q.OpportunityId=Opportunityid;
        q.Bill_to_Party__c=AddressInformationid;
        q.Company_Master__c=createCompanyMaster(True).id;
        q.Division__c=Divisionid;
        q.Distribution_Channel__c=DistributionChannelid;
        if(Flag){
            insert q;
        }
        return q;
    }
    
    public static Product2 creatProduct(string ItemGroupMasterid,string UOMMasterid,string SalesOrganisationid,string plantcodeid,string HSNmasterid,string Divisionid,string DistributionChannelid,string BaseUOMMasterid,Boolean flag){
        Product2 p = new Product2();
        p.Name='Product 6';
        p.IsActive=True;
        p.Base_UOM__c=BaseUOMMasterid;
        p.List_Price_MRP_Price__c = 220;
        p.Distribution_Channel__c=DistributionChannelid;
        p.Division__c=Divisionid;
        p.HSN_Code__c=HSNmasterid;
        p.Item_Group__c=ItemGroupMasterid;
        p.Plant_Code__c=plantcodeid;
        p.Sales_Organisation__c=SalesOrganisationid;
        p.Sales_UOM__c=BaseUOMMasterid;
        p.UOM_Master__c=UOMMasterid;
        if(flag){
            insert p;
        }
        return p;
    }
    
     public static Product2 creatProduct2(string ItemGroupMasterid,string UOMMasterid,string SalesOrganisationid,string plantcodeid,string HSNmasterid,string Divisionid,string DistributionChannelid,string BaseUOMMasterid,Boolean flag){
        Product2 p2 = new Product2();
        p2.Name='Product 6';
        p2.IsActive=True;
        p2.Base_UOM__c=BaseUOMMasterid;
        p2.List_Price_MRP_Price__c = 220;
        p2.Distribution_Channel__c=DistributionChannelid;
        p2.Division__c=Divisionid;
        p2.HSN_Code__c=HSNmasterid;
        p2.Item_Group__c=ItemGroupMasterid;
        p2.Plant_Code__c=plantcodeid;
        p2.Sales_Organisation__c=SalesOrganisationid;
        p2.Sales_UOM__c=BaseUOMMasterid;
        p2.UOM_Master__c=UOMMasterid;
        if(flag){
            insert p2;
        }
        return p2;
    }
    
      
    
    Public static OpportunityLineItem creatOpportunityLineItem(string BaseUOMMasterid,string plantcodeid,string Product2id,string HSNmasterid,string Opportunityid,Boolean flag){
        OpportunityLineItem oli = new OpportunityLineItem();
        oli.OpportunityId=Opportunityid;
        oli.Quantity=10;
        oli.HSN_Code__c=HSNmasterid;
        oli.Product2Id=Product2id;
        oli.Plant_Code__c=plantcodeid;
        oli.Sales_UOM__c=BaseUOMMasterid;
        oli.TotalPrice=1563;
        if (flag){
            insert oli;
        }
        return oli;
    }
    
    public static Base_UOM_Master__c createBaseUomMaster(Boolean flag){
    Base_UOM_Master__c bu = new Base_UOM_Master__c();
        bu.Name = 'KG1ksd';
        bu.Base_Code__c = 'KG1ksd';
         if (flag){
            insert bu;
        }
        return bu;
}
    
    public static Conversion_factor_for_Sales__c createConversionFactorForSales(string buid, Boolean flag){
        Conversion_factor_for_Sales__c MUG = new Conversion_factor_for_Sales__c();
        MUG.Base_UOM__c =buid;
        MUG.Base_Qty__c = 10;
        MUG.Alt_Quantity__c = 10;
        MUG.Alt_UOM__c = buid; 
        if (flag){
            insert MUG;
        }
        return MUG;
   }
    
    
     public static Enquiry_Checklist__c createEnquiryCheckList(string oid, Boolean flag){
       Enquiry_Checklist__c ec = new Enquiry_Checklist__c();
        ec.Name = 'Rest';
        ec.Type__c = 'Commercial Check List';
        ec.Active__c = true;
        ec.Enquiry__c = oid;
        if (flag){
            insert ec;
        }
        return ec; 
    }
    public static QuoteLineItem createQuoteLineItem(string qoid, string standardPriceid, string imid, string  Oltmid, Boolean flag){
    QuoteLineItem qline = new QuoteLineItem();
        qline.QuoteId = qoid;
        qline.PricebookEntryId = standardPriceid;
        qline.Product2Id = imid;
        qline.UnitPrice = 200;
        qline.Quantity = 5;
        //qline.Sales_UOM__c = Oltm.Sales_UOM__c;
        qline.OpportunityLineItemId = Oltmid;
        if(Flag){
            insert qline;
        }
        return qline;
    }
    
    public static Order createOrder(string Accountid, string pcbid, string Opportunityid, string qoid, Boolean flag){
        Order orh = new Order();
        orh.Name= 'Rest';
        orh.Pricebook2Id = pcbid;
        orh.OpportunityId= Opportunityid;
        orh.AccountId = Accountid;
        orh.QuoteId = qoid;
        orh.Status = 'Draft';
        orh.EffectiveDate = System.today()+ 1;
        if(flag){
            insert orh;
        }
           return orh;
    }
        
    
    public static OrderItem createOrderItem(string orhid, string buid, string imid, string pbeeid,Boolean flag){
        OrderItem oi = new OrderItem();
         oi.OrderId = orhid;
        oi.Sales_UOM__c = buid;
        //Oltm.Tax_Code__c = tc.id;
        //oi.Discount = 10;
        oi.Product2Id = imid;
        //Oltm.PricebookEntryId = standardPrice.id;
        oi.PricebookEntryId = pbeeid;
        oi.Quantity = 5;
        //oi.TotalPrice = 2000;
        oi.UnitPrice = 2000;
        if(flag){
            insert oi;
        }
        return oi;
    }
    
    public static Checklist_Master__c createCheckListMaster(Boolean flag){
    Checklist_Master__c cm = new Checklist_Master__c();
        cm.Name = 'Rest';
        cm.Active__c = true;
        if(flag){
            insert cm;
        }
        return cm;
    }
    
    public static Order_Checklist__c createOrderCheckList(string orhid,Boolean flag){
    Order_Checklist__c oc = new Order_Checklist__c();
        oc.Name = 'Rest';
        oc.Type__c = 'Commercial Check List';
        oc.Active__c = true;
        oc.Order__c = orhid;
        if(flag){
            Insert oc;
        }
        return oc;
    }
    
    
}