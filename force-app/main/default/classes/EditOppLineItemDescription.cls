public class EditOppLineItemDescription {
    public string currentRecID{get;set;}
    public List<OpportunityLineItem> oppList {get;set;}
    
    public EditOppLineItemDescription(){
        
        currentRecID=ApexPages.CurrentPage().getparameters().get('id');
        
        oppList=[SELECT Id, Name, Product2Id , Quantity, UnitPrice, Discount, Description, Sales_UOM__c,
                 ListPrice
                 FROM OpportunityLineItem where OpportunityId=:currentRecID]; 
        
        system.debug('oppList>>>>>>>'+oppList);  
    }
    
    Public Pagereference Save(){
        
        if(oppList.size()>0){
            system.debug('oppList======'+oppList);   
            update oppList; 
        }        
        pagereference pg= new pagereference('/'+currentRecID);
        pg.setRedirect(true);
        return pg;  
    }
    
    Public Pagereference Cancel(){
        
        pagereference pg=new pagereference('/'+currentRecID);
        pg.setRedirect(true);
        return pg;        
    } 
}