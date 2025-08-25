trigger AttachmentTrigger on Attachment (after insert, after delete) {
    
    if (Trigger.isAfter) {
        if (Trigger.isInsert || Trigger.isDelete) {
            List<Id> leadIds = new List<Id>();

            if (Trigger.isInsert) {
                for (Attachment attachment : Trigger.new) {
                    if (attachment.ParentId.getSObjectType() == Lead.SObjectType) {
                        leadIds.add(attachment.ParentId);
                    }
                }
            }

            if (Trigger.isDelete) {
                for (Attachment attachment : Trigger.old) {
                    if (attachment.ParentId.getSObjectType() == Lead.SObjectType) {
                        leadIds.add(attachment.ParentId);
                    }
                }
            }

            if (!leadIds.isEmpty()) {
                List<Lead> leadsToUpdate = [SELECT Id FROM Lead WHERE Id IN :leadIds];
                LeadAttachmentCounter.updateAttachmentCount(leadsToUpdate);
            }
        }
    }
}