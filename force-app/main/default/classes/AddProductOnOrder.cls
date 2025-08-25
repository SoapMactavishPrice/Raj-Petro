public class AddProductOnOrder {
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
    public List<OrderItem> bLineList{get;set;}
    public List<Order_Scheduling_Line_Item_wise__c> osliwList{get;set;}
    public list<pricebookentry> pList{get;set;}
    public Order oppty{get;set;}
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
    public AddProductOnOrder()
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
        bLineList=new list<OrderItem>();
        osliwList=new list<Order_Scheduling_Line_Item_wise__c>();
        opList=new List<wrapOpptyLine>();
        options = new List<SelectOption>();
        rid=ApexPages.currentPage().getParameters().get('id');
        oppty=[select id,name,accountId,SBU1__c,pricebook2id,Distribution_Channel__c,Sales_Organisation__c,Plant_Code__c,Plant_Code__r.name,account.Plant_Code__c,
               CurrencyIsoCode from Order where id=:rid];

        /* sap=[select id,name,Distribution_Channel__c,Sales_Org_Code__c,Plant_Code__c,Plant_Code__r.name from Sales_Area_and_Plant__c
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

        for(OrderItem ab: [SELECT Id,Product2Id,OrderID FROM OrderItem
                           Where  OrderID=:oppty.id ]){

                               system.debug('ab------'+ab);
                               acctben.add(ab.Product2Id );
                               system.debug('acctben------'+acctben);
                           }

        plist=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,CurrencyIsoCode, Product2Id,product2.Description,
               Product2.name,product2.Item_No__c,Product2.Item_Group__r.name,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,
               product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,
               product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c,
               Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,
               Product2.Code__c
               From pricebookentry where pricebook2id=:oppty.Pricebook2Id AND Product2.IsActive=true AND Product2Id NOT IN :acctben
               AND CurrencyIsoCode=:oppty.CurrencyIsoCode /*AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c*/ limit:noOfRec offset:offset];
        //AND Product2Id NOT IN :acctben
        System.debug('plist'+plist);

        Decimal totalRecords = [select id,name from pricebookentry where pricebook2id =: oppty.Pricebook2Id and Product2.IsActive = true AND Product2Id NOT IN: acctben /*AND Product2.Sales_Organisation__c =: oppty.Sales_Organisation__c*/].size();
        totalPages = Integer.valueOf((totalRecords/noOfRec).round(System.RoundingMode.CEILING));

        /*  for(Item_Group_Master__c a:[select id,name from Item_Group_Master__c order by name])
{
// valueMap.put(a.name,a.id);
options.add(new SelectOption(a.id, a.name));
} */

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

        for(pricebookentry p:plist)
        {
            wrapList.add(new wrapProduct(p,selectedproduct));
        }
        System.debug('wrapList'+wrapList);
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

        /*   if(oppty.Tax_Code__c==null){
ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'Please add Tax Code before adding Products ');
ApexPages.addMessage(msg);
} */
    }

    public void Search()
    {
        for(wrapProduct w : wrapList){
            System.debug('www'+w.isChecked);
            if(w.isChecked==true && !selectedproduct.containsKey(w.pro.id))
            {
                //   TaxDeterminationCls td=new TaxDeterminationCls();
                Map<String,String> values=new Map<string,string>();
                pricebookentry p=w.pro;
                OrderItem op=new OrderItem();
                op.PricebookEntryId=p.id;
                //  op.Item_Name_Temp__c=p.Product2.name;
                //  op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                //   op.Item_No_Temp__c=p.Product2.Item_No__c;
                //  op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                //  op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                //  op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
                op.Material_Group_1_Temp__c=p.Product2.Material_Group_1_F__c;
                op.Container_type__c=p.Product2.Container_type__c;
                op.No_of_drums__c=p.Product2.No_of_drums__c;
              //  op.No_of_drums_Text__c=p.Product2.No_of_drums_Text__c;
              //  op.Pallet__c=p.Product2.Pallet__c;
                op.Quantity=1;
              //  op.UnitPrice=p.UnitPrice;
                op.UnitPrice=0;
                op.Sales_UOM__c=p.Product2.Base_UOM__c;
                op.Plant_Code__c=oppty.account.Plant_Code__c;
                op.OrderId=oppty.Id;
                //  op.Product_Temp__c=p.Product2id;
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

                /*  for(Conversion_factor_for_Sales__c	 uom: [select id,name,Alt_UOM__c,Alt_UOM__r.name
from Conversion_factor_for_Sales__c where Item_Master__c=:p.product2Id])
{
values.put(uom.Alt_UOM__r.name,uom.Alt_UOM__c);
} */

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
        String FinalText='%'+SearchText+'%';
        System.debug('search text'+SearchText);
        System.debug('Related'+Related);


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
                   from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben
                   // AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND (product2.name Like:FinalText OR product2.Description Like:FinalText OR product2.Item_No__c Like:FinalText OR product2.ProductCode=:FinalText) and Product2.Item_Group__r.id=:Related limit:noOfRec offset:offset];
                   AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND (product2.name Like:FinalText OR product2.Description Like:FinalText OR product2.Item_No__c Like:FinalText OR product2.ProductCode=:FinalText) and  toLabel(Product2.Material_Group_3__c)=:Related limit:noOfRec offset:offset];
        }
        */


        String pricebookId = oppty.Pricebook2Id;
        String salesOrganization = oppty.Sales_Organisation__c;

		String query = 'select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,product2.Description, '+
            'Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode, '+
            'product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name, '+
            'product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c, '+
            'Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Product2.Code__c '+
            'from pricebookentry ';
        String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben ';
       /* String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben '+
            'AND Product2.Sales_Organisation__c=:salesOrganization '; */
        if(Related.equals('All')) { }
        else {
            filter += 'AND toLabel(Product2.Material_Group_3__c)=:Related ';
        }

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
                pricebookentry p=w.pro;
                OrderItem op=new OrderItem();
                op.PricebookEntryId=p.id;
                op.Item_Name_Temp__c=p.Product2.name; 
              //  op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                op.Item_No_Temp__c=p.Product2.Item_No__c;
                op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
                op.Material_Group_1_Temp__c=p.Product2.Material_Group_1_F__c;
                op.Container_type__c=p.Product2.Container_type__c;
                op.No_of_drums__c=p.Product2.No_of_drums__c;
              //  op.No_of_drums_Text__c=p.Product2.No_of_drums_Text__c;
              //  op.Pallet__c=p.Product2.Pallet__c;
                op.Quantity=1;
              //  op.UnitPrice=p.UnitPrice;
                op.UnitPrice=0;
                op.Sales_UOM__c=p.Product2.Base_UOM__c;
                op.Plant_Code__c=oppty.account.Plant_Code__c;
                op.OrderId=oppty.Id;
                op.Product_Temp__c=p.Product2id;
                //   op.Total_Quantity__c=1;
                op.HSN_Code__c=p.Product2.HSN_Code__c;
                op.Item_Category__c=p.Product2.Item_Category__c;
                op.Display_Name__c=p.Product2.Display_Name__c;
                op.Description=p.Product2.Description;
                //   op.Tax_Code__c=td.getTaxCode(oppty.AccountId,p.Product2Id);
                //op.CurrencyIsoCode=oppty.CurrencyIsoCode;
                bLineList.add(op);
                if(!test.isRunningTest()){
                    selectedproduct.put(p.Id,p.Id);
                }

                /* for(Conversion_factor_for_Sales__c uom: [select id,name,Alt_UOM__c,Alt_UOM__r.name
from Conversion_factor_for_Sales__c where Item_Master__c=:p.product2Id])
{
values.put(uom.Alt_UOM__r.name,uom.Alt_UOM__c);
} */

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

                opList.add(new wrapOpptyLine(op,values));
            }
        }
        if(!test.isRunningTest()){
            wrapList.clear();
        }
        pageNo=pageNo+1;
        offset=noOfRec*(pageNo-1);
        system.debug('SearchText'+SearchText);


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
                       AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND Product2Id NOT IN :acctben AND product2.name Like:FinalText  limit:noOfRec offset:offset];
            }
            else
            {
                pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.Description,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,
                       Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,
                       product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,
                       product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
                       from pricebookentry where pricebook2id=:oppty.Pricebook2Id and Product2.IsActive=true AND Product2Id NOT IN :acctben
                       AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND product2.name Like:FinalText and toLabel(Product2.Material_Group_3__c)=:Related limit:noOfRec offset:offset];
            }
        }
        */


        String pricebookId = oppty.Pricebook2Id;
        String salesOrganization = oppty.Sales_Organisation__c;

		String query = 'select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,product2.Description, '+
            'Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode, '+
            'product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name, '+
            'product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c, '+
            'Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Product2.Code__c '+
            'from pricebookentry ';
        String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben ';
       /* String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben '+
            'AND Product2.Sales_Organisation__c=:salesOrganization '; */
        if(Related.equals('All')) { }
        else {
            filter += 'AND toLabel(Product2.Material_Group_3__c)=:Related ';
        }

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
                //  TaxDeterminationCls td=new TaxDeterminationCls();
                pricebookentry p=w.pro;
                OrderItem op=new OrderItem();
                op.PricebookEntryId=p.id;
                op.Item_Name_Temp__c=p.Product2.name;
              //  op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                op.Item_No_Temp__c=p.Product2.Item_No__c;
                op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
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
                op.OrderId=oppty.Id;
                op.Product_Temp__c=p.Product2id;
                //   op.Total_Quantity__c=1;
                op.HSN_Code__c=p.Product2.HSN_Code__c;
                op.Item_Category__c=p.Product2.Item_Category__c;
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
} */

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

                opList.add(new wrapOpptyLine(op,values));
            }
        }
        if(!test.isRunningTest()){
            wrapList.clear();
        }
        pageNo=pageNo-1;
        offset=noOfRec*(pageNo-1);


        /*
        if(SearchText==null)
        {

            pList=[select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,Product2.Description,product2.Item_No__c,
                   Product2.Item_Group__r.name,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode,product2.Item_Type__c,
                   product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name,product2.Item_Category__c,
                   Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c
                   from pricebookentry where pricebook2id=:oppty.Pricebook2Id  AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c
                   limit:noOfRec offset:offset];
        }
        else
        {
            String FinalText='%'+SearchText+'%';
            System.debug('search text'+SearchText);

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
                       from pricebookentry where Product2.IsActive=true AND pricebook2id=:oppty.Pricebook2Id and Product2Id NOT IN :acctben
                       AND Product2.Sales_Organisation__c=:oppty.Sales_Organisation__c AND product2.name Like:FinalText and toLabel(Product2.Material_Group_3__c)=:Related limit:noOfRec offset:offset];
            }
        }
        */


        String pricebookId = oppty.Pricebook2Id;
        String salesOrganization = oppty.Sales_Organisation__c;

		String query = 'select id,name,UnitPrice,Pricing_UOM__c,Product2.HSN_Code__c,Product2.name,product2.Item_No__c,product2.Description, '+
            'Product2.Item_Group__r.name,Product2.Item_Group__r.id,product2.Base_UOM__r.name,product2.Sales_UOM__r.name,product2.ProductCode, '+
            'product2.Item_Type__c,product2.Display_Name__c,product2.Base_UOM__c,product2.Sales_UOM__c,product2.HSN_Code__r.name, '+
            'product2.Item_Category__c,Product2.Plant_Code__r.name,Product2.First_Date__c,toLabel(Product2.Material_Group_1__c),Product2.Material_Group_1_F__c, '+
            'Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Product2.Code__c '+
            'from pricebookentry ';
        String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben ';
       /* String filter = 'where pricebook2id=:pricebookId and Product2.IsActive=true AND Product2Id NOT IN :acctben '+
            'AND Product2.Sales_Organisation__c=:salesOrganization '; */
        if(Related.equals('All')) { }
        else {
            filter += 'AND toLabel(Product2.Material_Group_3__c)=:Related ';
        }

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

            OrderItem op = w.op.clone();
            op.OrderId = oppty.Id;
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
                //    TaxDeterminationCls td=new TaxDeterminationCls();
                System.debug('www'+w.isChecked);
                pricebookentry p=w.pro;
                OrderItem op=new OrderItem();
                op.PricebookEntryId=p.id;
                op.Item_Name_Temp__c=p.Product2.name;
             //   op.Item_Code_Temp__c=p.Product2.ProductCode;
                op.Item_Code_Temp__c=p.Product2.Code__c;
                op.Item_No_Temp__c=p.Product2.Item_No__c;
                op.Item_Group_Temp__c=p.Product2.Item_Group__r.name;
                op.Item_HSN_Code__c=p.product2.HSN_Code__r.name;
                op.Item_Plant_Code__c=p.product2.Plant_Code__r.name;
                op.Material_Group_1_Temp__c=p.Product2.Material_Group_1_F__c;
                op.Container_type__c=p.Product2.Container_type__c;
                op.No_of_drums__c=p.Product2.No_of_drums__c;
              //  op.No_of_drums_Text__c=p.Product2.No_of_drums_Text__c;
              //  op.Pallet__c=p.Product2.Pallet__c;
                op.Quantity=1;
              //  op.UnitPrice=p.UnitPrice;
                op.UnitPrice=0;
                op.Sales_UOM__c=p.Product2.Base_UOM__c;
                op.Plant_Code__c=oppty.account.Plant_Code__c;
                op.OrderId=oppty.Id;
                op.Product_Temp__c=p.Product2id;
                //   op.Total_Quantity__c=1;
                op.HSN_Code__c=p.Product2.HSN_Code__c;
                op.Item_Category__c=p.Product2.Item_Category__c;
                op.Display_Name__c=p.Product2.Display_Name__c;
                op.Description=p.Product2.Description;
                //   op.Tax_Code__c=oppty.Tax_Code__c;
                //op.Tax_Code__c=td.getTaxCode(oppty.AccountId,p.Product2Id);
                //op.CurrencyIsoCode=oppty.CurrencyIsoCode;
                bLineList.add(op);

                /*  for(Conversion_factor_for_Sales__c uom: [select id,name,Alt_UOM__c,Alt_UOM__r.name
from Conversion_factor_for_Sales__c where Item_Master__c=:p.product2Id])
{
if(uom.Alt_UOM__r.name!=null)
values.put(uom.Alt_UOM__r.name,uom.Alt_UOM__c);
} */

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

                System.debug('Values'+values);
                opList.add(new wrapOpptyLine(op,values));
            }
        }
        for(wrapOpptyLine l:opList){
            if(BC.size()==0 || BC.contains(l.op.Material_Group_1_Temp__c))	{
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
        //insert bLineList;
        String material_group_temp='';
        List<OrderItem> lineList=new list<OrderItem>();
        for(wrapOpptyLine o:opList)
        {
            lineList.add(o.op);
            material_group_temp=o.op.Material_Group_1_Temp__c;
        }
        // System.debug('material_group_temp====>'+material_group_temp);
        // System.debug('oppty.SBU1__c====>'+oppty.SBU1__c);
        // oppty.SBU1__c=material_group_temp;
        // System.debug('oppty.SBU1__c====>'+oppty.SBU1__c);
        // UPSERT oppty;
        try{
            insert lineList;
            /*
for(OrderItem oli:lineList)
{
Order_Scheduling_Line_Item_wise__c osliw=new Order_Scheduling_Line_Item_wise__c();

osliw.Order__c=oli.OrderId;
osliw.Order_Product__c=oli.id;
osliw.Order_Quantity__c=oli.Quantity;
osliw.Delivery_Date__c=oli.First_Date__c;
osliwList.add(osliw);
}
insert osliwList;
*/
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
        public OrderItem op{get;set;}
        public Map<String,String> vMap{get;set;}
        public wrapOpptyLine(OrderItem opl,Map<String,String> values)
        {
            op=opl;
            vMap=values;

        }

    }
}