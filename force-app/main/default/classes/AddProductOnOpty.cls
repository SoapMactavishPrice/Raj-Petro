global class AddProductOnOpty {
    public id rid{get;set;}
    public integer pageNo{get;set;}
    public integer noOfRec=10;
    public integer totalRec{get;set;}
    public integer offset{get;set;}
    public boolean islast{get;set;}
    public boolean isFirst{get;set;}
    public integer totalPages{get;set;}
    public Boolean showList{get;set;}
    public Boolean  showForm{get;set;}
    Public String Related{get;set;}
    public String SearchText{get;set;}
    public Map<String,String> valueMap{get;set;}
    public list<wrapProduct> wrapList{get;set;}
    public map<id,id> selectedproduct {get;set;}
    public List<OpportunityLineItem> bLineList{get;set;}
    public list<pricebookentry> pList{get;set;}
    public Opportunity oppty{get;set;}
    public List<Sales_Area_and_Plant__c> sap{get;set;}
    public List<SelectOption> saplist{get;set;}
    public List<Plant_Code__c> pcode{get;set;}
    public List<SelectOption> pcodelist{get;set;}
    public List<SelectOption> baseulist{get;set;}
    public list<wrapOpptyLine> opList{get;set;}
    // required for getDiscount
    public String pid {get;set;}
    public String uom {get;set;}
    public String qty {get;set;}
    set<String> acctben = new set<String>();
    public List<SelectOption> options { get; set; }
    public AddProductOnOpty()
    {
        SearchText=null;
        pageNo=1;
        offset=noOfRec*(pageNo-1);
        showList=true;
        showForm=false;
        isFirst=true;
        selectedproduct=new Map<id,id>();
        wrapList=new list<wrapProduct>();
        valueMap=new Map<String,String>();
        bLineList=new list<OpportunityLineItem>();
        opList=new List<wrapOpptyLine>();
        options = new List<SelectOption>();
        rid=ApexPages.currentPage().getParameters().get('id');
        oppty=[select id,name,accountId,SBU1__c,pricebook2id,Distribution_Channel__c,Sales_Organisation__c,Plant_Code__c,Plant_Code__r.name,account.Plant_Code__c,Exchange_Rate__c,
               CurrencyIsoCode from opportunity where id=:rid];

        /*  sap=[select id,name,Distribution_Channel__c,Sales_Org_Code__c,Plant_Code__c,Plant_Code__r.name from Sales_Area_and_Plant__c
where Distribution_Channel__c =:oppty.Distribution_Channel__c and Sales_Org_Code__c=:oppty.Sales_Organisation__c];

saplist = new List<SelectOption>();
for(Sales_Area_and_Plant__c sapl : sap)
{
saplist.add(new SelectOption(sapl.Plant_Code__c, sapl.Plant_Code__r.name));
} */

        pcode=[select id,name,Plant_Code_Name__c from Plant_Code__c];

        pcodelist = new List<SelectOption>();
        for(Plant_Code__c sapl : pcode)
        {
            pcodelist.add(new SelectOption(sapl.id, sapl.name + '-' + sapl.Plant_Code_Name__c));
        }
        System.debug('pcodelist==>'+pcodelist);

        for(OpportunityLineItem ab: [SELECT Id, Name,Product2Id,opportunityId,Product2.Code__c
                                     FROM OpportunityLineItem
                                     Where opportunityId=:oppty.id ]){

                                         system.debug('ab------'+ab);
                                         acctben.add(ab.Product2Id );
                                         system.debug('acctben------'+acctben);
                                     }

        plist=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,CurrencyIsoCode,Product2Id,product2.Description,
               Product2.name,product2.Item_No__c,Product2.Item_Group__r.name,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,
               product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,
               product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c,
               Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,
               Product2.Code__c
               From pricebookentry where pricebook2id=:oppty.Pricebook2Id AND Product2.IsActive=true AND Product2Id NOT IN :acctben
               AND CurrencyIsoCode=:oppty.CurrencyIsoCode /*AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c*/ limit:noOfRec offset:offset];
        System.debug('plist==>'+plist);

        Decimal totalRecords = [select id,name from pricebookentry where pricebook2id =: oppty.Pricebook2Id and Product2.IsActive = true AND Product2Id NOT IN: acctben /*AND Product2.Sales_Organisation__c =: oppty.Sales_Organisation__c*/].size();
        totalPages = Integer.valueOf((totalRecords/noOfRec).round(System.RoundingMode.CEILING));

        /* for(Item_Group_Master__c a:[select id,name from Item_Group_Master__c order by name])
{
// valueMap.put(a.name,a.id);
options.add(new SelectOption(a.id, a.name));
} */

        //  AggregateResult[] rstuniqueMG = [SELECT count(Id), toLabel(Material_Group_5__c) FROM Product2 where toLabel(Material_Group_5__c) !=null GROUP BY Material_Group_5__c];
        //  for (AggregateResult result : rstuniqueMG) {
        //      options.add(new SelectOption((String)result.get('Material_Group_5__c'),(String)result.get('Material_Group_5__c')));
        //   }

        /*   AggregateResult[] rstuniqueMG = [SELECT count(Id), toLabel(Material_Group_3__c) FROM Product2 where toLabel(Material_Group_3__c) !=null GROUP BY Material_Group_3__c];
for (AggregateResult result : rstuniqueMG) {
options.add(new SelectOption((String)result.get('Material_Group_3__c'),(String)result.get('Material_Group_3__c')));
} */

        AggregateResult[] rstuniqueMG =
            [select count(Id), toLabel(Product2.Material_Group_3__c)
             From pricebookentry  where pricebook2id=:oppty.Pricebook2Id AND Product2.IsActive=true AND Product2Id NOT IN :acctben
             AND CurrencyIsoCode=:oppty.CurrencyIsoCode /*AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c*/ AND toLabel(Product2.Material_Group_3__c) !=null
             GROUP BY Product2.Material_Group_3__c];
        System.debug('rstuniqueMG==>'+rstuniqueMG);
        for (AggregateResult result : rstuniqueMG) {
            options.add(new SelectOption((String)result.get('Material_Group_3__c'),(String)result.get('Material_Group_3__c')));
        }
        System.debug('options==>'+rstuniqueMG);



        /*  for(Product2 a:[Select Count(Id),toLabel(Material_Group_5__c) From Product2 group by Material_Group_5__c])
{
// valueMap.put(a.name,a.id);
options.add(new SelectOption(a.Material_Group_5__c, a.Material_Group_5__c));
}*/

        System.debug('options==>'+options);

        for(pricebookentry p:plist)
        {
            wrapList.add(new wrapProduct(p,selectedproduct));
        }
        System.debug('wrapList==>'+wrapList);
        if(pageNo==totalPages)
        {
            islast=true;
        }
        if(pageNo==1)
        {
            isFirst=true;
        }else
        {
            isFirst=false;
        }

        /*
if(oppty.Tax_Code__c==null){
ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'Please add Tax Code before adding Products ');
ApexPages.addMessage(msg);
}
*/
    }

    public void Search() {
        for(wrapProduct w : wrapList){
            System.debug('www'+w.isChecked);
            if(w.isChecked==true && !selectedproduct.containsKey(w.pro.id))
            {
                //   TaxDeterminationCls td=new TaxDeterminationCls();
                Map<String,String> values=new Map<string,string>();
                Map<String,String> CTvalues=new Map<string,string>();
                Map<String,String> NODvalues=new Map<string,string>();
                pricebookentry p=w.pro;
                OpportunityLineItem op=new OpportunityLineItem();
                op.PricebookEntryId=p.id;
                op.Item_Name_Temp__c=p.Product2.name;
              //  op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                op.Item_No_Temp__c=p.Product2.Item_No__c;
                op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
                op.Item_Category_Temp__c=p.product2.Item_Category__c;
                op.Material_Group_1_Temp__c=p.Product2.Material_Group_1_F__c;
                op.Container_type__c=p.Product2.Container_type__c;
                op.No_of_drums__c=p.Product2.No_of_drums__c;
              //  op.No_of_drums_Text__c=p.Product2.No_of_drums_Text__c;
              //  op.Pallet__c=p.Product2.Pallet__c;
                op.Quantity=1;
             //   op.UnitPrice=p.UnitPrice;
                op.UnitPrice=0;
                op.Sales_UOM__c=p.Product2.Base_UOM__c;
                op.Plant_Code__c=oppty.account.Plant_Code__c;
                op.OpportunityId=oppty.Id;
                op.Product_Temp__c=p.Product2id;
                //   op.Total_Quantity__c=1;
                op.HSN_Code__c=p.Product2.HSN_Code__c;
                op.Item_Category__c=p.Product2.Item_Category__c;
                op.Display_Name__c=p.Product2.Display_Name__c;
                op.Description=p.Product2.Description;
                //op.CurrencyIsoCode=oppty.CurrencyIsoCode;
                bLineList.add(op);
                if(!test.isRunningTest()){
                    selectedproduct.put(p.Id,p.Id);
                }

                /* for(Conversion_factor_for_Sales__c   uom: [select id,name,Alt_UOM__c,Alt_UOM__r.name
from Conversion_factor_for_Sales__c where Item_Master__c=:p.product2Id])
{
values.put(uom.Alt_UOM__r.name,uom.Alt_UOM__c);
}
opList.add(new wrapOpptyLine(op,values));
*/
                System.debug('op.Material_Group_1_Temp__c Search====>'+op.Material_Group_1_Temp__c);
                baseUlist = new List<SelectOption>();
                for(Base_UOM_Master__c  uom: [select id,name from Base_UOM_Master__c])
                {
                    if(uom.name==p.product2.Base_UOM__r.name){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KG'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='L'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='NOS'){
                        values.put(uom.name,uom.id);
                    }
                    /*  if(uom.name=='sqm'){
values.put(uom.name,uom.id);
} */
                    if(uom.name=='MT'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KL'){
                        values.put(uom.name,uom.id);
                    }
                }

                /*  for(Product2  p2: [Select Id,Name,Container_type__c From Product2])
{
if(p2.Container_type__c==p.product2.Container_type__c){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='LCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='20 FT FCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='40 FT FCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}

if(p2.Container_type__c=='Flexi bag'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='ISO tank'){
values.put(p2.Container_type__c,p2.Container_type__c);
}

//  CTvalues.put(p2.Container_type__c,p2.Container_type__c);
}

opList.add(new wrapOpptyLine(op,values,CTvalues)); */
                opList.add(new wrapOpptyLine(op,values));
            }
        }


        pageNo=1;
        offset=noOfRec*(pageNo-1);
        if(!test.isRunningTest()){
            wrapList.clear();
        }
        pList.clear();
        //String RelatedText='%'+Related+'%';
        // String FinalText= '%' + String.escapeSingleQuotes(SearchText) + '%';
        String pricebookId = oppty.Pricebook2Id;
        String salesOrganization = oppty.Sales_Organisation__c;
        String optycurrency = oppty.CurrencyIsoCode;
        //  String FinalText='%'+SearchText+'%';
        System.debug('search text==>'+SearchText);
        System.debug('search Related==>'+Related);
        /*
if(Related.equals('All'))
{

pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Description,product2.Item_No__c,
Product2.Item_Group__r.name,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,product2.Item_Type__c,
product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,product2.Item_Category__c,
Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben
AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND (product2.name Like:FinalText OR product2.Item_No__c Like:FinalText OR product2.Description Like:FinalText OR product2.ProductCode Like:FinalText)  limit:noOfRec offset:offset];
}
else
{
pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,product2.Description,
Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,
product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,
product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
//  from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben AND (product2.name Like:FinalText OR product2.Description Like:FinalText OR product2.Item_No__c Like:FinalText OR product2.ProductCode=:FinalText) and toLabel(Product2.Material_Group_5__c)=:Related limit:noOfRec offset:offset];
from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben
AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND (product2.name Like:FinalText OR product2.Description Like:FinalText OR product2.Item_No__c Like:FinalText OR product2.ProductCode=:FinalText) and toLabel(Product2.Material_Group_3__c)=:Related limit:noOfRec offset:offset];
}
*/

        String query = 'select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,product2.Description, '+
            'Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode, '+
            'product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name, '+
            'product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c, '+
            'Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Product2.Code__c '+
            'from pricebookentry ';
        String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben AND CurrencyIsoCode=:optycurrency ';
       /* String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben '+
            'AND Product2.Sales_Organisation__c=:salesOrganization '; */
        if(Related.equals('All')) { }
        else {
            filter += 'AND toLabel(Product2.Material_Group_3__c)=:Related ';
        }
        // split by space, asterisk, percent, dash
        if(String.isNotBlank(SearchText)) {
            List<String> searchKeywords = SearchText.split('[ *%|-]+');
            for(String keyword : searchKeywords) {
                String key = '\'%' + String.escapeSingleQuotes(keyword.trim()) + '%\'';
                filter += ' AND (Product2.name LIKE '+key+' OR product2.Description LIKE '+key+' OR product2.Item_No__c LIKE '+key+' OR product2.ProductCode LIKE '+key+' OR Product2.Description LIKE '+key+' OR Product2.ProductCode LIKE '+key+') ';
            }
        }
        query = query + filter + ' limit:noOfRec offset:offset ';
        pList = Database.query(query);

        Decimal totalRecords = Database.countQuery('select count() from pricebookentry ' + filter);
        totalPages = Integer.valueOf((totalRecords/noOfRec).round(System.RoundingMode.CEILING));

        for(pricebookentry p:plist)
        {
            wrapList.add(new wrapProduct(p,selectedproduct));
        }
        if(pageNo==totalPages)
        {
            islast=true;
        }
        else
        {
            islast=false;
        }
        if(pageNo==1)
        {
            isFirst=true;
        }
        else
        {
            isFirst=false;
        }

    }


    public pageReference nextPage()
    {

        for(wrapProduct w : wrapList){
            System.debug('www'+w.isChecked);
            if(w.isChecked==true && !selectedproduct.containsKey(w.pro.id))
            {
                //   TaxDeterminationCls td=new TaxDeterminationCls();
                Map<String,String> values=new Map<string,string>();
                Map<String,String> CTvalues=new Map<string,string>();
                Map<String,String> NODvalues=new Map<string,string>();
                pricebookentry p=w.pro;
                OpportunityLineItem op=new OpportunityLineItem();
                op.PricebookEntryId=p.id;
                op.Item_Name_Temp__c=p.Product2.name;
              //  op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                op.Item_No_Temp__c=p.Product2.Item_No__c;
                op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
                op.Item_Category_Temp__c=p.product2.Item_Category__c;
                op.Material_Group_1_Temp__c=p.Product2.Material_Group_1_F__c;
                op.Container_type__c=p.Product2.Container_type__c;
                op.No_of_drums__c=p.Product2.No_of_drums__c;
              //  op.No_of_drums_Text__c=p.Product2.No_of_drums_Text__c;
              //  op.Pallet__c=p.Product2.Pallet__c;
                op.Quantity=1;
                //   op.UnitPrice=p.UnitPrice;
                op.UnitPrice=0;
                op.Sales_UOM__c=p.Product2.Base_UOM__c;
                op.Plant_Code__c=oppty.account.Plant_Code__c;
                op.OpportunityId=oppty.Id;
                op.Product_Temp__c=p.Product2id;
                //   op.Total_Quantity__c=1;
                op.HSN_Code__c=p.Product2.HSN_Code__c;
                op.Item_Category__c=p.product2.Item_Category__c;
                op.Display_Name__c=p.Product2.Display_Name__c;
                op.Description=p.Product2.Description;
                //   op.Tax_Code__c=td.getTaxCode(oppty.AccountId,p.Product2Id);
                //op.CurrencyIsoCode=oppty.CurrencyIsoCode;
                bLineList.add(op);
                if(!test.isRunningTest()){
                    selectedproduct.put(p.Id,p.Id);
                }

                /*   for(Conversion_factor_for_Sales__c uom: [select id,name,Alt_UOM__c,Alt_UOM__r.name
from Conversion_factor_for_Sales__c where Item_Master__c=:p.product2Id])
{
values.put(uom.Alt_UOM__r.name,uom.Alt_UOM__c);
}
opList.add(new wrapOpptyLine(op,values)); */

                System.debug('op.Material_Group_1_Temp__c nextPage====>'+op.Material_Group_1_Temp__c);

                for(Base_UOM_Master__c  uom: [select id,name from Base_UOM_Master__c])
                {
                    if(uom.name==p.product2.Base_UOM__r.name){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KG'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='L'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='NOS'){
                        values.put(uom.name,uom.id);
                    }
                    /*  if(uom.name=='sqm'){
values.put(uom.name,uom.id);
} */
                    if(uom.name=='MT'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KL'){
                        values.put(uom.name,uom.id);
                    }

                }

                /*   for(Product2  p2: [Select Id,Name,Container_type__c From Product2])
{
if(p2.Container_type__c==p.product2.Container_type__c){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='LCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='20 FT FCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='40 FT FCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}

if(p2.Container_type__c=='Flexi bag'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='ISO tank'){
values.put(p2.Container_type__c,p2.Container_type__c);
}

//  CTvalues.put(p2.Container_type__c,p2.Container_type__c);
}

opList.add(new wrapOpptyLine(op,values,CTvalues)); */

                opList.add(new wrapOpptyLine(op,values));
            }
        }

        if(!test.isRunningTest()){
            wrapList.clear();
        }
        String pricebookId = oppty.Pricebook2Id;
        String salesOrganization = oppty.Sales_Organisation__c;
        String optycurrency = oppty.CurrencyIsoCode;
        
        pageNo=pageNo+1;
        offset=noOfRec*(pageNo-1);
        system.debug('SearchText'+SearchText);
        System.debug('Next search text==>'+SearchText);
        System.debug('Next Related==>'+Related);

        /*
if(SearchText==null)
{
system.debug('SearchText'+SearchText);
pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.Description,Product2.name,product2.Item_No__c,
Product2.Item_Group__r.name,product2.Sales_UOM__r.name,product2.ProductCode,product2.Item_Type__c,
product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,product2.Item_Category__c,
Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
from pricebookentry where Product2.IsActive=true AND pricebook2id=:oppty.Pricebook2Id
AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c limit:noOfRec offset:offset];
}
else
{
String FinalText='%'+SearchText+'%';
System.debug('search text'+SearchText);

if(Related.equals('All'))
{
pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,
Product2.Description,Product2.Item_Group__r.name,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,
product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,
product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
from pricebookentry where Product2.IsActive=true AND pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true
AND Product2Id NOT IN :acctben AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c
AND product2.name Like:FinalText  limit:noOfRec offset:offset];
}
else
{
pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.Description,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,
Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,
product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,
product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
// from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben AND product2.name Like:FinalText and toLabel(Product2.Material_Group_5__c)=:Related limit:noOfRec offset:offset];
from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben
AND product2.name Like:FinalText AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c
AND toLabel(Product2.Material_Group_3__c)=:Related limit:noOfRec offset:offset];
}
}
*/

        String query = 'select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,product2.Description, '+
            'Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode, '+
            'product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name, '+
            'product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c, '+
            'Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Product2.Code__c '+
            'from pricebookentry ';
        String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben AND CurrencyIsoCode=:optycurrency ';
      /*  String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben '+
            'AND Product2.Sales_Organisation__c=:salesOrganization '; */
        if(Related.equals('All')) { }
        else {
            filter += 'AND toLabel(Product2.Material_Group_3__c)=:Related ';
        }
        // split by space, asterisk, percent, dash
        if(String.isNotBlank(SearchText)) {
            List<String> searchKeywords = SearchText.split('[ *%|-]+');
            for(String keyword : searchKeywords) {
                String key = '\'%' + String.escapeSingleQuotes(keyword.trim()) + '%\'';
                filter += ' AND (Product2.name LIKE '+key+' OR product2.Description LIKE '+key+' OR product2.Item_No__c LIKE '+key+' OR product2.ProductCode LIKE '+key+' OR Product2.Description LIKE '+key+' OR Product2.ProductCode LIKE '+key+') ';
            }
        }
        query = query + filter + ' limit:noOfRec offset:offset ';
        pList = Database.query(query);

        Decimal totalRecords = Database.countQuery('select count() from pricebookentry ' + filter);
        totalPages = Integer.valueOf((totalRecords/noOfRec).round(System.RoundingMode.CEILING));


        for(pricebookentry p:plist)
        {
            wrapList.add(new wrapProduct(p,selectedproduct));
        }
        if(pageNo==totalPages)
        {
            islast=true;
        }
        else
        {
            islast=false;
        }
        if(pageNo==1)
        {
            isFirst=true;
        }
        else
        {
            isFirst=false;
        }
        return null;
    }


    public pageReference prePage()
    {

        for(wrapProduct w : wrapList){
            System.debug('www'+w.isChecked);
            if(w.isChecked==true && !selectedproduct.containsKey(w.pro.id))
            {
                Map<String,String> values=new Map<string,string>();
                Map<String,String> CTvalues=new Map<string,string>();
                Map<String,String> NODvalues=new Map<string,string>();
                //  TaxDeterminationCls td=new TaxDeterminationCls();
                pricebookentry p=w.pro;
                OpportunityLineItem op=new OpportunityLineItem();
                op.PricebookEntryId=p.id;
                op.Item_Name_Temp__c=p.Product2.name;
             //   op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                op.Item_No_Temp__c=p.Product2.Item_No__c;
                op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
                op.Item_Category_Temp__c=p.product2.Item_Category__c;
                op.Material_Group_1_Temp__c=p.Product2.Material_Group_1_F__c;
                op.Container_type__c=p.Product2.Container_type__c;
                op.No_of_drums__c=p.Product2.No_of_drums__c;
              //  op.No_of_drums_Text__c=p.Product2.No_of_drums_Text__c;
              //  op.Pallet__c=p.Product2.Pallet__c;
                op.Quantity=1;
                 // op.UnitPrice=p.UnitPrice;
                op.UnitPrice=0;
                op.Sales_UOM__c=p.Product2.Base_UOM__c;
                op.Plant_Code__c=oppty.account.Plant_Code__c;
                op.OpportunityId=oppty.Id;
                op.Product_Temp__c=p.Product2id;
                //   op.Total_Quantity__c=1;
                op.HSN_Code__c=p.Product2.HSN_Code__c;
                op.Item_Category__c=p.product2.Item_Category__c;
                op.Display_Name__c=p.Product2.Display_Name__c;
                op.Description=p.Product2.Description;
                //   op.Tax_Code__c=td.getTaxCode(oppty.AccountId,p.Product2Id);
                //op.CurrencyIsoCode=oppty.CurrencyIsoCode;
                bLineList.add(op);
                if(!test.isRunningTest()){
                    selectedproduct.put(p.Id,p.Id);
                }

                /*  for(Conversion_factor_for_Sales__c uom: [select id,name,Alt_UOM__c,Alt_UOM__r.name
from Conversion_factor_for_Sales__c where Item_Master__c=:p.product2Id])
{
values.put(uom.Alt_UOM__r.name,uom.Alt_UOM__c);
}
opList.add(new wrapOpptyLine(op,values)); */

                System.debug('op.Material_Group_1_Temp__c prePage====>'+op.Material_Group_1_Temp__c);

                for(Base_UOM_Master__c  uom: [select id,name from Base_UOM_Master__c])
                {
                    if(uom.name==p.product2.Base_UOM__r.name){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KG'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='L'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='NOS'){
                        values.put(uom.name,uom.id);
                    }
                    /*  if(uom.name=='sqm'){
values.put(uom.name,uom.id);
} */
                    if(uom.name=='MT'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KL'){
                        values.put(uom.name,uom.id);
                    }
                }

                /*    for(Product2  p2: [Select Id,Name,Container_type__c From Product2])
{
if(p2.Container_type__c==p.product2.Container_type__c){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='LCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='20 FT FCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='40 FT FCL'){
values.put(p2.Container_type__c,p2.Container_type__c);
}

if(p2.Container_type__c=='Flexi bag'){
values.put(p2.Container_type__c,p2.Container_type__c);
}
if(p2.Container_type__c=='ISO tank'){
values.put(p2.Container_type__c,p2.Container_type__c);
}

//  CTvalues.put(p2.Container_type__c,p2.Container_type__c);
}

opList.add(new wrapOpptyLine(op,values,CTvalues)); */

                opList.add(new wrapOpptyLine(op,values));
            }
        }


        if(!test.isRunningTest()){
            wrapList.clear();
        }
        pageNo=pageNo-1;
        offset=noOfRec*(pageNo-1);

        String pricebookId = oppty.Pricebook2Id;
        String salesOrganization = oppty.Sales_Organisation__c;
        String optycurrency = oppty.CurrencyIsoCode;

        /*
if(SearchText==null)
{

pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,Product2.Description,product2.Item_No__c,
Product2.Item_Group__r.name,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,product2.Item_Type__c,
product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,product2.Item_Category__c,
Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
from pricebookentry where pricebook2id=:oppty.Pricebook2Id
AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c limit:noOfRec offset:offset];
}
else
{
String FinalText='%'+SearchText+'%';
System.debug('search text'+SearchText);
System.debug('Pre search text==>'+SearchText);
System.debug('Pre Related==>'+Related);
if(Related.equals('All'))
{
pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,Product2.Description,product2.Item_No__c,
Product2.Item_Group__r.name,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,product2.Item_Type__c,
product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,product2.Item_Category__c,
Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben
AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND product2.name Like:FinalText  limit:noOfRec offset:offset];
}
else
{
pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.Description,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,
Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,
product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,
product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
// from pricebookentry where Product2.IsActive=true AND pricebook2id=:oppty.Pricebook2Id and Product2Id NOT IN :acctben AND product2.name Like:FinalText and toLabel(Product2.Material_Group_5__c)=:Related limit:noOfRec offset:offset];
from pricebookentry where Product2.IsActive=true AND pricebook2id=:oppty.Pricebook2Id and Product2Id NOT IN :acctben
AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c
AND product2.name Like:FinalText and toLabel(Product2.Material_Group_3__c)=:Related limit:noOfRec offset:offset];
}
}
*/


        String query = 'select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,product2.Description, '+
            'Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode, '+
            'product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name, '+
            'product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c, '+
            'Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Product2.Code__c '+
            'from pricebookentry ';
        String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben AND CurrencyIsoCode=:optycurrency ';
       /* String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben '+
            'AND Product2.Sales_Organisation__c=:salesOrganization '; */
        if(Related.equals('All')) { }
        else {
            filter += 'AND toLabel(Product2.Material_Group_3__c)=:Related ';
        }
        // split by space, asterisk, percent, dash
        if(String.isNotBlank(SearchText)) {
            List<String> searchKeywords = SearchText.split('[ *%|-]+');
            for(String keyword : searchKeywords) {
                String key = '\'%' + String.escapeSingleQuotes(keyword.trim()) + '%\'';
                filter += ' AND (Product2.name LIKE '+key+' OR product2.Description LIKE '+key+' OR product2.Item_No__c LIKE '+key+' OR product2.ProductCode LIKE '+key+' OR Product2.Description LIKE '+key+' OR Product2.ProductCode LIKE '+key+') ';
            }
        }
        query = query + filter + ' limit:noOfRec offset:offset ';
        pList = Database.query(query);

        Decimal totalRecords = Database.countQuery('select count() from pricebookentry ' + filter);
        totalPages = Integer.valueOf((totalRecords/noOfRec).round(System.RoundingMode.CEILING));


        for(pricebookentry p:plist)
        {
            wrapList.add(new wrapProduct(p,selectedproduct));
        }
        if(pageNo==totalPages)
        {
            islast=true;
        }
        else
        {
            islast=false;
        }
        if(pageNo==1)
        {
            isFirst=true;
        }
        else
        {
            isFirst=false;
        }
        return null;
    }



    public String index {get; set;}
    public void copyRow() {
        try {
            System.debug(index);

            wrapOpptyLine w = opList[Integer.valueOf(index)];

            OpportunityLineItem op = w.op.clone();
            op.OpportunityId = oppty.Id;
            op.Quantity=1;
            bLineList.add(op);

            pricebookentry p; // =w.pro;
            for(wrapProduct wrap : wrapList) {
                if(wrap.pro.Id == op.PricebookEntryId) {
                    p = wrap.pro;
                    break;
                }
            }

            Map<String,String> values=new Map<string,string>();
            for(Base_UOM_Master__c  uom: [select id,name from Base_UOM_Master__c]) {
                if(uom.name==p.product2.Base_UOM__r.name){
                    values.put(uom.name,uom.id);
                }
                if(uom.name=='KG'){
                    values.put(uom.name,uom.id);
                }
                if(uom.name=='L'){
                    values.put(uom.name,uom.id);
                }
                if(uom.name=='NOS'){
                    values.put(uom.name,uom.id);
                }
                if(uom.name=='MT'){
                    values.put(uom.name,uom.id);
                }
                if(uom.name=='KL'){
                    values.put(uom.name,uom.id);
                }
            }

            opList.add(Integer.valueOf(index), new wrapOpptyLine(op,values));
        }

        catch (Exception e) {
            System.debug(e);
        }
    }
    public void deleteRow(){
        opList.remove(Integer.valueOf(index));
    }


    public void AddRec()
    {
        showList=false;
        showForm=true;

        Set<String> BC=new Set<String>();
        Boolean isSBUDiff=false;

        for(wrapProduct w : wrapList){
            System.debug('www'+w.isChecked);
            System.debug('www ******************'+selectedproduct.containsKey(w.pro.id));
            if(w.isChecked==true && !selectedproduct.containsKey(w.pro.id))
            {

                Map<String,String> values=new Map<string,string>();
                Map<String,String> CTvalues=new Map<string,string>();
                Map<String,String> NODvalues=new Map<string,string>();
                //    TaxDeterminationCls td=new TaxDeterminationCls();
                System.debug('www==> '+w.isChecked);
                pricebookentry p=w.pro;

                OpportunityLineItem op=new OpportunityLineItem();
                op.PricebookEntryId=p.id;
                op.Item_Name_Temp__c=p.Product2.name;
             //   op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                op.Item_No_Temp__c=p.Product2.Item_No__c;
                op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
                op.Item_Category_Temp__c=p.product2.Item_Category__c;
                op.Material_Group_1_Temp__c=p.Product2.Material_Group_1_F__c;
                op.Container_type__c=p.Product2.Container_type__c;
                op.No_of_drums__c=p.Product2.No_of_drums__c;
              //  op.No_of_drums_Text__c=p.Product2.No_of_drums_Text__c;
              //  op.Pallet__c=p.Product2.Pallet__c;
                System.debug('op.Material_Group_1_Temp__c Add====>'+p.Product2.Material_Group_1__c);
                op.Quantity=1;
               // op.UnitPrice=p.UnitPrice;
                op.UnitPrice=0;
                op.Sales_UOM__c=p.Product2.Base_UOM__c;
                op.Plant_Code__c=oppty.account.Plant_Code__c;
                op.OpportunityId=oppty.Id;
                op.Product_Temp__c=p.Product2id;
                //   op.Total_Quantity__c=1;
                op.Item_Category__c=p.product2.Item_Category__c;
                op.HSN_Code__c=p.Product2.HSN_Code__c;
                op.Display_Name__c=p.Product2.Display_Name__c;
                op.Description=p.Product2.Description;


                bLineList.add(op);


                for(Base_UOM_Master__c  uom: [select id,name from Base_UOM_Master__c])
                {
                    if(uom.name==p.product2.Base_UOM__r.name){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KG'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='L'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='NOS'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='MT'){
                        values.put(uom.name,uom.id);
                    }
                    if(uom.name=='KL'){
                        values.put(uom.name,uom.id);
                    }
                }

                opList.add(new wrapOpptyLine(op,values));
                System.debug('op.Material_Group_1_Temp__c Add====>'+op.Material_Group_1_Temp__c);
            }
        }
        for(wrapOpptyLine l:opList){
            if(BC.size()==0 || BC.contains(l.op.Material_Group_1_Temp__c))   {
                BC.add(l.op.Material_Group_1_Temp__c);
            }else{
                isSBUDiff=true;
            }
        }
        System.debug('BC.size()====>'+opList.size());
      /*  if(isSBUDiff ){
            opList=new List<wrapOpptyLine>();
            ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'Selected products material group 1 are not same...!!!');
            ApexPages.addMessage(msg);
        } */
    }


    public pageReference saveRec()
    {

        //  Schema.DescribeFieldResult fieldResult = OpportunityLineItem.Material_Group_1_Temp__c.getDescribe();
        //      List<Schema.PicklistEntry> values = fieldResult.getPicklistValues();
        //      Map<String,String> mpPick=new Map<String ,String>();
        //      for( Schema.PicklistEntry v : values) {
        //          mpPick.put(v.getLabel(),v.getValue());
        //      }

        //insert bLineList;
        String material_group_temp='';
        List<OpportunityLineItem> lineList=new list<OpportunityLineItem>();
        for(wrapOpptyLine o:opList)
        {
            System.debug('opList' + o);
            lineList.add(o.op);
            //  material_group_temp=mpPick.get(o.op.Material_Group_1_Temp__c) ;
            material_group_temp=o.op.Material_Group_1_Temp__c;
        }
        // System.debug('material_group_temp====>'+material_group_temp);
        // System.debug('oppty.SBU1__c====>'+oppty.SBU1__c);
        // oppty.SBU1__c=material_group_temp;
        // System.debug('oppty.SBU1__c====>'+oppty.SBU1__c);
        // UPSERT oppty;
        try{
            insert lineList;
          //added by shashank in UAT directly
            List<Condition__c> cList=new List<Condition__c>();
            List<Enquiry_Condition__c> opCondition =new List<Enquiry_Condition__c>();
            cList=[select id,name,Calculation_Type__c,Condition_Type__c,Condition_code__c,Condition_Desc__c,Document_Type__c,From_No__c,Plus_Minus__c,Step_No__c,To_No__c,Manual_Entry__c,Is_SubTotal_Column__c from Condition__c where Condition_code__r.Active__c=true AND isExport__c=true order by Step_No__c asc];
            integer index=0;
            for(OpportunityLineItem oppLineRow:lineList){
                for(Condition__c c:cList)
                {
                    Enquiry_Condition__c ec=new Enquiry_Condition__c();
                    ec.Enquiry_Product__c=oppLineRow.Id;
                    ec.Enquiry__c=oppLineRow.OpportunityId;
                    ec.Step_No__c=c.Step_No__c;
                    ec.Calculation_Type__c=c.Calculation_Type__c;
                    ec.Condition_Type__c=c.Condition_Type__c;
                    ec.name=c.Condition_Desc__c;
                    ec.From_Step_No__c=c.From_No__c;
                    ec.To_Step_No__c=c.To_No__c;
                    ec.PlusMinus__c=c.Plus_Minus__c;
                    ec.Quantity__c=oppLineRow.Quantity;
                  //  System.debug('oppLineRow.opportunity.Exchange_Rate__c '+oppLineRow.opportunity.Exchange_Rate__c);
                  //  System.debug('oppLineRow.opportunity.Exchange_Rate__c '+oppLineRow.opportunity.CurrencyIsoCode);
                    ec.Exchange_Rate__c=oppty.Exchange_Rate__c;
                    ec.Document_Amount__c=0;
                    ec.Is_SubTotal_Column__c=c.Is_SubTotal_Column__c;
                    ec.CurrencyIsoCode=oppty.CurrencyIsoCode;
                    ec.Input__c=0;
                    ec.Manual_Entry__c=c.Manual_Entry__c;
                    opCondition.add(ec);
    
                }
                if(index==0){
                    System.debug('oppLineRow.UnitPrice '+oppLineRow.UnitPrice);
                    System.debug('oppLineRow.UnitPrice '+oppLineRow.Quantity);
                     opCondition[0].Document_Amount__c=oppLineRow.UnitPrice*oppLineRow.Quantity;
            		 opCondition[0].Amount__c=((oppLineRow.UnitPrice*oppLineRow.Quantity)/oppty.Exchange_Rate__c).setscale(2);
                }
            	index=index+1;
                
            }
           
           
            INSERT opCondition;
        }Catch(Exception e){
            ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, 'Failed to Add Product'));
            ApexPages.addmessage(new ApexPages.message(ApexPages.severity.Error, e.getMessage()));
            return null;
        }
        PageReference pageRef = new PageReference('/'+rid);
        pageRef.setRedirect(true);
        return pageRef;
    }
    // to get discount as applicable

    public void getdisc()
    {
        Account acc=[select id,name,/*Effective_Price__c,Do_not_Apply_Discount_Group__c,Effective_price_Consider_all_price__c,Effective_Discount_Group__c*/Account_Group__c,Price_Book__c from Account where id=:oppty.Accountid];
        Product2 p=[select id,name,Description,Item_Group__c/*,Manufactures__c*/ from product2 where id=:pid];
        // discountCalculate dc=new discountCalculate();
        System.debug('uom==>'+uom);
        if(uom=='')
            uom=null;
        //  Integer discount =dc.calculate(acc,p,Integer.valueOf(Qty),uom);
        //  System.debug('discount'+discount);
        for(wrapOpptyLine l:opList)
        {
            if(l.op.Product_Temp__c==pid)
            {
                //  l.op.Discount=discount;
                //  l.op.UnitPrice=getUnitPrice(oppty.pricebook2id,pid,uom);
            }
        }

    }

    /*  public double getUnitPrice(String plId,String pid,String uom)
{
double price;
System.debug('Uom'+uom);
List<UOM_Prices__c> uplist=[Select id,name,Price__c from UOM_Prices__c  where Price_List__c=:plId and Item_Master__c=:pid and UOM_Name__c=:uom];
if(uplist.size()==0)
{
List<PricebookEntry> peList=[Select id,name,UnitPrice from PricebookEntry where pricebook2id=:plid and product2id=:pid];
if(peList.size()!=0)
{
price=peList[0].UnitPrice;
}
}
else
price=uplist[0].Price__c;

System.debug('price+'+price);
return price;
} */

    public pageReference cancel()
    {
        PageReference pageRef = new PageReference('/'+rid);
        pageRef.setRedirect(true);
        return pageRef;
    }
    public class wrapProduct{
        public pricebookentry pro{get;set;}
        public boolean isChecked{get;set;}
        public wrapProduct(pricebookentry i,map<id,id> selectedproduct){
            pro = i;
            if(selectedproduct.containsKey(pro.id))
                isChecked = true;
            else
                isChecked = false;
        }
    }
    public class wrapOpptyLine
    {
        public OpportunityLineItem op{get;set;}
        public Map<String,String> vMap{get;set;}
        public Map<String,String> CTMap{get;set;}
        public wrapOpptyLine(OpportunityLineItem opl,Map<String,String> values)
            // public wrapOpptyLine(OpportunityLineItem opl,Map<String,String> values,Map<String,String> CTvalues)
        {
            op=opl;
            vMap=values;
            // CTMap=CTvalues;
        }

    }
}