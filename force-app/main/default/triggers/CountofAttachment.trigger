trigger CountofAttachment on ContentDocumentLink (after insert, after delete) {
    
   if (Trigger.isAfter) {
        if (Trigger.isInsert || Trigger.isDelete) {
            List<Id> leadIds = new List<Id>();

            if (Trigger.isInsert) {
                for (ContentDocumentLink link : Trigger.new) {
                    if (link.LinkedEntityId.getSObjectType() == Lead.SObjectType) {
                        leadIds.add(link.LinkedEntityId);
                    }
                }
            }

            if (Trigger.isDelete) {
                for (ContentDocumentLink link : Trigger.old) {
                    if (link.LinkedEntityId.getSObjectType() == Lead.SObjectType) {
                        leadIds.add(link.LinkedEntityId);
                    }
                }
            }

            if (!leadIds.isEmpty()) {
                List<Lead> leadsToUpdate = [SELECT Id FROM Lead WHERE Id IN :leadIds];
                LeadFileCounter.updateFileCount(leadIds);
            }
        } 
    }
}