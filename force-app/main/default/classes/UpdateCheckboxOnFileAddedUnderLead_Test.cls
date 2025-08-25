@IsTest
public class UpdateCheckboxOnFileAddedUnderLead_Test {
public static testmethod void test1(){
        // Create a Lead record for testing
        Lead testLead = new Lead(
            FirstName = 'Test',
            LastName = 'Lead',
            Company = 'Test Company',
            Status ='New'
        );
        insert testLead;

        ContentVersion testContentVersion = new ContentVersion(
            Title = 'Test Content',
            PathOnClient = 'test.txt',
            VersionData = Blob.valueOf('Test Content Data')
        );
        insert testContentVersion;
        
         // Retrieve the inserted Lead record
        testLead = [SELECT Id, HasFilesAttached__c FROM Lead WHERE Id = :testLead.Id];

      /*  // Create a test ContentDocumentLink
        ContentDocumentLink testCDL = new ContentDocumentLink(
            ContentDocumentId = testContentVersion.ContentDocumentId,
            LinkedEntityId = testLead.Id,
            ShareType = 'V'
        );
        insert testCDL;

       
        

        // Verify that the checkbox field on the Lead is updated to true
        System.assertEquals(true, testLead.HasFilesAttached__c, 'Checkbox field should be true after inserting a ContentDocumentLink');

        // Clean up: Delete the test Lead record and ContentDocumentLink record
        delete testLead;
        delete testCDL;  */
    }
}