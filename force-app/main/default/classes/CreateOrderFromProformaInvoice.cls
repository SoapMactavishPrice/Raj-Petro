public class CreateOrderFromProformaInvoice {
    @AuraEnabled
    public static String mapFieldsToOrder(String ProformID) {
        try {
            //List<Proforma_Invoice__c> Proforma_Invoice__c = [SELECT Id,Name,Sales_Organisation__c,Distribution_Channel__c,Division__c,Plant_Code__c,Sales_office__c,Sales_District__c,Sales_Group__c,CurrencyIsoCode,AccountId,Document_Type__c,Quote_Document_No__c,PO_No__c,
            //OwnerId,IsDeleted FROM Proforma_Invoice__c WHERE Id= '0Q0F4000000IOukKAG'];
            RecordType rec=[SELECT Id FROM RecordType WHERE DeveloperName='Export' AND sObjectType='Order'];
            String SoId = ProformID;
            system.debug('SoId'+SoId);
            String allfields=HttpUtils.getAllFields('Proforma_Invoice__c',SoId);
            Proforma_Invoice__c con =Database.query(allfields);
            //Proforma_Invoice__c fieldTopdate = new List<Proforma_Invoice__c>();

            // Fetch Proforma_Invoice__c fields dynamically
            Map<String, Schema.SObjectField> FieldsMap = Schema.SObjectType.Order.fields.getMap();

            // Iterate through each Proforma_Invoice__c and dynamically map fields to Proforma_Invoice__c
            //for (Proforma_Invoice__c con : Proforma_Invoice__c) {
            Order pi = new Order();
            pi.RecordTypeId=rec.Id;
            pi.QuoteId=con.Quote__c;
            pi.Enquiry_Document_Type__c='Order';
            
             Opportunity opp=[SELECT Id ,Enquiry_Document_Type__c FROM Opportunity WHERE Id=:con.Enquiries_Name__c];
            if(opp.Enquiry_Document_Type__c =='ZEIN'){
                pi.Order_Type__c='ZEXO';
            }else{
                pi.Order_Type__c='ZMEO';
            }
            // Iterate through Proforma_Invoice__c fields and map dynamically if found in Proforma_Invoice__c
            for (String fieldName : FieldsMap.keySet()) {
                system.debug('fieldName'+fieldName);
                if(fieldName == 'bill_to_party__c' || fieldName == 'billingaddress' || fieldName == 'ship_to_party__c' || fieldName == 'shippingaddress'){
                        system.debug('con.Quote__r.Bill_to_Party__c '+con.Quote__r.Bill_to_Party__c);
                        system.debug('con.Quote__r.Bill_to_Party__c '+con.Quote__r.Ship_to_Party__c);
                     pi.Bill_to_Party__c =con.Quote__r.Bill_to_Party__c;
                     pi.Ship_to_Party__c =con.Quote__r.Ship_to_Party__c;
                     pi.billingstreet =con.Quote__r.billingstreet;
                     pi.billingcity =con.Quote__r.billingcity;
                     pi.billingstate =con.Quote__r.billingstate;
                     pi.billingstatecode =con.Quote__r.billingstatecode;
                     pi.billingpostalcode =con.Quote__r.billingpostalcode;
                     pi.billingcountry =con.Quote__r.billingcountry;
                     pi.shippingstreet =con.Quote__r.shippingstreet;
                     pi.shippingcity =con.Quote__r.shippingcity;
                     pi.shippingstate =con.Quote__r.shippingstate;
                     pi.shippingstatecode =con.Quote__r.shippingstatecode;
                     pi.shippingpostalcode =con.Quote__r.shippingpostalcode;
                     pi.shippingcountry =con.Quote__r.shippingcountry;
                }
                if(fieldName != 'sales_org_f__c' && fieldName != 'item_maste_code__c' && fieldName != 'sbu_6_backend__c' && fieldName != 'ship_to_party_partner_function_code__c' && fieldName != 'bill_to_party_partner_function_code__c' && fieldName != 'sap_customer_code1__c' && fieldName != 'Domestic_F__c'  && fieldName != 'l1_support_backned__c' && fieldName != 'ship_to_city__c' && fieldName != 'gst_no_d__c' && fieldName != 'gst_no__c' && fieldName != 'inspection_required__c' && fieldName != 'volume__c' && fieldName != 'ship_to_party__c' && fieldName != 'bill_to_party__c' && fieldName != 'document_sent_to__c' &&fieldName != 'plant_information_name__c' && fieldName != 'bill_to_party_address__c' && fieldName != 'ship_to_party_address__c' &&fieldName != 'sap_order_created_by__c' &&fieldName != 'customer_account_group__c' &&fieldName != 'ship_to_party_account__c' &&fieldName != 'bill_to_party_account__c' &&fieldName != 'sale_executive_name__c' && fieldName != 'order_clearance_date__c' && fieldName != 'Customer_Raj_Petro_Vehical__c' && fieldName != 'planning_rm_confirmation__c' && fieldName != 'LineItemCount__c' && fieldName != 'sbu__c' && fieldName != 'account_name_f__c' && fieldName != 'commission__c' && fieldName != 'sales_head_approval_status__c' && fieldName != 'sales_executive_approval_status__c' && fieldName != 'pricing_block_approval_status__c' && fieldName != 'palletization_needed__c' && fieldName != 'overall_approval_status__c' && fieldName != 'inspection_needed__c' && fieldName != 'customer_contact_person_contact__c' && fieldName != 'credit_control_approval_status__c' && fieldName != 'credit_status__c' && fieldName != 'sales_executive__c' && fieldName != 'level_3__c' && fieldName != 'level_4__c' && fieldName != 'isdeleted' && fieldName != 'approval_status__c' && fieldName != 'detail_link__c' && fieldName != 'level_1__c' && fieldName != 'level_2__c' && fieldName != 'order_type__c' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'price_book_status__c' && fieldName != 'Id'
                    && fieldName != 'contractid'  && fieldName != 'originalorderid' && fieldName != 'quoteid' && fieldName !='recordtypeid' && fieldName != 'enddate' && fieldName !='isreductionorder' && fieldName != 'enquiry_no__c'
                    && fieldName !='customerauthorizedbyid' && fieldName != 'customerauthorizeddate' && fieldName !='companyauthorizedbyid' && fieldName != 'companyauthorizeddate' && fieldName !='type' && fieldName !='billingstreet' && fieldName !='billingcity' && fieldName !='billingstate' && fieldName != 'billingpostalcode' && fieldName != 'billingcountry'
                    && fieldName != 'billingstatecode' && fieldName != 'billingcountrycode' && fieldName != 'billingcountrycode' && fieldName != 'billinglatitude' && fieldName != 'billinglongitude'  && fieldName != 'billinggeocodeaccuracy' && fieldName !='billingaddress'  && fieldName != 'shippingstreet' && fieldName != 'shippingcity'  && fieldName != 'shippingstate'  && fieldName != 'shippingpostalcode' && fieldName != 'shippingcountry'
                    && fieldName != 'shippingstatecode' && fieldName !='shippingcountrycode' && fieldName != 'shippinglatitude' && fieldName != 'shippinglongitude'  && fieldName != 'shippinggeocodeaccuracy' && fieldName !='shippingaddress' && fieldName != 'orderreferencenumber' && fieldName !='billtocontactid' && fieldName !='shiptocontactid'  && fieldName != 'activateddate' && fieldName !='activatedbyid'
                    && fieldName != 'Status__c' && fieldName != 'statuscode' && fieldName != 'statuscode' && fieldName !='ordernumber' && fieldName !='totalamount' && fieldName !='enquiry_document_type__c' && fieldName != 'reqd_del_date__c' && fieldName != 'sap_doc_no__c'&& fieldName != 'delivery_status__c'&& fieldName != 'overall_status__c'&& fieldName != 'overall_delivery_status__c'&& fieldName != 'credit_status_v1__c'&& fieldName != 'user_status__c'&& fieldName != 'ship_to_party_code__c' && fieldName != 'bill_to_party_code__c'&& fieldName != 'internal_remarks__c'&& fieldName != 'order_record_type_name__c'
                   && fieldName != 'order_record_type__c'&& fieldName !='diff_order_request_and_order_clearance__c' && fieldName !='sap_customer_code__c' && fieldName !='ship_to_state__c'&& fieldName !='ship_to_party_name__c'&& fieldName !='approval_status_by_sales__c'&& fieldName !='approval_status_by_credit_control__c'&& fieldName !='overall_approval_date__c'  )
      

                {
                    if(fieldName == 'Name'){
                        pi.Name = 'O-'+con.Name;
                    }
                    else if(fieldName == 'AccountId'){
                        pi.AccountId = con.Account__c;
                    }

                    else if(fieldName == 'PoDate'){
                        pi.PoDate = con.PO_Date__c;
                    }

                    else if(fieldName == 'EffectiveDate'){
                        // pi.EffectiveDate = con.PO_Date__c;
                        pi.EffectiveDate = Date.today();
                    }

                    else if(fieldName == 'PoNumber'){
                        pi.PoNumber = con.PO_No__c;
                    }

                    else if (fieldName == 'Status'){
                        pi.Status= 'draft';
                    }
                    else if (fieldName == 'contact_name__c'){
                        pi.Contact_Name__c= con.Contact__c;
                    }

                    else if (fieldName == 'pricebook2id'){
                        pi.Pricebook2Id= con.Price_Book__c;
                    }
                    else if (fieldName == 'opportunityid'){
                        pi.opportunityid= con.Enquiries_Name__c;
                    }

                    else if (fieldName == 'Description'){
                        pi.Description= con.Text_Description__c;
                    }
                    else if(con.get(fieldName) != null) {
                        pi.put(fieldName, con.get(fieldName));
                    }
                }
            }



            //fieldTopdate.add(pi);
            UPSERT pi;
            //}

            // Update the Order need to uncomment for update.
            // if (!fieldTopdate.isEmpty()) {
            // }


            String parentRecId = SoId;



            /*==========================From Proforma_Invoice_Line_Item__c to  OrderItem ========================*/

            String allPILineItemFields=HttpUtils.getOneLevelLineItemRecords('Proforma_Invoice_Line_Item__c','Proforma_Invoice__c',parentRecId);
            // system.debug('allPILineItemFields'+ allPILineItemFields);
            List<Proforma_Invoice_Line_Item__c> proformaInvoiceLineItems =Database.query(allPILineItemFields);
            // List<Proforma_Invoice_Line_Item__c> quoteLineItems = [SELECT Id,LineNumber,QuoteId,Product2Id,Display_Name__c,Quantity,Discount__c,UnitPrice,ListPrice,Enquiry_Document_No__c,Enquiry_Document_Line_Item_No__c,First_Date__c,Sales_UOM__c,HSN_Code__c,Plant_Code__c,Item_Category__c,Batch_No__c,Total_Amount__c,Description,Subtotal,CurrencyIsoCode FROM QuoteLineItem WHERE QuoteId =: parentRecId];
            List<OrderItem> fieldTopdateOILineItem = new List<OrderItem>();

            Map<String, Schema.SObjectField> FieldsMapOILineItem = Schema.SObjectType.OrderItem.fields.getMap();

            for(Proforma_Invoice_Line_Item__c PIlineItem : proformaInvoiceLineItems) {
                OrderItem OrderLineItem = new OrderItem();
                OrderLineItem.Proforma_Invoice_Line_Item__c=PIlineItem.Id;
                OrderLineItem.QuoteLineItemId=PIlineItem.Quote_Line_Item__c;

                System.debug('fieldName Outside-->'+PIlineItem);

                //workOrderLineItem.Order = pi.Id;

                for (String fieldName : FieldsMapOILineItem.keySet()) {


                    if(fieldName != 'pending_volume__c' && fieldName != 'plant_code_name__c' && fieldName != 'plant_name__c' && fieldName != 'order_item_category__c' &&fieldName != 'route_label_name__c' &&fieldName != 'customer_material_number__c' &&fieldName != 'reason_for_rejection__c' &&fieldName != 'net_wt__c' &&fieldName != 'gross_wt__c' &&fieldName != 'under_delivery_tolerance__c' &&fieldName != 'over_delivery_tolerance__c' &&fieldName != 'material_freight_group__c' &&fieldName != 'free_item__c' && fieldName != 'planning_dispatch_remark__c' && fieldName != 'planning_rm_confirmation__c' && fieldName != 'order_account_name__c' &&fieldName != 'order_date__c' &&fieldName != 'order_number__c' &&fieldName != 'material_group_1_temp__c' && fieldName != 'planning_remark__c' && fieldName != 'planning_ready_by_date__c' && fieldName != 'planning_delay_reason__c' && fieldName != 'logistics_vehicle_placement_date__c' && fieldName != 'logistics_vehicle_delay_reason__c' && fieldName != 'logistics_remark__c' && fieldName != 'insurance__c' && fieldName != 'freight__c' && fieldName != 'commission__c' && fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'sap_qty__c' && fieldName != 'sap_net_value__c'  && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate'
                        && fieldName != 'Id' && fieldName != 'item_maste_code__c' && fieldName != 'Name' && fieldName != 'quote_document_no__c' && fieldName != 'quote_document_line_item_no__c'
                        && fieldName != 'originalorderitemid' && fieldName != 'quotelineitemid' &&fieldName!='proforma_invoice_line_item__c'  && fieldName != 'availablequantity' && fieldName != 'currencyisocode' && fieldName != 'listprice' && fieldName != 'totalprice' && fieldName != 'servicedate' && fieldName != 'enddate' && fieldName != 'description' && fieldName != 'orderitemnumber' && fieldName != 'order_status__c' && fieldName != 'delivery_quantity__c' && fieldName != 'sap_line_no__c' && fieldName!= 'enquiry_line_item_no__c' && fieldName != 'gst_amount__c' && fieldName != 'item_code_temp__c' && fieldName != 'item_group_temp__c' && fieldName != 'item_hsn_code__c' && fieldName != 'item_name_temp__c' && fieldName!= 'item_no_temp__c' && fieldName != 'item_plant_code__c' && fieldName != 'product_temp__c' && fieldName != 'total_amount__c'&& fieldName != 'dispatch_plan_date_today__c'&& fieldName != 'dispatch_plan_date_tomorrow__c'&& fieldName != 'dispatch_plan_date_day_after_tomorrow__c'
                            && fieldName !='item_master_code__c' && fieldName !='material_group_3__c' && fieldName !='pending_quantity__c' && fieldName !='plan_quantity__c' && fieldName !='quantity__c'&& fieldName !='sku_desc__c'&& fieldName !='schedule_quantity__c'&& fieldName !='uom__c' && fieldName !='actual_quantity__c' && fieldName !='for_dispatch_today__c'
                             && fieldName !='gap_quantity__c' && fieldName !='tomorrow_s_dispatch__c'&& fieldName !='with_later_schedule__c'&& fieldName !='order_id__c'&& fieldName !='order_sap_doc_no__c'&& fieldName !='order_sales_executive_name__c'&& fieldName !='order_sales_executive_email__c'&& fieldName !='order_sbu__c'&& fieldName !='deviation_reason__c'&& fieldName !='yesterday_s_dispatch__c'){
                          // System.debug('PILineItem'+PIlineItem);
                        System.debug('PILineItem'+PIlineItem.Quote_Line_Item__r.PricebookEntryId);
                        if (fieldName == 'orderid'){
                            OrderLineItem.OrderId = pi.id;
                        }
                        else if (fieldName == 'pricebookentryid'){
                            OrderLineItem.PricebookEntryId = PIlineItem.Quote_Line_Item__r.PricebookEntryId;
                        }
                        else if (fieldName == 'product2id'){
                            OrderLineItem.Product2Id = PIlineItem.Item_Master__c;
                        }
                        else if (fieldName == 'Quantity'){
                            OrderLineItem.Quantity	= PIlineItem.Qty__c;
                        }

                        else if (fieldName == 'Total_Amount__c'){
                            OrderLineItem.Total_Amount__c	= PIlineItem.Total_Value2__c;
                        }
                        else if (fieldName == 'UnitPrice'){
                            OrderLineItem.UnitPrice = PIlineItem.Sales_Price__c;
                        }
                        else if(PIlineItem.get(fieldName) != null) {
                            OrderLineItem.put(fieldName, PIlineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdateOILineItem.add(OrderLineItem);
            }

            if (!fieldTopdateOILineItem.isEmpty()) {
                UPSERT fieldTopdateOILineItem;
            }
            /*=============================From proforma inoive condtion to Order Creation =========================>
/*************/
            // pi line item condition
            Set<Id> ItemIds=new Set<Id>();
            for(Proforma_Invoice_Line_Item__c row:proformaInvoiceLineItems){
                ItemIds.add(row.Id);
            }

            String parentOfParentObejctRecId=SoId;
            //fetch order condition from order and order line item
            String lineItemConditionfieldsValue=HttpUtils.getTwoLevelLineItemRecords('Proforma_Invoice_Condition__c','Proforma_Invoice_Line_Item__c','Proforma_Invoice__c',parentOfParentObejctRecId,ItemIds);
            List<Proforma_Invoice_Condition__c> proforma_LineItemCondition=new List<Proforma_Invoice_Condition__c>();
            proforma_LineItemCondition=Database.query(lineItemConditionfieldsValue);
            System.debug('proforma_LineItemCondition '+proforma_LineItemCondition.size());
            Map<Id,List<Proforma_Invoice_Condition__c>> mplineItemCondition=new Map<Id,List<Proforma_Invoice_Condition__c>>();

            for(Proforma_Invoice_Condition__c row:proforma_LineItemCondition){

                if(mplineItemCondition.get(row.Proforma_Invoice_Line_Item__r.Quote_Line_Item__c)!=null){
                    List<Proforma_Invoice_Condition__c> rowCondList=mplineItemCondition.get(row.Proforma_Invoice_Line_Item__r.Quote_Line_Item__c);
                    rowCondList.add(row);
                    mplineItemCondition.put(row.Proforma_Invoice_Line_Item__r.Quote_Line_Item__c,rowCondList);
                }else{
                    List<Proforma_Invoice_Condition__c> rowCondList=new List<Proforma_Invoice_Condition__c>();
                    rowCondList.add(row);
                    mplineItemCondition.put(row.Proforma_Invoice_Line_Item__r.Quote_Line_Item__c,rowCondList);
                }
            }
            System.debug('mplineItemCondition '+mplineItemCondition.keyset());

            List<Order_Condition__c> fieldTopdatePIHSILineItemCondition = new List<Order_Condition__c>();
            Map<String, Schema.SObjectField> FieldsMapPIConditionLineItem = Schema.SObjectType.Proforma_Invoice_Condition__c.fields.getMap();
            for(OrderItem row:fieldTopdateOILineItem){
                // System.debug('Proforma_Invoice_Line_Item__c '+row.Id);
                List<Proforma_Invoice_Condition__c> rowCondList=new List<Proforma_Invoice_Condition__c>();
                // System.debug('mplineItemCondition.get(row.Quote_Line_Item__c) '+row.Proforma_Invoice_Line_Item__r.Quote_Line_Item__c);
                System.debug('mplineItemCondition.get(row.Quote_Line_Item__c) '+row.QuoteLineItemId);
                // System.debug('mplineItemCondition.get(row.Quote_Line_Item__c) '+mplineItemCondition.get(row.Proforma_Invoice_Line_Item__r.Quote_Line_Item__c));
                if(mplineItemCondition.get(row.QuoteLineItemId)!=null){
                    rowCondList=mplineItemCondition.get(row.QuoteLineItemId);
                }
                System.debug('mplineItemCondition.get(row.Quote_Line_Item__c) '+rowCondList.size());

                for(Proforma_Invoice_Condition__c rowCon:rowCondList)
                {
                    Order_Condition__c piLineCondition=new Order_Condition__c();
                    piLineCondition.Order__c = pi.Id;
                    piLineCondition.Order_Product__c=row.Id;

                    for (String fieldName : FieldsMapPIConditionLineItem.keySet()) {

                        if(fieldName != 'isdeleted' && fieldName != 'amount__c' && fieldName != 'sap_rate__c'  && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'proforma_invoice__c' &&  fieldName != 'proforma_invoice_line_item__c' &&  fieldName != 'Id')
                        {
                              // System.debug('proforma_invoice_line_item__c '+fieldName);
                            if(rowCon.get(fieldName) != null) {
                                piLineCondition.put(fieldName, rowCon.get(fieldName));
                            }
                        }
                    }

                    fieldTopdatePIHSILineItemCondition.add(piLineCondition);
                }

            }
            if (!fieldTopdatePIHSILineItemCondition.isEmpty()) {
                UPSERT fieldTopdatePIHSILineItemCondition;
            }
            //=========================================end ====================================================//



            /*=====================From Proforma_Invoice_Header_Special_Instruct__c to Order_Header_Special_Instruction__c==============*/

            String allProformaHSIFields=HttpUtils.getOneLevelLineItemRecords('Proforma_Invoice_Header_Special_Instruct__c','Proforma_Invoice__c',parentRecId);
            List<Proforma_Invoice_Header_Special_Instruct__c> proformaHSILineItems =Database.query(allProformaHSIFields);

            List<Order_Header_Special_Instruction__c> fieldTopdateOHSILineItem = new List<Order_Header_Special_Instruction__c>();

            Map<String, Schema.SObjectField> FieldsMapOHSIPILineItem = Schema.SObjectType.Order_Header_Special_Instruction__c.fields.getMap();

            for(Proforma_Invoice_Header_Special_Instruct__c pHSIlineItem : proformaHSILineItems) {
                Order_Header_Special_Instruction__c OrderHSILineItem = new Order_Header_Special_Instruction__c();

                //System.debug('fieldName Outside-->'+pi.Id);



                for (String fieldName : FieldsMapOHSIPILineItem.keySet()) {


                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'Name' && fieldName != 'Id' && fieldName != 'order_product__c')
                    {
                        if (fieldName == 'Order__c'){
                            OrderHSILineItem.Order__c = pi.id;
                        }
                        else if(pHSIlineItem.get(fieldName) != null) {
                            OrderHSILineItem.put(fieldName, pHSIlineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdateOHSILineItem.add(OrderHSILineItem);
            }

            if (!fieldTopdateOHSILineItem.isEmpty()) {
                UPSERT fieldTopdateOHSILineItem;
            }


            /*=====================From Proforma_Invoice_Header_Text__c to Order_Header_Text__c==============*/

            String allProformaHeaderFields=HttpUtils.getOneLevelLineItemRecords('Proforma_Invoice_Header_Text__c','Proforma_Invoice__c',parentRecId);
            List<Proforma_Invoice_Header_Text__c> proformaHeaderText =Database.query(allProformaHeaderFields);

            List<Order_Header_Text__c> fieldTopdateOrderHeaderText = new List<Order_Header_Text__c>();

            Map<String, Schema.SObjectField> FieldsMapHeaderText = Schema.SObjectType.Order_Header_Text__c.fields.getMap();

            for(Proforma_Invoice_Header_Text__c pHeaderText : proformaHeaderText) {
                Order_Header_Text__c OrderHeaderText = new Order_Header_Text__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                //OrderHeaderText.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapHeaderText.keySet()) {


                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'Name' && fieldName != 'proforma_invoice__c' && fieldName != 'Id' && fieldName != 'order_product__c')
                    {
                        if (fieldName == 'Order__c'){
                            OrderHeaderText.Order__c = pi.id;
                        }
                        else if(pHeaderText.get(fieldName) != null) {
                            OrderHeaderText.put(fieldName, pHeaderText.get(fieldName));
                        }
                    }
                }

                fieldTopdateOrderHeaderText.add(OrderHeaderText);
            }

            if (!fieldTopdateOrderHeaderText.isEmpty()) {
                UPSERT fieldTopdateOrderHeaderText;
            }

            /*=====================From Proforma_Invoice_Detail_Text__c to Order_Detail_Text__c==============*/
            Map<String,String> mp=new Map<String,String>();
            for(OrderItem row:fieldTopdateOILineItem){
                    mp.put(row.Proforma_Invoice_Line_Item__c,row.Id);
            }
            String allQuoteLineDetailTextFields=HttpUtils.getOneLevelLineItemRecords('Proforma_Invoice_Detail_Text__c','Proforma_Invoice__c',parentRecId);
            List<Proforma_Invoice_Detail_Text__c> quoteLineDetailItems =Database.query(allQuoteLineDetailTextFields);

            List<Order_Detail_Text__c> fieldTopdatePIDetailineItem = new List<Order_Detail_Text__c>();

            Map<String, Schema.SObjectField> FieldsMapDetailLineItem = Schema.SObjectType.Proforma_Invoice_Detail_Text__c.fields.getMap();

            for(Proforma_Invoice_Detail_Text__c qHeaderlineItem : quoteLineDetailItems) {
                Order_Detail_Text__c piHeaderLineItem = new Order_Detail_Text__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                piHeaderLineItem.Order__c = pi.Id;
                piHeaderLineItem.Order_Product__c =mp.get(qHeaderlineItem.Proforma_Invoice_Line_Item__c);
                for (String fieldName : FieldsMapDetailLineItem.keySet()) {

                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'Name' && fieldName != 'proforma_invoice__c' && fieldName != 'order_product__c'&& fieldName!='proforma_invoice_line_item__c'&&  fieldName != 'Id') {

                        if(qHeaderlineItem.get(fieldName) != null) {
                            piHeaderLineItem.put(fieldName, qHeaderlineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdatePIDetailineItem.add(piHeaderLineItem);
            }

            if (!fieldTopdatePIDetailineItem.isEmpty()) {
                UPSERT fieldTopdatePIDetailineItem;
            }


            /*=====================From Proforma_Invoice_Header_Partner_Function__c to Order_Header_Partner_Function__c==============*/


            String allProformaHeaderPFFields=HttpUtils.getOneLevelLineItemRecords('Proforma_Invoice_Header_Partner_Function__c','Proforma_Invoice__c',parentRecId);
            List<Proforma_Invoice_Header_Partner_Function__c> PIHeaderPF =Database.query(allProformaHeaderPFFields);

            List<Order_Header_Partner_Function__c> fieldTopdateOrderHeaderSI = new List<Order_Header_Partner_Function__c>();

            Map<String, Schema.SObjectField> FieldsMapOrderHeaderSI = Schema.SObjectType.Order_Header_Partner_Function__c.fields.getMap();

            for(Proforma_Invoice_Header_Partner_Function__c proformaHeaderPI : PIHeaderPF) {
                Order_Header_Partner_Function__c OrderHeaderSP = new Order_Header_Partner_Function__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                //OrderHeaderSP.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapOrderHeaderSI.keySet()) {


                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'proforma_invoice__c' && fieldName != 'Id' && fieldName != 'order_product__c')
                    {
                        if (fieldName == 'Order__c'){
                            OrderHeaderSP.Order__c = pi.id;
                        }
                        else if(proformaHeaderPI.get(fieldName) != null) {
                            OrderHeaderSP.put(fieldName, proformaHeaderPI.get(fieldName));
                        }
                    }
                }

                fieldTopdateOrderHeaderSI.add(OrderHeaderSP);
            }

            if (!fieldTopdateOrderHeaderSI.isEmpty()) {
                UPSERT fieldTopdateOrderHeaderSI;
            }

            /*=====================From Quote_Checklist__c to Proforma_Invoice_Checklist__c==============*/

            /*=====================From Proforma_Invoice_Checklist__c to Order_Checklist__c==============*/


            String allProformaCheckListFields=HttpUtils.getOneLevelLineItemRecords('Proforma_Invoice_Checklist__c','Proforma_Invoice__c',parentRecId);
            List<Proforma_Invoice_Checklist__c> proformaCheckListLineItems =Database.query(allProformaCheckListFields);

            List<Order_Checklist__c> fieldTopdateOrderCheckListLineItem = new List<Order_Checklist__c>();

            Map<String, Schema.SObjectField> FieldsMapOrderCheckListLineItem = Schema.SObjectType.Order_Checklist__c.fields.getMap();

            for(Proforma_Invoice_Checklist__c proformaCheckListLineItem : proformaCheckListLineItems) {
                Order_Checklist__c orderCheckListLineItem = new Order_Checklist__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                //orderCheckListLineItem.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapOrderCheckListLineItem.keySet()) {


                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'proforma_invoice__c' && fieldName != 'Id' && fieldName != 'Reason_for_Rejection__c' && fieldName != 'document_status__c')
                    {
                        if (fieldName == 'Order__c'){
                            orderCheckListLineItem.Order__c = pi.id;
                        }
                        else if(proformaCheckListLineItem.get(fieldName) != null) {
                            orderCheckListLineItem.put(fieldName, proformaCheckListLineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdateOrderCheckListLineItem.add(orderCheckListLineItem);
            }

            if (!fieldTopdateOrderCheckListLineItem.isEmpty()) {
                UPSERT fieldTopdateOrderCheckListLineItem;
            }

            return pi.Id;

        }

        catch (Exception ex) {
            throw new AuraHandledException('Error mapping fields: ' + ex.getMessage());
        } 
    }


}