public class LeadFileCounter {
    public static void updateFileCount(List<Id> leadIds) {
        Map<Id, Integer> leadFileCountMap = new Map<Id, Integer>();
        for (AggregateResult result : [
            SELECT LinkedEntityId, COUNT(Id) fileCount
            FROM ContentDocumentLink
            WHERE LinkedEntityId IN :leadIds
           // AND ContentDocument.FileType IN ('SNOTE')
            GROUP BY LinkedEntityId
        ]) {
            leadFileCountMap.put((Id) result.get('LinkedEntityId'), (Integer) result.get('fileCount'));
        }

        List<Lead> leadsToUpdate = new List<Lead>();
        for (Id leadId : leadIds) {
            Integer fileCount = leadFileCountMap.get(leadId);
            Lead leadRecord = new Lead(Id = leadId);
            leadRecord.Counts_of_Attachment__c = fileCount != null ? fileCount : 0;
            leadsToUpdate.add(leadRecord);
        }

        if (!leadsToUpdate.isEmpty()) {
            update leadsToUpdate;
        }
    }
}