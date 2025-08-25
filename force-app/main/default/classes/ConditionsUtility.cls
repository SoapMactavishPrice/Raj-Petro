public class ConditionsUtility {
    
    public list<Enquiry_Condition__c> getConditions(List<OpportunityLineItem> opLine)
    {
        List<Enquiry_Condition__c> opCondition =new List<Enquiry_Condition__c>();
        List<Condition__c> cList=new List<Condition__c>();
        Map<Integer,Enquiry_Condition__c> cMap=new Map<Integer,Enquiry_Condition__c>();
        
        cList=[select id,name,Calculation_Type__c,Condition_code__c,Condition_Desc__c,Document_Type__c,From_No__c,Plus_Minus__c,Step_No__c,To_No__c from Condition__c where Condition_code__r.Active__c=true order by Step_No__c asc];
        
        for(OpportunityLineItem opl:opLine)
        {
            for(Condition__c c:cList)
            {
                Enquiry_Condition__c ec=new Enquiry_Condition__c();
                ec.Enquiry_Product__c=opl.id;
                ec.Enquiry__c=opl.OpportunityId;
                ec.Step_No__c=c.Step_No__c;
                ec.Calculation_Type__c=c.Calculation_Type__c;
                ec.name=c.Condition_Desc__c;
                ec.From_Step_No__c=c.From_No__c;
                ec.To_Step_No__c=c.To_No__c;
                ec.PlusMinus__c=c.Plus_Minus__c;
                if(c.Step_No__c==10)
                {
                    ec.Amount__c=opl.UnitPrice;
                }  
                else
                {
                    if(c.From_No__c==c.To_No__c)
                    {
                       ec.Amount__c= cMap.get(Integer.valueOf(c.From_No__c)).Amount__c;                      
                    }
                    else
                    {
                        Double amount=0;
                        for(Integer i:cMap.keySet())
                        {
                            if(i>=Integer.valueOf(c.From_No__c)&& i<=Integer.valueOf(c.To_No__c))
                            {
                                amount=amount+(cMap.get(i).PlusMinus__c*cMap.get(i).Amount__c); 
                                if(ec.Condition_Type__c=='Quantity')
                                {
                                    
                                }else
                                {
                                    if(ec.Condition_Type__c=='Fixed')
                                    {
                                        
                                    }
                                    else //If percentage
                                    {
                                        
                                    }
                                }
                                
                            }
                        }
                        ec.Amount__c=amount;
                    }
                    
                }
                cMap.put(Integer.valueOf(ec.Step_No__c),ec);
                opCondition.add(ec);
            }
        }
        
        return opCondition;
    }
}