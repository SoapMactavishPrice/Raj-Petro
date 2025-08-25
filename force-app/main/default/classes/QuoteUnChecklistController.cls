/*******************************************************************************************
* QuoteChecklistController.class
 
* Author	:    
* Purpose	:   
* Date	    :   18/12/2023		 
--------------------------------------------------------------------------------------------
Version  	Date  			Author     		Remarks  
v1		    18/12/2023		Amol			To update checklist
=======     ===========   	========		======================
*******************************************************************************************/
public class QuoteUnChecklistController {
    public List<Quote_Checklist__c> selectedRecords{get;set;}
	public QuoteUnChecklistController(ApexPages.StandardSetController ssc) {
        
        selectedRecords = (List<Quote_Checklist__c>)ssc.getSelected();
    	//System.debug('selectedRecords'+selectedRecords); 
 }
    public PageReference Save()
    {
       	System.debug('selectedRecords'+selectedRecords);
        Set<id>ids=new set<Id>();
        string qId='';
        for(Quote_Checklist__c ec:selectedRecords)
        {
            ids.add(ec.id);
           
        }
        
        List<Quote_Checklist__c> ecList=[Select id,name,checked__c,Quote__c from Quote_Checklist__c where id in:ids];
        for(Quote_Checklist__c ec:ecList)
        {
            ec.Checked__c=false;
        } 
        if(ecList.size()>0)
        	update ecList;
        
		if(ecList.size()>0)
        {
          qId= ecList[0].Quote__c;
        }        
        pagereference pg=new pagereference('/'+qId);
        return new PageReference('/'+qId);
       // pg.setRedirect(true);
       // return pg; 
    }
    
}