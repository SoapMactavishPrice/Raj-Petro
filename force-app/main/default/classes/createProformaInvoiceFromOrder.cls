public with sharing class createProformaInvoiceFromOrder {

    @AuraEnabled
    public static String mapFieldsToProformaInvoice(String QuoteID) {
        try {
            //List<Quote> Quote = [SELECT Id,Name,Sales_Organisation__c,Distribution_Channel__c,Division__c,Plant_Code__c,Sales_office__c,Sales_District__c,Sales_Group__c,CurrencyIsoCode,AccountId,Document_Type__c,Quote_Document_No__c,PO_No__c,
            //OwnerId,IsDeleted FROM Quote WHERE Id= '0Q0F4000000IOukKAG'];
            String SoId = QuoteID;
            String allfields=HttpUtils.getAllFields('Quote',SoId);
            Quote con =Database.query(allfields);

            if(con.Quote_Status__c != 'Won') {
                throw new CustomException('You cant create a Proforma Invoice, Please Close Quote Status is \'Closed Won\'');
            }

            //Proforma_Invoice__c fieldTopdate = new List<Proforma_Invoice__c>();

            RecordType rec=[SELECT Id FROM RecordType WHERE DeveloperName='Export' AND sObjectType='Proforma_Invoice__c'];
            // Fetch Proforma_Invoice__c fields dynamically
            Map<String, Schema.SObjectField> FieldsMap = Schema.SObjectType.Proforma_Invoice__c.fields.getMap();

            // Iterate through each Quote and dynamically map fields to Proforma_Invoice__c
            //for (Quote con : Quotes) {
            Proforma_Invoice__c pi = new Proforma_Invoice__c();
            pi.Quote__c=con.Id;
            pi.Quote_No__c = con.QuoteNumber;
            pi.RecordTypeId=rec.Id;
            // Iterate through Proforma_Invoice__c fields and map dynamically if found in Quote
            for (String fieldName : FieldsMap.keySet()) {
                if(fieldName != 'sales_org_f__c' && fieldName != 'Domestic_F__c'  && fieldName != 'l1_support_backned__c' && fieldName != 'ship_to_city__c' && fieldName != 'fob__c' && fieldName != 'document_send_to_code__c' && fieldName != 'plant_information_name__c' && fieldName != 'document_sent_to__c' && fieldName != 'account_id__c' &&  fieldName != 'acount_backend__c' &&   fieldName != 'proforma_invoice_address__c' && fieldName != 'header_insurance__c' && fieldName != 'header_freight__c' && fieldName != 'amount_in_words__c' && fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'price_book_status__c' && fieldName != 'quote_no__c' && fieldName != 'Id'
                    && fieldName != 'quote__c' && fieldName != 'enquiry_no__c' && fieldName!='recordtypeid'
                    && fieldName != 'proforma_invoice_document_type__c' && fieldName != 'Total_Value__c')
                {
                    if(fieldName == 'proforma_invoice_document_no__c') {
                        pi.proforma_invoice_document_no__c = con.Quote_Document_No__c;
                    }
                    else if(fieldName == 'Account__c') {
                        pi.Account__c = con.AccountId;
                    }
                    else if(fieldName == 'contact__c') {
                        pi.contact__c = con.ContactId;
                    }
                    else if(fieldName =='Name') {
                        pi.Name = 'PI-'+con.Name;
                    }
                    else if(fieldName== 'enquiries_name__c') {
                        pi.Enquiries_Name__c=con.OpportunityId;
                    }
                    else if(fieldName== 'Text_Description__c') {
                        pi.Text_Description__c=con.Description;
                    }
                    else if(con.get(fieldName) != null) {
                        pi.put(fieldName, con.get(fieldName));
                    }
                }
            }

            //fieldTopdate.add(pi);
            UPSERT pi;
            //}

            // Update the Proforma_Invoice__c need to uncomment for update.
            // if (!fieldTopdate.isEmpty()) {
            // }


            String parentRecId = SoId;

            /*==========================From Quote Line Item to  Proforma_Invoice_Line_Item__c========================*/

            String allQuoteLineItemFields=HttpUtils.getOneLevelLineItemRecords('QuoteLineItem','QuoteId',parentRecId);
            List<QuoteLineItem> quoteLineItems =Database.query(allQuoteLineItemFields);
            // List<QuoteLineItem> quoteLineItems = [SELECT Id,LineNumber,QuoteId,Product2Id,Display_Name__c,Quantity,Discount__c,UnitPrice,ListPrice,Enquiry_Document_No__c,Enquiry_Document_Line_Item_No__c,First_Date__c,Sales_UOM__c,HSN_Code__c,Plant_Code__c,Item_Category__c,Batch_No__c,Total_Amount__c,Description,Subtotal,CurrencyIsoCode FROM QuoteLineItem WHERE QuoteId =: parentRecId];
            List<Proforma_Invoice_Line_Item__c> fieldTopdatePILineItem = new List<Proforma_Invoice_Line_Item__c>();

            Map<String, Schema.SObjectField> FieldsMapPILineItem = Schema.SObjectType.Proforma_Invoice_Line_Item__c.fields.getMap();

            for(QuoteLineItem qlineItem : quoteLineItems) {
                Proforma_Invoice_Line_Item__c piLineItem = new Proforma_Invoice_Line_Item__c();

                System.debug('fieldName Outside-->'+pi.Id);

                piLineItem.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapPILineItem.keySet()) {


                    if(fieldName != 'plant_code_name__c' && fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'sap_qty__c' && fieldName != 'sap_net_value__c' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate'
                        && fieldName != 'Id' && fieldName != 'Name' && fieldName != 'quote_document_no__c' && fieldName != 'quote_document_line_item_no__c' && fieldName != 'total_value__c' && fieldName != 'proforma_invoice__c')
                    {
                        if(fieldName == 'item_master__c') {
                            piLineItem.item_master__c = qlineItem.Product2Id;
                        }
                        else if(fieldName == 'qty__c') {
                            piLineItem.qty__c = qlineItem.Quantity;
                        }
                        else if(fieldName == 'List_Price__c') {
                            piLineItem.List_Price__c = qlineItem.ListPrice;
                        }
                        else if(fieldName == 'Sales_Price__c') {
                            piLineItem.Sales_Price__c = qlineItem.UnitPrice;
                        }
                        else if(fieldName == 'Quote_Line_Item__c') {
                            piLineItem.Quote_Line_Item__c = qlineItem.Id;
                        }
                        else if(fieldName == 'Total_Value2__c') {
                            piLineItem.Total_Value2__c = qlineItem.Subtotal;
                        }
                        else if(fieldName == 'Item_Description__c') {
                            piLineItem.Item_Description__c = qlineItem.Description;
                        }
                        else if(qlineItem.get(fieldName) != null) {
                            piLineItem.put(fieldName, qlineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdatePILineItem.add(piLineItem);
            }

            if (!fieldTopdatePILineItem.isEmpty()) {
                UPSERT fieldTopdatePILineItem;
            }

            // pi line item condition
            Set<Id> ItemIds=new Set<Id>();
            for(QuoteLineItem row:quoteLineItems) {
                ItemIds.add(row.Id);
            }

            /*************/
            String parentOfParentObejctRecId=SoId;
            //fetch order condition from order and order line item
            String lineItemConditionfieldsValue=HttpUtils.getTwoLevelLineItemRecords('Quote_Condition__c','Quote_Product__c','Quote__c',parentOfParentObejctRecId,ItemIds);
            List<Quote_Condition__c> Quote_LineItemCondition=new List<Quote_Condition__c>();
            Quote_LineItemCondition=Database.query(lineItemConditionfieldsValue);
            Map<Id,List<Quote_Condition__c>> mplineItemCondition=new Map<Id,List<Quote_Condition__c>>();

            for(Quote_Condition__c row:Quote_LineItemCondition) {

                if(mplineItemCondition.get(row.Quote_Product__c)!=null) {
                    List<Quote_Condition__c> rowCondList=mplineItemCondition.get(row.Quote_Product__c);
                    rowCondList.add(row);
                    mplineItemCondition.put(row.Quote_Product__c,rowCondList);
                }else{
                    List<Quote_Condition__c> rowCondList=new List<Quote_Condition__c>();
                    rowCondList.add(row);
                    mplineItemCondition.put(row.Quote_Product__c,rowCondList);
                }
            }

            List<Proforma_Invoice_Condition__c> fieldTopdatePIHSILineItemCondition = new List<Proforma_Invoice_Condition__c>();
            Map<String, Schema.SObjectField> FieldsMapPIConditionLineItem = Schema.SObjectType.Proforma_Invoice_Condition__c.fields.getMap();
            for(Proforma_Invoice_Line_Item__c row:fieldTopdatePILineItem) {
                // System.debug('Proforma_Invoice_Line_Item__c '+row.Id);
                List<Quote_Condition__c> rowCondList=new List<Quote_Condition__c>();
                System.debug('mplineItemCondition.get(row.Quote_Line_Item__c) '+mplineItemCondition.get(row.Quote_Line_Item__c));
                if(mplineItemCondition.get(row.Quote_Line_Item__c)!=null) {
                    rowCondList=mplineItemCondition.get(row.Quote_Line_Item__c);
                }
                System.debug('mplineItemCondition.get(row.Quote_Line_Item__c) '+rowCondList.size());

                for(Quote_Condition__c rowCon:rowCondList)
                {
                    Proforma_Invoice_Condition__c piLineCondition=new Proforma_Invoice_Condition__c();
                    piLineCondition.Proforma_Invoice__c = pi.Id;
                    piLineCondition.Proforma_Invoice_Line_Item__c=row.Id;

                    for (String fieldName : FieldsMapPIConditionLineItem.keySet()) {
                        if(fieldName != 'isdeleted' && fieldName != 'amount__c' && fieldName != 'sap_rate__c' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'proforma_invoice__c' &&  fieldName != 'proforma_invoice_line_item__c' &&  fieldName != 'Id') {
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



            /*=====================From Quote_Header_Special_Instruction__c to Proforma_Invoice_Header_Special_Instruct__c==============*/

            String allQuoteHSIFields=HttpUtils.getOneLevelLineItemRecords('Quote_Header_Special_Instruction__c','Quote__c',parentRecId);
            List<Quote_Header_Special_Instruction__c> quoteHSILineItems =Database.query(allQuoteHSIFields);

            List<Proforma_Invoice_Header_Special_Instruct__c> fieldTopdatePIHSILineItem = new List<Proforma_Invoice_Header_Special_Instruct__c>();

            Map<String, Schema.SObjectField> FieldsMapHSIPILineItem = Schema.SObjectType.Proforma_Invoice_Header_Special_Instruct__c.fields.getMap();

            for(Quote_Header_Special_Instruction__c qHSIlineItem : quoteHSILineItems) {
                Proforma_Invoice_Header_Special_Instruct__c piHSILineItem = new Proforma_Invoice_Header_Special_Instruct__c();

                piHSILineItem.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapHSIPILineItem.keySet()) {
                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'Name' && fieldName != 'proforma_invoice__c' && fieldName != 'Id') {
                        if(qHSIlineItem.get(fieldName) != null) {
                            piHSILineItem.put(fieldName, qHSIlineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdatePIHSILineItem.add(piHSILineItem);
            }

            if (!fieldTopdatePIHSILineItem.isEmpty()) {
                UPSERT fieldTopdatePIHSILineItem;
            }





            /*=====================From Quote_Header_Text__c to Proforma_Invoice_Header_Text__c==============*/

            String allQuoteHeaderFields=HttpUtils.getOneLevelLineItemRecords('Quote_Header_Text__c','Quote__c',parentRecId);
            List<Quote_Header_Text__c> quoteHeaderLineItems =Database.query(allQuoteHeaderFields);

            List<Proforma_Invoice_Header_Text__c> fieldTopdatePIHeaderineItem = new List<Proforma_Invoice_Header_Text__c>();

            Map<String, Schema.SObjectField> FieldsMapHeaderLineItem = Schema.SObjectType.Proforma_Invoice_Header_Text__c.fields.getMap();

            for(Quote_Header_Text__c qHeaderlineItem : quoteHeaderLineItems) {
                Proforma_Invoice_Header_Text__c piHeaderLineItem = new Proforma_Invoice_Header_Text__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                piHeaderLineItem.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapHeaderLineItem.keySet()) {

                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'Name' && fieldName != 'proforma_invoice__c' && fieldName != 'Id') {

                        if(qHeaderlineItem.get(fieldName) != null) {
                            piHeaderLineItem.put(fieldName, qHeaderlineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdatePIHeaderineItem.add(piHeaderLineItem);
            }

            if (!fieldTopdatePIHeaderineItem.isEmpty()) {
                UPSERT fieldTopdatePIHeaderineItem;
            }

            /*=====================From Quote_Detail_Text__c to Proforma_Invoice_Detail_Text__c==============*/
            Map<String,String> mp=new Map<String,String>();
            for(Proforma_Invoice_Line_Item__c row:fieldTopdatePILineItem){
                    mp.put(row.Quote_Line_Item__c,row.Id);
            }
            String allQuoteLineDetailTextFields=HttpUtils.getOneLevelLineItemRecords('Quote_Detail_Text__c','Quote__c',parentRecId);
            List<Quote_Detail_Text__c> quoteLineDetailItems =Database.query(allQuoteLineDetailTextFields);

            List<Proforma_Invoice_Detail_Text__c> fieldTopdatePIDetailineItem = new List<Proforma_Invoice_Detail_Text__c>();

            Map<String, Schema.SObjectField> FieldsMapDetailLineItem = Schema.SObjectType.Proforma_Invoice_Detail_Text__c.fields.getMap();

            for(Quote_Detail_Text__c qHeaderlineItem : quoteLineDetailItems) {
                Proforma_Invoice_Detail_Text__c piHeaderLineItem = new Proforma_Invoice_Detail_Text__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                piHeaderLineItem.Proforma_Invoice__c = pi.Id;
                piHeaderLineItem.Proforma_Invoice_Line_Item__c =mp.get(qHeaderlineItem.Quote_Product__c);
                for (String fieldName : FieldsMapDetailLineItem.keySet()) {

                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'Name' && fieldName != 'proforma_invoice__c' && fieldName != 'proforma_invoice_line_item__c'&&  fieldName != 'Id') {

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




            /*=====================From Quote_Header_Partner_Function__c to Proforma_Invoice_Header_Partner_Function__c==============*/

            String allQuoteHeaderPFFields=HttpUtils.getOneLevelLineItemRecords('Quote_Header_Partner_Function__c','Quote__c',parentRecId);
            List<Quote_Header_Partner_Function__c> quoteHeaderPFLineItems =Database.query(allQuoteHeaderPFFields);

            List<Proforma_Invoice_Header_Partner_Function__c> fieldTopdatePIPFHeaderineItem = new List<Proforma_Invoice_Header_Partner_Function__c>();

            Map<String, Schema.SObjectField> FieldsMapHeaderPFLineItem = Schema.SObjectType.Proforma_Invoice_Header_Partner_Function__c.fields.getMap();

            for(Quote_Header_Partner_Function__c qHeaderPFlineItem : quoteHeaderPFLineItems) {
                Proforma_Invoice_Header_Partner_Function__c piHeaderPFLineItem = new Proforma_Invoice_Header_Partner_Function__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                piHeaderPFLineItem.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapHeaderPFLineItem.keySet()) {

                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'proforma_invoice__c' && fieldName != 'Id') {
                        if(qHeaderPFlineItem.get(fieldName) != null) {
                            piHeaderPFLineItem.put(fieldName, qHeaderPFlineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdatePIPFHeaderineItem.add(piHeaderPFLineItem);
            }

            if (!fieldTopdatePIPFHeaderineItem.isEmpty()) {
                UPSERT fieldTopdatePIPFHeaderineItem;
            }



            /*=====================From Quote_Checklist__c to Proforma_Invoice_Checklist__c==============*/

            String allQuoteCheckListFields=HttpUtils.getOneLevelLineItemRecords('Quote_Checklist__c','Quote__c',parentRecId);
            List<Quote_Checklist__c> quoteCheckListLineItems =Database.query(allQuoteCheckListFields);

            List<Proforma_Invoice_Checklist__c> fieldTopdatePIQuoteCheckListLineItem = new List<Proforma_Invoice_Checklist__c>();

            Map<String, Schema.SObjectField> FieldsMapPIQuoteCheckListLineItem = Schema.SObjectType.Proforma_Invoice_Checklist__c.fields.getMap();

            for(Quote_Checklist__c qCheckListLineItem : quoteCheckListLineItems) {
                Proforma_Invoice_Checklist__c piCheckListLineItem = new Proforma_Invoice_Checklist__c();

                //System.debug('fieldName Outside-->'+pi.Id);

                piCheckListLineItem.Proforma_Invoice__c = pi.Id;

                for (String fieldName : FieldsMapPIQuoteCheckListLineItem.keySet()) {


                    if(fieldName != 'isdeleted' && fieldName != 'CreatedDate' && fieldName != 'CreatedById' && fieldName != 'LastModifiedDate' && fieldName != 'LastModifiedById' && fieldName != 'SystemModstamp' && fieldName != 'lastactivitydate' && fieldName != 'LastViewedDate' && fieldName != 'LastReferencedDate' && fieldName != 'proforma_invoice__c' && fieldName != 'Id') {
                        if(qCheckListLineItem.get(fieldName) != null) {
                            piCheckListLineItem.put(fieldName, qCheckListLineItem.get(fieldName));
                        }
                    }
                }

                fieldTopdatePIQuoteCheckListLineItem.add(piCheckListLineItem);
            }

            if (!fieldTopdatePIQuoteCheckListLineItem.isEmpty()) {
                UPSERT fieldTopdatePIQuoteCheckListLineItem;
            }


            con.is_Proforma_invoice_Created__c=true;
            UPSERT con;
            return pi.Id;
        }
        catch (CustomException ex) {
            throw new AuraHandledException(ex.getMessage());
        }
        catch (Exception ex) {
            throw new AuraHandledException('Error mapping fields: ' + ex.getMessage());
        } 
    }
}