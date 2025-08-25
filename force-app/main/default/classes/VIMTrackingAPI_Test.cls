@IsTest
public class VIMTrackingAPI_Test {
    public class Mock implements HttpCalloutMock {
        public HTTPResponse respond(HTTPRequest req) {
           // if (req.getEndpoint().endsWith('/services/apexrest/Opportunity')) {
                
                
                String sta = 'OK';
                string js ='{"status":200,"message":"Token generated successfully!!","system_time":1713254898559,"data":{"exists":true,"token":"00491e6ec6be41ce981a612e510c500c"}}'; 
                string js1 = '{"updated_trackings":[{"tracking_id":"368a6298-6310-4fa6-808e-f3eec33ca388","container_number":"MSCU1234567","carrier_name":"FEDEX FREIGHT [ Road ]","carrier_code":"FXFED","consignee":"Demo123","mbl_or_awb_number":"MAEU211587380","tracking_number":"MAEU211587380","pol_name":"Los Angeles, USA, USLAX","pod_name":"customer warehouse","reference_no":"Multimodal road tracking","status":"Probable Delay","updated_at":"2023-05-30T12:15:08.490+05:30","container_type":null,"container_size":null,"events":[{"event_id":"0.1","event":"pickup","location":"port of los angeles","actual_date":"28/01/2023","planned_date":"28/01/2023","original_planned_date":"28/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":null,"delayed":false,"display_event":"Pickup","vessel_details":{},"connected_port":null},{"event_id":"2.0","event":"origin_departure","location":"port of los angeles","actual_date":"28/01/2023","planned_date":"28/01/2023","original_planned_date":"28/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Departed From Origin Port On 28/01/2023","delayed":false,"display_event":"Origin Departure","vessel_details":{},"connected_port":null},{"event_id":"4.0","event":"arrival","location":"2da. Sección de Medio Monte,Chiapas,Mexico","actual_date":"","planned_date":"30/01/2023","original_planned_date":"30/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"","delayed":false,"display_event":"Arrival","vessel_details":{},"connected_port":"2da. Sección de Medio Monte,Chiapas,Mexico"},{"event_id":"7.0","event":"out_for_delivery","location":"2da. Sección de Medio Monte,Chiapas,Mexico","actual_date":"","planned_date":"","original_planned_date":"","discharge_or_loading_date":"","mode":"TRUCK","remarks":"","delayed":false,"display_event":"Out For Delivery","vessel_details":{},"connected_port":"2da. Sección de Medio Monte,Chiapas,Mexico"},{"event_id":"9.0","event":"delivered","location":"2da. Sección de Medio Monte,Chiapas,Mexico","actual_date":"","planned_date":"","original_planned_date":"","discharge_or_loading_date":"","mode":"TRUCK","remarks":"","delayed":false,"display_event":"Delivered","vessel_details":{},"connected_port":"2da. Sección de Medio Monte,Chiapas,Mexico"}],"stats":{"last_ocean_event":{},"departure_event_of_last_ocean_event":{},"demurrage":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"detention":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"best_case_eta":"","predicted_eta":""},"ais_data":{},"tracking_link":"https://www.gocomet.com/customer/integration/tracking/368a6298-6310-4fa6-808e-f3eec33ca388","archived":true,"other_data":{},"shipment_remark":null},{"tracking_id":"dc54b941-d9dd-4925-9b09-47e36cb993e5","container_number":"CANB6443303","carrier_name":"DHL","carrier_code":"DHL","consignee":"Demo123","mbl_or_awb_number":"CANB6443303","tracking_number":"CANB6443303","pol_name":"factory in shanghai","pod_name":"Shanghai, Shanghai, China, CNSHA","reference_no":"Multimodal road tracking","status":"Completed","updated_at":"2023-02-13T23:12:52.914+05:30","container_type":null,"container_size":null,"events":[{"event_id":"0.1","event":"pickup","location":"factory in shanghai","actual_date":"02/01/2023","planned_date":"02/01/2023","original_planned_date":"02/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":null,"delayed":false,"display_event":"Pickup","vessel_details":{},"connected_port":null},{"event_id":"2.0","event":"origin_departure","location":"factory in shanghai","actual_date":"02/01/2023","planned_date":"02/01/2023","original_planned_date":"02/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Departed From Origin Port On 02/01/2023","delayed":false,"display_event":"Origin Departure","vessel_details":{},"connected_port":null},{"event_id":"4.0","event":"arrival","location":"Shanghai,Shanghai,China","actual_date":"04/01/2023","planned_date":"03/01/2023","original_planned_date":"03/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Arrived At Destination Port On 04/01/2023","delayed":true,"display_event":"Arrival","vessel_details":{},"connected_port":"Shanghai,Shanghai,China"},{"event_id":"7.0","event":"out_for_delivery","location":"Shanghai,Shanghai,China","actual_date":"04/01/2023","planned_date":"04/01/2023","original_planned_date":"04/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Out For Delivery on 04/01/2023","delayed":false,"display_event":"Out For Delivery","vessel_details":{},"connected_port":"Shanghai,Shanghai,China"},{"event_id":"9.0","event":"delivered","location":"Shanghai,Shanghai,China","actual_date":"05/01/2023","planned_date":"04/01/2023","original_planned_date":"04/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Delivered on 05/01/2023","delayed":true,"display_event":"Delivered","vessel_details":{},"connected_port":"Shanghai,Shanghai,China"}],"stats":{"last_ocean_event":{},"departure_event_of_last_ocean_event":{},"demurrage":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"detention":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"best_case_eta":"","predicted_eta":""},"ais_data":{},"tracking_link":"https://www.gocomet.com/customer/integration/tracking/dc54b941-d9dd-4925-9b09-47e36cb993e5","archived":true,"other_data":{},"shipment_remark":null}]}';
                HTTPResponse res = new HTTPResponse();
               // res.setEndpoint('http://13.201.205.110:8040/sap/bc/abap/ZEXCHANGE_RATE/EX/?sap-client=444&DATE=');
                res.setBody(js);
                res.setHeader('Content-Type', 'application/json;charset=utf-8');
                res.setStatusCode(200);
                res.setStatus(sta);
                return res;
                
            //}
            //return null;
        }
    } 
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
        od.SAP_Doc_no__c = '12345';
        insert od;
        od.Level_2__c = true;
        Update od;
        od.Level_3__c = true;
        Update od;        
        String soid = od.id;
        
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
        IntegrationHandler ih = new IntegrationHandler();
        IntegrationHandler.APIcalloutSalesOrder(od.id);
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
        Test.startTest();
        Test.setMock(HttpCalloutMock.class, new Mock());
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setHeader('content-type', 'application/json');
        req.setHeader('Authorization', 'OAuth ' + UserInfo.getSessionId());
        req.setEndpoint('https://teg-api-admin.transporteg.com/api/0.1/fetch/master/token');
        req.setBody('{"status":200,"message":"Token generated successfully!!","system_time":1713254898559,"data":{"exists":true,"token":"00491e6ec6be41ce981a612e510c500c"}}'); 
         
        VIMTrackingAPI vm = new VIMTrackingAPI();
        string js ='{"status":200,"message":"Token generated successfully!!","system_time":1713254898559,"data":{"exists":true,"token":"00491e6ec6be41ce981a612e510c500c"}}'; 
        string js1 = '{"message": "Success", "status": 200, "data": {"dealer_code": "0005006504", "dealer_name": "", "invoices_details": [{"status_code": 404, "message": "Trip not created/found."}]}}';
        string js2 = '{"updated_trackings":[{"tracking_id":"368a6298-6310-4fa6-808e-f3eec33ca388","container_number":"MSCU1234567","carrier_name":"FEDEX FREIGHT [ Road ]","carrier_code":"FXFED","consignee":"Demo123","mbl_or_awb_number":"MAEU211587380","tracking_number":"MAEU211587380","pol_name":"Los Angeles, USA, USLAX","pod_name":"customer warehouse","reference_no":"Multimodal road tracking","status":"Probable Delay","updated_at":"2023-05-30T12:15:08.490+05:30","container_type":null,"container_size":null,"events":[{"event_id":"0.1","event":"pickup","location":"port of los angeles","actual_date":"28/01/2023","planned_date":"28/01/2023","original_planned_date":"28/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":null,"delayed":false,"display_event":"Pickup","vessel_details":{},"connected_port":null},{"event_id":"2.0","event":"origin_departure","location":"port of los angeles","actual_date":"28/01/2023","planned_date":"28/01/2023","original_planned_date":"28/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Departed From Origin Port On 28/01/2023","delayed":false,"display_event":"Origin Departure","vessel_details":{},"connected_port":null},{"event_id":"4.0","event":"arrival","location":"2da. Sección de Medio Monte,Chiapas,Mexico","actual_date":"","planned_date":"30/01/2023","original_planned_date":"30/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"","delayed":false,"display_event":"Arrival","vessel_details":{},"connected_port":"2da. Sección de Medio Monte,Chiapas,Mexico"},{"event_id":"7.0","event":"out_for_delivery","location":"2da. Sección de Medio Monte,Chiapas,Mexico","actual_date":"","planned_date":"","original_planned_date":"","discharge_or_loading_date":"","mode":"TRUCK","remarks":"","delayed":false,"display_event":"Out For Delivery","vessel_details":{},"connected_port":"2da. Sección de Medio Monte,Chiapas,Mexico"},{"event_id":"9.0","event":"delivered","location":"2da. Sección de Medio Monte,Chiapas,Mexico","actual_date":"","planned_date":"","original_planned_date":"","discharge_or_loading_date":"","mode":"TRUCK","remarks":"","delayed":false,"display_event":"Delivered","vessel_details":{},"connected_port":"2da. Sección de Medio Monte,Chiapas,Mexico"}],"stats":{"last_ocean_event":{},"departure_event_of_last_ocean_event":{},"demurrage":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"detention":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"best_case_eta":"","predicted_eta":""},"ais_data":{},"tracking_link":"https://www.gocomet.com/customer/integration/tracking/368a6298-6310-4fa6-808e-f3eec33ca388","archived":true,"other_data":{},"shipment_remark":null},{"tracking_id":"dc54b941-d9dd-4925-9b09-47e36cb993e5","container_number":"CANB6443303","carrier_name":"DHL","carrier_code":"DHL","consignee":"Demo123","mbl_or_awb_number":"CANB6443303","tracking_number":"CANB6443303","pol_name":"factory in shanghai","pod_name":"Shanghai, Shanghai, China, CNSHA","reference_no":"Multimodal road tracking","status":"Completed","updated_at":"2023-02-13T23:12:52.914+05:30","container_type":null,"container_size":null,"events":[{"event_id":"0.1","event":"pickup","location":"factory in shanghai","actual_date":"02/01/2023","planned_date":"02/01/2023","original_planned_date":"02/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":null,"delayed":false,"display_event":"Pickup","vessel_details":{},"connected_port":null},{"event_id":"2.0","event":"origin_departure","location":"factory in shanghai","actual_date":"02/01/2023","planned_date":"02/01/2023","original_planned_date":"02/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Departed From Origin Port On 02/01/2023","delayed":false,"display_event":"Origin Departure","vessel_details":{},"connected_port":null},{"event_id":"4.0","event":"arrival","location":"Shanghai,Shanghai,China","actual_date":"04/01/2023","planned_date":"03/01/2023","original_planned_date":"03/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Arrived At Destination Port On 04/01/2023","delayed":true,"display_event":"Arrival","vessel_details":{},"connected_port":"Shanghai,Shanghai,China"},{"event_id":"7.0","event":"out_for_delivery","location":"Shanghai,Shanghai,China","actual_date":"04/01/2023","planned_date":"04/01/2023","original_planned_date":"04/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Out For Delivery on 04/01/2023","delayed":false,"display_event":"Out For Delivery","vessel_details":{},"connected_port":"Shanghai,Shanghai,China"},{"event_id":"9.0","event":"delivered","location":"Shanghai,Shanghai,China","actual_date":"05/01/2023","planned_date":"04/01/2023","original_planned_date":"04/01/2023","discharge_or_loading_date":"","mode":"TRUCK","remarks":"Shipment Delivered on 05/01/2023","delayed":true,"display_event":"Delivered","vessel_details":{},"connected_port":"Shanghai,Shanghai,China"}],"stats":{"last_ocean_event":{},"departure_event_of_last_ocean_event":{},"demurrage":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"detention":{"days_left":null,"days_passed":null,"cost_incurred_in_usd":null},"best_case_eta":"","predicted_eta":""},"ais_data":{},"tracking_link":"https://www.gocomet.com/customer/integration/tracking/dc54b941-d9dd-4925-9b09-47e36cb993e5","archived":true,"other_data":{},"shipment_remark":null}]}';
       // try{
      //   VIMTrackingAPI.getToken();
       // }Catch(Exception e){} 
        try{
         VIMTrackingAPI.getTrackingStatus(customer_code, invoice_numbers);
        Test.stopTest();
        }Catch(Exception e){} 
         VIMTrackingAPI.parse(js);
         VIMTrackingAPI.vimAuthParse(js);
         
     }

}