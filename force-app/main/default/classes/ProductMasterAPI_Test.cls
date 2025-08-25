@IsTest
public class ProductMasterAPI_Test {
public static testmethod void test1(){
       Test.startTest();
    
        Distribution_Channel__c dc = new Distribution_Channel__c();
        dc.Name = '10';
        dc.Distribution_Code__c = '10';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = '31';
        dv.Division_Code__c = '31';
        Insert dv;
    
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = '1000';
        so.Sales_Org_Name__c = '1000';
        Insert so;
        
        Plant_Code__c pc = new Plant_Code__c();
        pc.Name = '3000';
        pc.Plant_Code_Name__c = '3000';
        Insert pc;
       
        HSN_Master__c hm = new HSN_Master__c();
        hm.Name = '29152100';
        Insert hm;
    
        UOM_Master__c um = new UOM_Master__c();
        um.Name = 'Test 1';
        um.UOM_Group_Description__c = 'Piece 12*51';
        //um.CurrencyIsoCode = 'INR-Indian Rupee';
        insert um;
        
        Base_UOM_Master__c bu = new Base_UOM_Master__c();
        bu.Name = 'L';
        bu.Base_Code__c = 'L';
        bu.Type__c = 'Base UOM';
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
        ig.Name = 'RM0322';
        ig.Item_Group_Code__c = 'RM0322';
        insert ig;
        
        Product2 im = new Product2();
        im.Name = 'ITM2sdfgsdf5456';
        im.ProductCode = '000000000100000001';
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
        pcb.Name = 'Raj Petro Export Price Book';
        pcb.IsActive = true ;
        pcb.Description = 'Raj Petro Export Price Book';
        insert pcb;
     
        
        Pricebook2 pcb2 = new Pricebook2();
        pcb2.Name =  'Raj Petro Domestic Price Book';
        pcb2.IsActive = true ;
        pcb2.Description =  'Raj Petro Domestic Price Book';
        insert pcb2;
    
        Id pricebookId = Test.getStandardPricebookId(); 
        Pricebook2 standardPricebook = new Pricebook2(
        Id = pricebookId,
        IsActive = true
         );
       update standardPricebook;
        
        PricebookEntry pbee = new PricebookEntry();
        pbee.Pricebook2Id = pcb.id;
        pbee.Pricing_UOM__c = bu.id;
        pbee.Product2Id = im.id;
        pbee.UnitPrice = im.List_Price_MRP_Price__c;
        pbee.Base_Price__c = 200;
        pbee.IsActive = TRUE;
        
        insert pbee; 
    
        Plant_Extension__c px = new Plant_Extension__c();
        px.Item_Master__c = im.id;
        px.Plant_Code__c = pc.id;
        Insert px;
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/productMaster/';

      //  string js = '[{"TYPE":"M","SFDC_ID":"01tF4000008aVbGIAU","ITEM_NUMBER":"000000000100000001","ITEM_DESCRIPTION":"AD - ACETIC ACID","DISPLAY_NAME":"AD - ACETIC ACID","ITEM_GROUP":"RM0322","ITEM_TYPE":"ROH","BASE_UOM":"KG","OLD_MATERIAL_CODE":"AD0132            ","SALES_ORGANISATION":"1000","DISTRIBUTION_CHANNEL":"10","DIVISION":"31","SALES_UOM":"L","PLANT_CODE":"3000","PROD_HIERACHY":"","GENITEMCATGROUP":"NORM","GROSS_WT":0,"NET_WT":0,"WT_UOM":"KG","VOLUME":0,"SIZE_DIMENSIONS":"","ITEM_TYPE_C":"Raw materials","MATERIAL_GROUP_1":"","MATERIAL_GROUP_1_C":"","MATERIAL_GROUP_2":"","MATERIAL_GROUP_2_C":"","MATERIAL_GROUP_3":"","MATERIAL_GROUP_3_C":"","MATERIAL_GROUP_4":"","MATERIAL_GROUP_4_C":"","MATERIAL_GROUP_5":"","MATERIAL_GROUP_5_C":"","MATERIAL_FREIGHT_GROUP":"","MATERIAL_FREIGHT_GROUP_C":"","LIST_PRICE_MRP_PRICE":0,"HSN_CODE":"29152100","LEAD_TIME":0,"PRODUCT_STATUS":"KCVEDLQBGZX","PLANT_EXTENTION":[{"SFDC_ID":"","ITEM_NUMBER":"000000000100000001","PLANT_CODE":"3000","TOTAL_STOCK":76.574}],"SALES_AREA":[{"SFDC_ID":"","ITEM_NUMBER":"000000000100000001","SALES_ORGANISATION":"1000","DISTRIBUTION_CHANNEL":"10","DIVISION":"31"}],"CONV_FACT_SALE":[{"SFDC_ID":"","ALT_QUANITTY":1,"ALT_UOM":"KG","BASE_QTY":1,"BASE_UOM":"KG","ITEM_NUMBER":"000000000100000001","IS_DEFAULT":""}]}]';
        string js = '[{"TYPE":"M","SFDC_ID":"'+im.id+'","ITEM_NUMBER":"000000000100000001","ITEM_DESCRIPTION":"AD - ACETIC ACID","DISPLAY_NAME":"AD - ACETIC ACID","ITEM_GROUP":"RM0322","ITEM_TYPE":"ROH","BASE_UOM":"KG","OLD_MATERIAL_CODE":"AD0132            ","SALES_ORGANISATION":"1000","DISTRIBUTION_CHANNEL":"10","DIVISION":"31","SALES_UOM":"L","PLANT_CODE":"3000","PROD_HIERACHY":"","GENITEMCATGROUP":"NORM","GROSS_WT":0,"NET_WT":0,"WT_UOM":"KG","VOLUME":0,"SIZE_DIMENSIONS":"","ITEM_TYPE_C":"Raw materials","MATERIAL_GROUP_1":"","MATERIAL_GROUP_1_C":"","MATERIAL_GROUP_2":"","MATERIAL_GROUP_2_C":"","MATERIAL_GROUP_3":"","MATERIAL_GROUP_3_C":"","MATERIAL_GROUP_4":"","MATERIAL_GROUP_4_C":"","MATERIAL_GROUP_5":"","MATERIAL_GROUP_5_C":"","MATERIAL_FREIGHT_GROUP":"","MATERIAL_FREIGHT_GROUP_C":"","LIST_PRICE_MRP_PRICE":0,"HSN_CODE":"29152100","LEAD_TIME":0,"PRODUCT_STATUS":"KCVEDLQBGZX","PLANT_EXTENTION":[{"SFDC_ID":"","ITEM_NUMBER":"000000000100000001","PLANT_CODE":"3000","TOTAL_STOCK":76.574}],"SALES_AREA":[{"SFDC_ID":"","ITEM_NUMBER":"000000000100000001","SALES_ORGANISATION":"1000","DISTRIBUTION_CHANNEL":"10","DIVISION":"31"}],"CONV_FACT_SALE":[{"SFDC_ID":"","ALT_QUANITTY":1,"ALT_UOM":"KG","BASE_QTY":1,"BASE_UOM":"KG","ITEM_NUMBER":"000000000100000001","IS_DEFAULT":""}]}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        ProductMasterAPI.parse(js);
        ProductMasterAPI.doPost();
        Test.stopTest();     
       }
    public static testmethod void test2(){
       Test.startTest();
    
        Distribution_Channel__c dc = new Distribution_Channel__c();
        dc.Name = '10';
        dc.Distribution_Code__c = '10';
        Insert dc;
        
        Division__c dv = new Division__c();
        dv.Name = '31';
        dv.Division_Code__c = '31';
        Insert dv;
    
        Sales_Organisation__c so = new Sales_Organisation__c();
        so.Name = '1000';
        so.Sales_Org_Name__c = '1000';
        Insert so;
        
        Plant_Code__c pc = new Plant_Code__c();
        pc.Name = '3000';
        pc.Plant_Code_Name__c = '3000';
        Insert pc;
       
        HSN_Master__c hm = new HSN_Master__c();
        hm.Name = '29152100';
        Insert hm;
    
        UOM_Master__c um = new UOM_Master__c();
        um.Name = 'Test 1';
        um.UOM_Group_Description__c = 'Piece 12*51';
        //um.CurrencyIsoCode = 'INR-Indian Rupee';
        insert um;
        
        Base_UOM_Master__c bu = new Base_UOM_Master__c();
        bu.Name = 'KG';
        bu.Base_Code__c = 'KG';
        bu.Type__c = 'Wt UOM';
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
        ig.Name = 'RM0322';
        ig.Item_Group_Code__c = 'RM0322';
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
        pcb.Name = 'Raj Petro Export Price Book';
        pcb.IsActive = true ;
        pcb.Description = 'Raj Petro Export Price Book';
        insert pcb;
     
        
        Pricebook2 pcb2 = new Pricebook2();
        pcb2.Name =  'Raj Petro Domestic Price Book';
        pcb2.IsActive = true ;
        pcb2.Description =  'Raj Petro Domestic Price Book';
        insert pcb2;
    
        Id pricebookId = Test.getStandardPricebookId(); 
        Pricebook2 standardPricebook = new Pricebook2(
        Id = pricebookId,
        IsActive = true
         );
       update standardPricebook;
        
        PricebookEntry pbee = new PricebookEntry();
        pbee.Pricebook2Id = pcb.id;
        pbee.Pricing_UOM__c = bu.id;
        pbee.Product2Id = im.id;
        pbee.UnitPrice = im.List_Price_MRP_Price__c;
        pbee.Base_Price__c = 200;
        pbee.IsActive = TRUE;
        
        insert pbee; 
     
        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
            
        req.requestURI = '/services/apexrest/productMaster/';

        string js = '[{"TYPE":"M","SFDC_ID":"","ITEM_NUMBER":"000000000100000001","ITEM_DESCRIPTION":"AD - ACETIC ACID","DISPLAY_NAME":"AD - ACETIC ACID","ITEM_GROUP":"RM0322","ITEM_TYPE":"ROH","BASE_UOM":"KG","OLD_MATERIAL_CODE":"AD0132            ","SALES_ORGANISATION":"1000","DISTRIBUTION_CHANNEL":"10","DIVISION":"31","SALES_UOM":"L","PLANT_CODE":"3000","PROD_HIERACHY":"","GENITEMCATGROUP":"NORM","GROSS_WT":0,"NET_WT":0,"WT_UOM":"KG","VOLUME":0,"SIZE_DIMENSIONS":"","ITEM_TYPE_C":"Raw materials","MATERIAL_GROUP_1":"","MATERIAL_GROUP_1_C":"","MATERIAL_GROUP_2":"","MATERIAL_GROUP_2_C":"","MATERIAL_GROUP_3":"","MATERIAL_GROUP_3_C":"","MATERIAL_GROUP_4":"","MATERIAL_GROUP_4_C":"","MATERIAL_GROUP_5":"","MATERIAL_GROUP_5_C":"","MATERIAL_FREIGHT_GROUP":"","MATERIAL_FREIGHT_GROUP_C":"","LIST_PRICE_MRP_PRICE":0,"HSN_CODE":"29152100","LEAD_TIME":0,"PRODUCT_STATUS":"KCVEDLQBGZX","PLANT_EXTENTION":[{"SFDC_ID":"","ITEM_NUMBER":"000000000100000001","PLANT_CODE":"3000","TOTAL_STOCK":76.574}],"SALES_AREA":[{"SFDC_ID":"","ITEM_NUMBER":"000000000100000001","SALES_ORGANISATION":"1000","DISTRIBUTION_CHANNEL":"10","DIVISION":"31"}],"CONV_FACT_SALE":[{"SFDC_ID":"","ALT_QUANITTY":1,"ALT_UOM":"KG","BASE_QTY":1,"BASE_UOM":"KG","ITEM_NUMBER":"000000000100000001","IS_DEFAULT":""}]}]';
        req.requestBody = Blob.valueof(js);
        req.httpMethod = 'POST';
        RestContext.request = req;
        RestContext.response= res;
            
        ProductMasterAPI.parse(js);
        ProductMasterAPI.doPost();
        Test.stopTest();     
       }

}