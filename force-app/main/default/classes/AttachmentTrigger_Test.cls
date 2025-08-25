@IsTest 
public class AttachmentTrigger_Test {
    
    static testMethod void testMethod1(){
        
       Lead newLead = new Lead() ;
       newLead.FirstName = 'Test';
       newLead.LastName = 'Mahi';
       newLead.Company = 'Apple';
       newLead.Status = 'New';
       Insert newLead;
        
        Attachment attach=new Attachment();       
        
        attach.Name='Unit Test Attachment';
        
        Blob bodyBlob = Blob.valueOf('Unit Test Attachment Body');
        
        attach.body = bodyBlob;
        
        attach.parentId = newLead.id;
        
        insert attach;
        delete attach;
        
    }
    
}