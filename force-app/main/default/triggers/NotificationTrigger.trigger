trigger NotificationTrigger on OrderItem (after insert, after update) {
    List<Messaging.SingleEmailMessage> emailsToSend = new List<Messaging.SingleEmailMessage>();

    for (OrderItem jobOpening : Trigger.new) {
    // Schedule Date 
        if (Trigger.isUpdate && jobOpening.First_Date__c != Trigger.oldMap.get(jobOpening.Id).First_Date__c) {
            system.debug('Order is' + jobOpening.Order_ID__c);
            system.debug('Order No is' + jobOpening.Order_Number__c);
            system.debug('Order SAP No is' + jobOpening.Order_SAP_Doc_No__c);
            system.debug('Schedule Date is' + jobOpening.First_Date__c);
            system.debug('User Name is ==>' + jobOpening.Order_Sales_Executive_Name__c);
            system.debug('User Email is ==>' + jobOpening.Order_Sales_Executive_Email__c);
            String userEmail = jobOpening.Order_Sales_Executive_Email__c != null ? jobOpening.Order_Sales_Executive_Email__c : null;
            system.debug('userEmail is'+ jobOpening.Order_Sales_Executive_Email__c);
            if (userEmail != null) {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                String[] toAddresses = new String[] { userEmail };
                mail.setToAddresses(toAddresses);
                
              /*  DateTime OrderDateTimeValue = DateTime.newInstance(jobOpening.Order_Date__c, Time.newInstance(0, 0, 0, 0));
                String  OrderDateFormattedDate = OrderDateTimeValue.format('dd-MM-yyyy');
                DateTime olddateTimeValue = DateTime.newInstance(Trigger.oldMap.get(jobOpening.Id).First_Date__c, Time.newInstance(0, 0, 0, 0));
                String oldFormattedDate = olddateTimeValue.format('dd-MM-yyyy');
                DateTime newdateTimeValue = DateTime.newInstance(jobOpening.First_Date__c, Time.newInstance(0, 0, 0, 0));
                String newFormattedDate = newdateTimeValue.format('dd-MM-yyyy'); */
                
                String OrderDateFormattedDate = (jobOpening.Order_Date__c != null) 
                    ? DateTime.newInstance(jobOpening.Order_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';

                String oldFormattedDate = (Trigger.oldMap.get(jobOpening.Id).First_Date__c != null) 
                    ? DateTime.newInstance(Trigger.oldMap.get(jobOpening.Id).First_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';

                String newFormattedDate = (jobOpening.First_Date__c != null) 
                    ? DateTime.newInstance(jobOpening.First_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';
                String recordLink = 'https://nosoftware-velocity-8078--uatorg.sandbox.my.salesforce.com/' + jobOpening.Id; // Replace 'yourInstance' with the actual instance name
                
                mail.setSubject('Schedule Date Updated for Order' + ' ' + jobOpening.Order_Number__c + ' ' + jobOpening.Order_Account_Name__c);
              //  String body = 'Hi ' + jobOpening.Order_Sales_Executive_Name__c + ', '+' ' + jobOpening.Order_SAP_Doc_No__c + ' ' + jobOpening.Order_Number__c;
                String body = 'Hi ' + jobOpening.Order_Sales_Executive_Name__c + ',<br>' + 
                'SBU:' + ' ' + jobOpening.Order_SBU__c + ',<br>' +  
                'Sales Order No:' + ' ' + jobOpening.Order_Number__c + ',<br>' +  
                'Sales Order Date:' + ' ' + OrderDateFormattedDate + ',<br>' +  
                'Customer Name:' + ' ' + jobOpening.Order_Account_Name__c + ',<br><br>' +
                'Schedule Date Updated from <b>' + oldFormattedDate + '</b> to <b>' + newFormattedDate + '</b>,<br><br><br>' + 
              //  'Please click on the link below to Validate the Sale order. ' + '.\n' +   + '\n' +
                'Please click on the link below to Validate the Sale order:'   + ',<br><br>' +
                ' <a href="' + recordLink + '">Detail Link</a>';
             //   <a href="' + recordLink + '">Detail Link</a>';    
              //   + recordLink;  
              //  'First Date Updated to this ' + Trigger.oldMap.get(jobOpening.Id).First_Date__c + ' ' + 'to this ' + ' ' + jobOpening.First_Date__c;  
               // jobOpening.Order_SAP_Doc_No__c + '\n' + 
               // jobOpening.Order_Number__c;
                mail.setHtmlBody(body); // Set the email body as HTML
                mail.setPlainTextBody(body);
                emailsToSend.add(mail);
            }
        }
        
        //Planning Date
        
        if (Trigger.isUpdate && jobOpening.Planning_Ready_by_Date__c != Trigger.oldMap.get(jobOpening.Id).Planning_Ready_by_Date__c) {
            system.debug('Order is' + jobOpening.Order_ID__c);
            system.debug('Order No is' + jobOpening.Order_Number__c);
            system.debug('Order SAP No is' + jobOpening.Order_SAP_Doc_No__c);
            system.debug('Planning is' + jobOpening.Planning_Ready_by_Date__c);
            system.debug('User Name is ==>' + jobOpening.Order_Sales_Executive_Name__c);
            system.debug('User Email is ==>' + jobOpening.Order_Sales_Executive_Email__c);
            String userEmail = jobOpening.Order_Sales_Executive_Email__c != null ? jobOpening.Order_Sales_Executive_Email__c : null;
            system.debug('userEmail is'+ jobOpening.Order_Sales_Executive_Email__c);
            if (userEmail != null) {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                String[] toAddresses = new String[] { userEmail };
                mail.setToAddresses(toAddresses);
       
                
                String OrderDateFormattedDate = (jobOpening.Order_Date__c != null) 
                    ? DateTime.newInstance(jobOpening.Order_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';

                String oldFormattedDate = (Trigger.oldMap.get(jobOpening.Id).Planning_Ready_by_Date__c != null) 
                    ? DateTime.newInstance(Trigger.oldMap.get(jobOpening.Id).Planning_Ready_by_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';

                String newFormattedDate = (jobOpening.Planning_Ready_by_Date__c != null) 
                    ? DateTime.newInstance(jobOpening.Planning_Ready_by_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';
                String recordLink = 'https://nosoftware-velocity-8078--uatorg.sandbox.my.salesforce.com/' + jobOpening.Id; // Replace 'yourInstance' with the actual instance name
                
                mail.setSubject('Planning Date Updated for Order' + ' ' + jobOpening.Order_Number__c + ' ' + jobOpening.Order_Account_Name__c);
                String body = 'Hi ' + jobOpening.Order_Sales_Executive_Name__c + ',<br>' + 
                'SBU:' + ' ' + jobOpening.Order_SBU__c + ',<br>' +  
                'Sales Order No:' + ' ' + jobOpening.Order_Number__c + ',<br>' +  
                'Sales Order Date:' + ' ' + OrderDateFormattedDate + ',<br>' +  
                'Customer Name:' + ' ' + jobOpening.Order_Account_Name__c + ',<br><br>' +
                'Planning Date Updated from <b>' + oldFormattedDate + '</b> to <b>' + newFormattedDate + '</b>,<br><br><br>' + 
                'Please click on the link below to Validate the Sale order:'   + ',<br><br>' +
                ' <a href="' + recordLink + '">Detail Link</a>';
                mail.setHtmlBody(body); // Set the email body as HTML
                mail.setPlainTextBody(body);
                emailsToSend.add(mail);
            }
        }
        
        // Logistics Date
        
        if (Trigger.isUpdate && jobOpening.Logistics_Vehicle_Placement_Date__c != Trigger.oldMap.get(jobOpening.Id).Logistics_Vehicle_Placement_Date__c) {
      //    if (Trigger.isUpdate && Trigger.oldMap.containsKey(jobOpening.Id) && Trigger.oldMap.get(jobOpening.Id).Logistics_Vehicle_Placement_Date__c != null && jobOpening.Logistics_Vehicle_Placement_Date__c != null && jobOpening.Logistics_Vehicle_Placement_Date__c != Trigger.oldMap.get(jobOpening.Id).Logistics_Vehicle_Placement_Date__c) {
            system.debug('Order is' + jobOpening.Order_ID__c);
            system.debug('Order No is' + jobOpening.Order_Number__c);
            system.debug('Order SAP No is' + jobOpening.Order_SAP_Doc_No__c);
            system.debug('Logistics is' + jobOpening.Logistics_Vehicle_Placement_Date__c);
            system.debug('User Name is ==>' + jobOpening.Order_Sales_Executive_Name__c);
            system.debug('User Email is ==>' + jobOpening.Order_Sales_Executive_Email__c);
            String userEmail = jobOpening.Order_Sales_Executive_Email__c != null ? jobOpening.Order_Sales_Executive_Email__c : null;
            system.debug('userEmail is'+ jobOpening.Order_Sales_Executive_Email__c);
            if (userEmail != null) {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                String[] toAddresses = new String[] { userEmail };
                mail.setToAddresses(toAddresses);
            
                
                String OrderDateFormattedDate = (jobOpening.Order_Date__c != null) 
                    ? DateTime.newInstance(jobOpening.Order_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';

                String oldFormattedDate = (Trigger.oldMap.get(jobOpening.Id).Logistics_Vehicle_Placement_Date__c != null) 
                    ? DateTime.newInstance(Trigger.oldMap.get(jobOpening.Id).Logistics_Vehicle_Placement_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';

                String newFormattedDate = (jobOpening.Logistics_Vehicle_Placement_Date__c != null) 
                    ? DateTime.newInstance(jobOpening.Logistics_Vehicle_Placement_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';
                String recordLink = 'https://nosoftware-velocity-8078--uatorg.sandbox.my.salesforce.com/' + jobOpening.Id; // Replace 'yourInstance' with the actual instance name
                
                mail.setSubject('Logistics Date Updated for Order' + ' ' + jobOpening.Order_Number__c + ' ' + jobOpening.Order_Account_Name__c);
              //  String body = 'Hi ' + jobOpening.Order_Sales_Executive_Name__c + ', '+' ' + jobOpening.Order_SAP_Doc_No__c + ' ' + jobOpening.Order_Number__c;
                String body = 'Hi ' + jobOpening.Order_Sales_Executive_Name__c + ',<br>' + 
                'SBU:' + ' ' + jobOpening.Order_SBU__c + ',<br>' +  
                'Sales Order No:' + ' ' + jobOpening.Order_Number__c + ',<br>' +  
                'Sales Order Date:' + ' ' + OrderDateFormattedDate + ',<br>' +  
                'Customer Name:' + ' ' + jobOpening.Order_Account_Name__c + ',<br><br>' +
                'Logistics Date Updated to this <b>' + oldFormattedDate + '</b> to <b>' + newFormattedDate  + '</b>,<br><br><br>' +
              //  'Please click on the link below to Validate the Sale order. ' + '.\n' +   + '\n' +
                'Please click on the link below to Validate the Sale order:'   + ',<br><br>' +
                ' <a href="' + recordLink + '">Detail Link</a>';
             //   <a href="' + recordLink + '">Detail Link</a>';    
              //   + recordLink;  
              //  'First Date Updated to this ' + Trigger.oldMap.get(jobOpening.Id).First_Date__c + ' ' + 'to this ' + ' ' + jobOpening.First_Date__c;  
               // jobOpening.Order_SAP_Doc_No__c + '\n' + 
               // jobOpening.Order_Number__c;
                mail.setHtmlBody(body); // Set the email body as HTML
                mail.setPlainTextBody(body);
                emailsToSend.add(mail);
            }
        } 
        
        //RM confirmation
        
        if (Trigger.isUpdate && jobOpening.Planning_RM_Confirmation__c != Trigger.oldMap.get(jobOpening.Id).Planning_RM_Confirmation__c) {
            system.debug('Order is' + jobOpening.Order_ID__c);
            system.debug('Order No is' + jobOpening.Order_Number__c);
            system.debug('Order SAP No is' + jobOpening.Order_SAP_Doc_No__c);
            system.debug('RM confirmation is' + jobOpening.Planning_RM_Confirmation__c);
            system.debug('User Name is ==>' + jobOpening.Order_Sales_Executive_Name__c);
            system.debug('User Email is ==>' + jobOpening.Order_Sales_Executive_Email__c);
            String userEmail = jobOpening.Order_Sales_Executive_Email__c != null ? jobOpening.Order_Sales_Executive_Email__c : null;
            system.debug('userEmail is'+ jobOpening.Order_Sales_Executive_Email__c);
            if (userEmail != null) {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                String[] toAddresses = new String[] { userEmail };
                mail.setToAddresses(toAddresses);
                
                String OrderDateFormattedDate = (jobOpening.Order_Date__c != null) 
                    ? DateTime.newInstance(jobOpening.Order_Date__c, Time.newInstance(0, 0, 0, 0)).format('dd-MM-yyyy') 
                    : 'N/A';
 
                String recordLink = 'https://nosoftware-velocity-8078--uatorg.sandbox.my.salesforce.com/' + jobOpening.Id; // Replace 'yourInstance' with the actual instance name
                
                mail.setSubject('RM confirmation Updated for Order' + ' ' + jobOpening.Order_Number__c + ' ' + jobOpening.Order_Account_Name__c);
                String body = 'Hi ' + jobOpening.Order_Sales_Executive_Name__c + ',<br>' + 
                'SBU:' + ' ' + jobOpening.Order_SBU__c + ',<br>' +  
                'Sales Order No:' + ' ' + jobOpening.Order_Number__c + ',<br>' +  
                'Sales Order Date:' + ' ' + OrderDateFormattedDate + ',<br>' +  
                'Customer Name:' + ' ' + jobOpening.Order_Account_Name__c + ',<br><br>' +
                'RM confirmation Updated from <b>' + Trigger.oldMap.get(jobOpening.Id).Planning_RM_Confirmation__c + '</b> to <b>' + jobOpening.Planning_RM_Confirmation__c + '</b>,<br><br><br>' + 
                'Please click on the link below to Validate the Sale order:'   + ',<br><br>' +
                ' <a href="' + recordLink + '">Detail Link</a>';
          
                mail.setHtmlBody(body); // Set the email body as HTML
                mail.setPlainTextBody(body);
                emailsToSend.add(mail);
            }
        }

    }

    // Send all emails in a single bulk operation
    if (!emailsToSend.isEmpty()) {
        Messaging.sendEmail(emailsToSend);
    }
}