public with sharing class LeadFileCountHandler {
    public static void handleContentDocumentLinkChange(List<ContentDocumentLink> newLinks, Map<Id, ContentDocumentLink> oldMap) {
        Set<Id> leadIdsToUpdate = new Set<Id>();

        // Collect Lead Ids affected by changes to ContentDocumentLink records
        for (ContentDocumentLink link : newLinks) {
            leadIdsToUpdate.add(link.LinkedEntityId);
        }

        // Update Lead records with the count of related files
        updateLeadFileCounts(leadIdsToUpdate);
    }

    public static void updateLeadFileCounts(Set<Id> leadIds) {
        List<Lead> leadsToUpdate = new List<Lead>();

        // Query and update the count of related files for each Lead
        for (Id leadId : leadIds) {
            Integer fileCount = [SELECT COUNT() FROM ContentDocumentLink WHERE LinkedEntityId = :leadId];
            leadsToUpdate.add(new Lead(Id = leadId, Counts_of_Attachment__c = fileCount));
        }

        // Update Lead records
        if (!leadsToUpdate.isEmpty()) {
            update leadsToUpdate;
        }
    }
}