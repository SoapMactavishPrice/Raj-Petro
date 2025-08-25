public class OrderUnChecklistController {
public List<Order_Checklist__c> selectedRecords{get;set;}
	public OrderUnChecklistController(ApexPages.StandardSetController ssc) {
        
        selectedRecords = (List<Order_Checklist__c>)ssc.getSelected();
    	//System.debug('selectedRecords'+selectedRecords); 
 }
    public PageReference Save()
    {
       	System.debug('selectedRecords'+selectedRecords);
        Set<id>ids=new set<Id>();
        string enqId='';
        for(Order_Checklist__c ec:selectedRecords)
        {
            ids.add(ec.id);
           
        }
        
        List<Order_Checklist__c> ecList=[Select id,name,checked__c,Order__c from Order_Checklist__c where id in:ids];
        for(Order_Checklist__c ec:ecList)
        {
            ec.Checked__c=false;
        } 
        if(ecList.size()>0)
        	update ecList;
        
		if(ecList.size()>0)
        {
          enqId= ecList[0].Order__c;
        }        
        pagereference pg=new pagereference('/'+enqId);
        pg.setRedirect(true);
        return pg; 
    }
    
}