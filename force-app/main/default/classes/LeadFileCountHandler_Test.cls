@isTest(seealldata=true)
Public class LeadFileCountHandler_Test {
    static testmethod void testmethod1(){
        Test.startTest();
         Lead testLead = new Lead(
            FirstName = 'Test',
            LastName = 'Lead',
            Company = 'Test Company',
            Status ='New'
        );
        insert testLead;
        
        List<Lead> ld = [Select id,name from Lead limit 10];
        set<id> lid = new set<id>();
        lid.add(testLead.Id);
        
        ContentVersion content=new ContentVersion(); 
        content.Title='Header_Picture1'; 
        content.PathOnClient='/' + content.Title + '.jpg'; 
        Blob bodyBlob=Blob.valueOf('Unit Test ContentVersion Body'); 
        content.VersionData=bodyBlob; 
        //content.LinkedEntityId=sub.id;
        content.origin = 'H';
        insert content;
        ContentDocumentLink contentlink=new ContentDocumentLink();
        contentlink.LinkedEntityId=testLead.id;
        contentlink.contentdocumentid=[select contentdocumentid from contentversion where id =: content.id].contentdocumentid;
        contentlink.ShareType = 'I';
        contentlink.Visibility = 'AllUsers'; 
        insert contentlink;
        List<ContentVersion> contentVersions = new List<ContentVersion>([
                SELECT Id, ContentDocumentId FROM ContentVersion
        ]);
        List<ContentDocumentLink> documents = [SELECT Id FROM ContentDocumentLink where Id =:testLead.Id];
        Map<Id, ContentDocumentLink> mapCV = new Map<Id, ContentDocumentLink>();



        

        LeadFileCountHandler lc = new LeadFileCountHandler();
        LeadFileCountHandler.updateLeadFileCounts(lid);
        LeadFileCountHandler.handleContentDocumentLinkChange(documents,mapCV);
        delete contentlink;
        Test.stopTest();

    }

}