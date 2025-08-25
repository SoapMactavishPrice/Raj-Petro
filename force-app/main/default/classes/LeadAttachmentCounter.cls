public class LeadAttachmentCounter {
   public static void updateAttachmentCount(List<Lead> leads) {
        List<Id> leadIds = new List<Id>();
        
        for (Lead leadRecord : leads) {
            leadIds.add(leadRecord.Id);
        }

        Map<Id, Integer> leadAttachmentCountMap = new Map<Id, Integer>();
        for (AggregateResult result : [
            SELECT ParentId, COUNT(Id) attachmentCount
            FROM Attachment
            WHERE ParentId IN :leadIds
            GROUP BY ParentId
        ]) {
            leadAttachmentCountMap.put((Id) result.get('ParentId'), (Integer) result.get('attachmentCount'));
        }

        List<Lead> leadsToUpdate = new List<Lead>();
        for (Lead leadRecord : leads) {
            Integer attachmentCount = leadAttachmentCountMap.get(leadRecord.Id);
            leadRecord.Counts_of_Attachment__c= attachmentCount != null ? attachmentCount : 0;
            leadsToUpdate.add(leadRecord);
        }

        if (!leadsToUpdate.isEmpty()) {
            update leadsToUpdate;
        }
    }
}