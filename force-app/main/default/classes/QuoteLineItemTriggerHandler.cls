public class QuoteLineItemTriggerHandler {

public static void DeleteQuoteLineRecord(List<QuoteLineItem> newList){

         List<id> listIds = new List<id>(); 

        for(QuoteLineItem Line: newList){

            listIds.Add(Line.id);

        }

        system.debug('listIds'+listIds);

        List<Quote_Condition__c > ecList = new List<Quote_Condition__c >([SELECT id FROM Quote_Condition__c WHERE Quote_Product__c IN :listIds]);

        if(!ecList.isEmpty()){

          delete ecList;

        }

    }
    }