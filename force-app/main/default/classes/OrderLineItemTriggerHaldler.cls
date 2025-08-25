public class OrderLineItemTriggerHaldler {
    
    public static void DeleteOrderRecrod(List<OrderItem> newList){
        
        List<Id> listIds = new List<Id>();
        
        for(OrderItem  Line: newList){
            listIds.add(Line.Id);
        }
        system.debug('listIds'+listIds);
          
        List<Order_Condition__c> ocList = new List<Order_Condition__c>([Select Id From Order_Condition__c WHERE Order_Product__c IN :listIds]);
        
        if(!ocList.isEmpty()){
            
            delete ocList;
        }
        
    }
    
    // Public method
    public static void sendMail(List<String> address, String subject, String body) {
        // Create an email message object
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(address);
        mail.setSubject(subject);
        mail.setHtmlBody(body);
        // Pass this email message to the built-in sendEmail method 
        // of the Messaging class
        Messaging.SendEmailResult[] results = Messaging.sendEmail(
                                 new Messaging.SingleEmailMessage[] { mail });
        // Call a helper method to inspect the returned results
        inspectResults(results);
    }
    // Helper method
    private static Boolean inspectResults(Messaging.SendEmailResult[] results) {
        Boolean sendResult = true;
        // sendEmail returns an array of result objects.
        // Iterate through the list to inspect results. 
        // In this class, the methods send only one email, 
        // so we should have only one result.
        for (Messaging.SendEmailResult res : results) {
            if (res.isSuccess()) {
                System.debug('Email sent successfully');
            }
            else {
                sendResult = false;
                System.debug('The following errors occurred: ' + res.getErrors());                 
            }
        }
        return sendResult;
    }

}