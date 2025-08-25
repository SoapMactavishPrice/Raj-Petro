trigger OrderProductTrigger on OrderItem (before delete,after update) {
    if(Trigger.isdelete)
    {
    
    OrderLineItemTriggerHaldler.DeleteOrderRecrod(Trigger.Old);
	}
    if(Trigger.isAfter && Trigger.isUpdate){
        System.debug('Trigger.new '+Trigger.new);
        System.debug('Trigger.new '+Trigger.new.size());
        Set<String> LogisticordSets=new Set<String>();
        Set<String> PlannerordSets=new Set<String>();
        
        for(OrderItem row:Trigger.new){
            if(row.Planning_Ready_by_Date__c !=null){
                if(row.Planning_RM_Confirmation__c != Trigger.oldMap.get(row.Id).Planning_RM_Confirmation__c && row.Planning_RM_Confirmation__c== 'Yes'){
                    LogisticordSets.add(row.OrderId);
                }
            }
            
            if(row.Logistics_Vehicle_Placement_Date__c !=null){
                if(row.Logistics_Vehicle_Placement_Date__c != Trigger.oldMap.get(row.Id).Logistics_Vehicle_Placement_Date__c){
                    PlannerordSets.add(row.OrderId);
                }
            }
        }
        if(LogisticordSets.size()>0){
            List<String> idList = new List<String>();
            List<String> mailToAddresses = new List<String>(); 
            
            Group gp =[select Id,Name , (SELECT UserOrGroupId FROM GroupMembers)  from Group where Name ='Logistic Team' ];
            map <string ,Id> queuesmap = new map<string,Id>();
            for (GroupMember gm : gp.GroupMembers) {
                idList.add(gm.UserOrGroupId);
            }
            List<User> userList = [SELECT Email FROM User WHERE Id IN :idList];
            for(User u : userList) {
                mailToAddresses.add(u.email);
            } 
            String s='';
            List<Order> ordList=[SELECT Id,OrderNumber FROM Order WHERE ID IN:LogisticordSets];
            for(Order row:ordList){
                s=row.OrderNumber+','+s;
            }
            String link =URL.getOrgDomainUrl().toExternalForm()+'/'+'lightning/n/Export_Fullfillment_Planning';
            String mailContent='Hello Team, <br/><br/>Please update your Vessel Date and remarks for Order No "'+s+'" from below link <br/> <a href="'+link+'">Click Here </a>';
            OrderLineItemTriggerHaldler.sendMail(mailToAddresses, 'Planner Team requested Vessel Date', mailContent);
        }
        
        if(PlannerordSets.size()>0){
            List<String> idList = new List<String>();
            List<String> mailToAddresses = new List<String>(); 
            
            Group gp =[select Id,Name , (SELECT UserOrGroupId FROM GroupMembers)  from Group where Name ='Logistic Team' ];
            map <string ,Id> queuesmap = new map<string,Id>();
            for (GroupMember gm : gp.GroupMembers) {
                idList.add(gm.UserOrGroupId);
            }
            List<User> userList = [SELECT Email FROM User WHERE Id IN :idList];
            for(User u : userList) {
                mailToAddresses.add(u.email);
            } 
            String s='';
            List<Order> ordList=[SELECT Id,OrderNumber FROM Order WHERE ID IN:PlannerordSets];
            for(Order row:ordList){
                s=row.OrderNumber+','+s;
            }
            String link =URL.getOrgDomainUrl().toExternalForm()+'/'+'lightning/n/Export_Fullfillment_Planning';
            String mailContent='Hello Team, <br/><br/>Logistic Team updated Vessel Date for Order No "'+s+'" from below link <br/> <a href="'+link+'">Click Here </a>';
            OrderLineItemTriggerHaldler.sendMail(mailToAddresses, 'Details updated by Logistic Team', mailContent);
        }
    }
}