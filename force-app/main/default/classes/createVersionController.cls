public with sharing class createVersionController {
    public createVersionController() {

    }
    @AuraEnabled
    public static string createQuoteAndRelated(String quoteId){
       
            String SoId=quoteId;
            String allfields=HttpUtils.getAllFields('Quote',SoId);
            Quote quote=Database.query(allfields);
            Quote clonedQuote=quote.clone(false, false, false, false);
            try {
            String versionValue=quote.Quote_Document_Version__c;
            versionValue=versionValue.substringAfter('V');
            Integer versionParseValue=Integer.valueOf(versionValue);
            versionParseValue=versionParseValue+1;
             
            clonedQuote.Quote_Document_Version__c='V'+versionParseValue;
            clonedQuote.Parent_Quote_Version__c=quote.Id;
            clonedQuote.Name='Clone of '+quote.Name;
            clonedQuote.is_Proforma_invoice_Created__c=false;
            INSERT clonedQuote;

            System.debug('==>quote '+clonedQuote.Id);
            //start----create quote line item 
            String parentRecId=quoteId;
            String allQuoteLineItemFields=HttpUtils.getOneLevelLineItemRecords('QuoteLineItem','QuoteId',parentRecId);
            List<QuoteLineItem> quoteLineItems =new List<QuoteLineItem>();
            quoteLineItems=Database.query(allQuoteLineItemFields);

            List<QuoteLineItem> newquoteLineItems =new List<QuoteLineItem>();
            Set<Id> ItemIds=new Set<Id>();
            Map<String,String> mpQuoteLiItem=new Map<String,String>();
            for(QuoteLineItem quoteliitem:quoteLineItems){
                QuoteLineItem conCopy = quoteliitem.clone(false,true);
                conCopy.QuoteId =clonedQuote.Id;
                newquoteLineItems.add(conCopy);
                ItemIds.add(quoteliitem.Id);
            }
            INSERT newquoteLineItems; 

            Map<String,String> mpClonedIdOfLineItem=new Map<String,String>();
            for(QuoteLineItem quoteliitem:newquoteLineItems){
                mpClonedIdOfLineItem.put(quoteliitem.getCloneSourceId(),quoteliitem.Id);
            }
            System.debug('mpClonedIdOfLineItem '+mpClonedIdOfLineItem);
          
            //end--create quote line item 
           String parentOfParentObejctRecId=SoId;
           //fetch order condition from order and order line item
            String lineItemConditionfieldsValue=HttpUtils.getTwoLevelLineItemRecords('Quote_Condition__c','Quote_Product__c','Quote__c',parentOfParentObejctRecId,ItemIds);
            List<Quote_Condition__c> quoteLineItemCondition=new List<Quote_Condition__c>();
            quoteLineItemCondition=Database.query(lineItemConditionfieldsValue);

            List<Quote_Condition__c> newquoteLineItemCondition=new List<Quote_Condition__c>();
            for(Quote_Condition__c row:quoteLineItemCondition){

                Quote_Condition__c conCopy = row.clone(false,true);
                conCopy.Quote__c =clonedQuote.Id;
                conCopy.Quote_Product__c =mpClonedIdOfLineItem.get(row.Quote_Product__c);
                newquoteLineItemCondition.add(conCopy);
            }
            Insert newquoteLineItemCondition;

            //start--quote header special instruction
            String allquoteheaderFields=HttpUtils.getOneLevelLineItemRecords('Quote_Header_Special_Instruction__c','Quote__c',parentRecId);
            List<Quote_Header_Special_Instruction__c> quoteheaderinstruction =new List<Quote_Header_Special_Instruction__c>();
            quoteheaderinstruction=Database.query(allquoteheaderFields);

            List<Quote_Header_Special_Instruction__c> newquoteheqaderIntsruction =new List<Quote_Header_Special_Instruction__c>();
            for(Quote_Header_Special_Instruction__c row:quoteheaderinstruction){
                Quote_Header_Special_Instruction__c conCopy = row.clone(false,true);
                conCopy.Quote__c =clonedQuote.Id;
                newquoteheqaderIntsruction.add(conCopy);
            }
            INSERT newquoteheqaderIntsruction; 
            //end--quote header special instruction
            
                //start--quote Header Text
            String allquoteConditionFields_header=HttpUtils.getOneLevelLineItemRecords('Quote_Header_Text__c','Quote__c',parentRecId);
            List<Quote_Header_Text__c> quoteconditioninstruction_header =new List<Quote_Header_Text__c>();
            quoteconditioninstruction_header=Database.query(allquoteConditionFields_header);

            List<Quote_Header_Text__c> newquoteconditionIntsruction_header =new List<Quote_Header_Text__c>();
            for(Quote_Header_Text__c row:quoteconditioninstruction_header){
                Quote_Header_Text__c conCopy = row.clone(false,true);
                conCopy.Quote__c =clonedQuote.Id;
                newquoteconditionIntsruction_header.add(conCopy);
            }
            INSERT newquoteconditionIntsruction_header; 
            //end--quote Header Text
            
                //start--quote Header Partner Function
            String allquoteHeaderPartnerFunctionFields=HttpUtils.getOneLevelLineItemRecords('Quote_Header_Partner_Function__c','Quote__c',parentRecId);
            List<Quote_Header_Partner_Function__c> quoteHeaderPartnerFunctioninstruction_header =new List<Quote_Header_Partner_Function__c>();
            quoteHeaderPartnerFunctioninstruction_header=Database.query(allquoteHeaderPartnerFunctionFields);

            List<Quote_Header_Partner_Function__c> newquoteconditionIntsruction_header_partner_function =new List<Quote_Header_Partner_Function__c>();
            for(Quote_Header_Partner_Function__c row:quoteHeaderPartnerFunctioninstruction_header){
                Quote_Header_Partner_Function__c conCopy = row.clone(false,true);
                conCopy.Quote__c =clonedQuote.Id;
                newquoteconditionIntsruction_header_partner_function.add(conCopy);
            }
            INSERT newquoteconditionIntsruction_header_partner_function; 
            //end--quote Header Partner Function
          
           // start--quote Checklist
           String allquoteChecklistFields=HttpUtils.getOneLevelLineItemRecords('Quote_Checklist__c','Quote__c',parentRecId);
            List<Quote_Checklist__c> quoteChecklistinstruction =new List<Quote_Checklist__c>();
            quoteChecklistinstruction=Database.query(allquoteChecklistFields);

            List<Quote_Checklist__c> newquoteChecklistIntsruction =new List<Quote_Checklist__c>();
            for(Quote_Checklist__c row:quoteChecklistinstruction){
                Quote_Checklist__c conCopy = row.clone(false,true);
                conCopy.Quote__c =clonedQuote.Id;
                newquoteChecklistIntsruction.add(conCopy);
            }
            INSERT newquoteChecklistIntsruction; 


        } catch (Exception e) {
            return e.getMessage();
        }
        return 'true '+clonedQuote.Name+','+clonedQuote.Id ;
    }

}