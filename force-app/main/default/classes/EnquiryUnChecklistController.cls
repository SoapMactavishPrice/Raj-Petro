/*******************************************************************************************
* EnquiryUnChecklistController.class
 
* Author	:    
* Purpose	:   
* Date	    :   18/12/2023		 
--------------------------------------------------------------------------------------------
Version  	Date  			Author     		Remarks  
v1		    18/12/2023		Amol			To update checklist
=======     ===========   	========		======================
*******************************************************************************************/
public class EnquiryUnChecklistController {
    public List<Enquiry_Checklist__c> selectedRecords{get;set;}
	public EnquiryUnChecklistController(ApexPages.StandardSetController ssc) {
        
        selectedRecords = (List<Enquiry_Checklist__c>)ssc.getSelected();
    	//System.debug('selectedRecords'+selectedRecords); 
 }
    public PageReference Save()
    {
       	System.debug('selectedRecords'+selectedRecords);
        Set<id>ids=new set<Id>();
        string enqId='';
        for(Enquiry_Checklist__c ec:selectedRecords)
        {
            ids.add(ec.id);
           
        }
        
        List<Enquiry_Checklist__c> ecList=[Select id,name,checked__c,Enquiry__c from Enquiry_Checklist__c where id in:ids];
        for(Enquiry_Checklist__c ec:ecList)
        {
            ec.Checked__c=false;
        } 
        if(ecList.size()>0)
        	update ecList;
        
		if(ecList.size()>0)
        {
          enqId= ecList[0].Enquiry__c;
        }        
        pagereference pg=new pagereference('/'+enqId);
         
         return new PageReference('/'+enqId);
       // pg.setRedirect(true);
       // return pg; 
    }
    
}