public class OpportunityLineItemTriggerHandler {

public static void DeleteOpportunityRecord(List<OpportunityLineItem > newList){

         List<id> listIds = new List<id>(); 

        for(OpportunityLineItem  Line: newList){

            listIds.Add(Line.id);

        }

        system.debug('listIds'+listIds);

        List<Enquiry_Condition__c> ecList = new List<Enquiry_Condition__c>([SELECT id FROM Enquiry_Condition__c WHERE Enquiry_Product__c IN :listIds]);

        if(!ecList.isEmpty()){

          delete ecList;

        }

    }
    }