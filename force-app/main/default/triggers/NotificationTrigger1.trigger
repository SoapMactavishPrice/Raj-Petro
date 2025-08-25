trigger NotificationTrigger1 on OrderItem (after insert, after update) { 
    List<Messaging.SingleEmailMessage> emailsToSend = new List<Messaging.SingleEmailMessage>();
    Set<String> userEmails = new Set<String>();
    String templateName = 'Schedule Date'; // Set your email template name here
    Id templateId;

    // Attempt to retrieve the email template by name
    List<EmailTemplate> templates = [SELECT Id FROM EmailTemplate WHERE Name = :templateName LIMIT 1];
    
    if (templates.isEmpty()) {
        System.debug('Email template not found: ' + templateName);
        return; // Exit the trigger if no template is found
    } else {
        templateId = templates[0].Id; // Assign the ID from the found template
    }

    // Gather unique user emails
    for (OrderItem jobOpening : Trigger.new) {
        if (Trigger.isUpdate && jobOpening.First_Date__c != Trigger.oldMap.get(jobOpening.Id).First_Date__c) {
            String userEmail = jobOpening.Order_Sales_Executive_Email__c;
            if (userEmail != null) {
                userEmails.add(userEmail);
            }
        }
    }

    // Query Users by email
    Map<String, User> userMap = new Map<String, User>();
    for (User user : [SELECT Id, Email FROM User WHERE Email IN :userEmails]) {
        userMap.put(user.Email, user);
    }

    // Create emails
    for (OrderItem jobOpening : Trigger.new) {
        if (Trigger.isUpdate && jobOpening.First_Date__c != Trigger.oldMap.get(jobOpening.Id).First_Date__c) {
            String userEmail = jobOpening.Order_Sales_Executive_Email__c;
            User user = userMap.get(userEmail);
            if (user != null) {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                mail.setTemplateId(templateId); // Set the email template ID here
                mail.setTargetObjectId(user.Id); // Set the User ID as targetObjectId
                mail.setSaveAsActivity(false); // Set this flag to false

                // Do not set WhatId for emails sent to users
                emailsToSend.add(mail);
            }
        }
    }

    // Send all emails in a single bulk operation
    if (!emailsToSend.isEmpty()) {
        Messaging.sendEmail(emailsToSend);
    }
}