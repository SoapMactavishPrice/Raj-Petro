public class EditAllOptyLineItems {
    
    public string currentRecID{get;set;}
    public List<OpportunityLineItem> oppList {get;set;}
    
    public EditAllOptyLineItems(){
        
        currentRecID=ApexPages.CurrentPage().getparameters().get('id');
        
        oppList=[SELECT Id, Name, Product2Id , Quantity, UnitPrice, Discount, Description, Sales_UOM__c,
                 ListPrice,TotalPrice,Tax_Code__c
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