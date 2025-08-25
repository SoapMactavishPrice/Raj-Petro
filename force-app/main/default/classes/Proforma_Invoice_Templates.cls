public class Proforma_Invoice_Templates {
    public id qid {get;set;}
    public Proforma_Invoice__c quo {get;set;}
    public Account AccPlant {get;set;}
    public Proforma_Invoice_Line_Item__c piitem {get;set;}
    public List<QuoteLineItem> ActualQuoteLine{get;set;}
    public List<Proforma_Invoice_Line_Item__c> piitemList{get;set;}
    public List<Bank_Information__c> bankList{get;set;}
    public List<Quote> qList{get;set;}
    public Product2 prod {get;set;}
    public List<wrapclass> listwrap{get; set;}
    public String emailId{get;set;}
    public string CC_Addresses{get;set;}
    public string BCC_Addresses{get;set;}
    public String subject{get;set;}
    public string rsWallAddress {get;set;}
    
    public String body{get;set;}
    public String DocType {get; set;}
    List<Wrapper> wrapperList = new List<Wrapper>();
    public string quoteNo;
    public string accountName;
    public string accountShortName;
    public string factoryName;
    public string financialYear;
    public string recordTypeName;
    public string ownerAlias;
    public double piitemListCount{get;set;}
    public String ShiptoPartyAddress {get; set;}
    public String BilltoPartyAddress {get; set;}
    public String BuyerSoldtoparty {get; set;}
    public string accountImageURL{
        get{
            String imageURL='';
            List<Proforma_Invoice__c> quo = new List<Proforma_Invoice__c>();
            
            quo = [SELECT Id,Name,Owner.Name,Owner.Email,Owner.Phone,Account__c,Bill_to_Party__c,Contact__c,CreatedById,CreatedDate,CurrencyIsoCode,Delivery_Plant__c,
                   Distribution_Channel__c,Division__c,Document_Currency__c,Document_upload__c,Exchange_Rate__c,Gross_Wt__c,Inco_Remark__c,Inco_Terms__c,
                   Instruction_Description__c,Instruction_Type__c,IsDeleted,LastActivityDate,LastModifiedById,LastModifiedDate,LastReferencedDate,LastViewedDate,
                   Material_Freight_Group__c,Name_HPF__c,Net_Wt__c,Order_Reason__c,Other_Payment_Terms__c,Over_Delivery_Tolerance__c,OwnerId,Partner_code__c,
                   Partner_function__c,Payment_Terms__c,Plant_Code__c,PO_Date__c,PO_No__c,Price_Book_Status__c,Price_Book__c,Proforma_Invoice_Document_No__c,
                   Proforma_Invoice_Document_Type__c,Quote_No__c,Quote__c,Reason_for_Rejection__c,Required_Delivery_Date__c,Route__c,Sales_District__c,Sales_Group__c,Sales_office__c,
                   Sales_Organisation__c,Shipping_Plant__c,Ship_to_Party__c,Srno_HS__c,Srno_HT__c,Status__c,SystemModstamp,Text_Description__c,Text_Type__c,Total_Wt__c,
                   Under_Delivery_Tolerance__c,UnLimited_Tolerance__c,Valid_from__c,Valid_To__c,Company_Master__r.Email__c,Company_Master__r.Phone_1__c,Company_Master__r.Phone_2__c,
                   Company_Master__r.Phone_3__c,Company_Master__r.Logo__c,Contact__r.Email,Subject__c,Total_Value__c,Ship_to_Party__r.Account__r.Country__c,Header_Freight__c,Header_Insurance__c,
                   Plant_Bank_Detail__c
                   From Proforma_Invoice__c Where id=: qid];
            StaticResource sr = [SELECT Id,Body,Name,SystemModStamp FROM StaticResource  WHERE Name = 'Raj_Petro_Logo' LIMIT 1];
            // String body = sr.Body.toString();
            if(quo.size() > 0 && quo[0].Company_Master__r.Logo__c !=null){
                Matcher imgMatcher = Pattern.compile( '<img(.+?)>' ).matcher(quo[0].Company_Master__r.Logo__c);           
                while (imgMatcher.find()) {                
                    String imageTag = imgMatcher.group();
                    System.debug('imageTag^^'+imageTag );              
                    
                    imageURL= imageTag.substringBetween(' src="', '"' );
                    System.debug('imageURL^^' + imageURL );
                }
                return imageURL.unescapeHtml4();    
            }else{
                
                return '{!URLFOR($Resource.Raj_Petro_Logo)}';
            }
            
        }
        set{}
    }
    
    public Proforma_Invoice_Templates(){
        
        qid=ApexPages.currentPage().getParameters().get('id');
        quo = new Proforma_Invoice__c(); 
        piitem = new Proforma_Invoice_Line_Item__c();
        
        piitemList = new List<Proforma_Invoice_Line_Item__c>();
        listwrap  = new List<wrapclass>();
        
        quo=[SELECT Id,Name,Owner.Name,Owner.Email,Owner.Phone,Account__c,Bill_to_Party__c,Contact__c,CreatedById,CreatedDate,CurrencyIsoCode,Delivery_Plant__c,
             Distribution_Channel__c,Division__c,Document_Currency__c,Document_upload__c,Exchange_Rate__c,Gross_Wt__c,Inco_Remark__c,Inco_Terms__c,
             Instruction_Description__c,Instruction_Type__c,IsDeleted,LastActivityDate,LastModifiedById,LastModifiedDate,LastReferencedDate,LastViewedDate,
             Material_Freight_Group__c,Name_HPF__c,Net_Wt__c,Order_Reason__c,Other_Payment_Terms__c,Over_Delivery_Tolerance__c,OwnerId,Partner_code__c,
             Partner_function__c,toLabel(Payment_Terms__c),Plant_Code__c,Plant_Code__r.name,PO_Date__c,PO_No__c,Price_Book_Status__c,Price_Book__c,Proforma_Invoice_Document_No__c,
             Proforma_Invoice_Document_Type__c,Quote_No__c,Quote__c,Reason_for_Rejection__c,Required_Delivery_Date__c,Route__c,Sales_District__c,Sales_Group__c,Sales_office__c,
             Sales_Organisation__c,Shipping_Plant__c,Ship_to_Party__c,Srno_HS__c,Srno_HT__c,Status__c,SystemModstamp,Text_Description__c,Text_Type__c,Total_Wt__c,
             Under_Delivery_Tolerance__c,UnLimited_Tolerance__c,Valid_from__c,Valid_To__c,Company_Master__r.Email__c,Company_Master__r.Phone_1__c,Company_Master__r.Phone_2__c,
             Company_Master__r.Phone_3__c,Contact__r.Email,Subject__c,Total_Value__c,Bill_to_Party__r.Number_Address_line_1__c,Bill_to_Party__r.Address_line_2__c,
             Bill_to_Party__r.Address_line_3__c,Bill_to_Party__r.City__c,Bill_to_Party__r.Region__c,Bill_to_Party__r.District__c,Bill_to_Party__r.Pin_Code__c,
             Bill_to_Party__r.State__c,Bill_to_Party__r.Country__c,Bill_to_Party__r.Partner_code__c,
             Ship_to_Party__r.Number_Address_line_1__c,Ship_to_Party__r.Address_line_2__c,
             Ship_to_Party__r.Address_line_3__c,Ship_to_Party__r.City__c,Ship_to_Party__r.Region__c,Ship_to_Party__r.District__c,Ship_to_Party__r.Pin_Code__c,
             Ship_to_Party__r.State__c,toLabel(Ship_to_Party__r.Country__c),Ship_to_Party__r.Partner_code__c,Port_of_Destination__c,Port_of_Discharge__c,Header_Freight__c,
             Header_Insurance__c,FOB__c,Account__r.name,Amount_in_Words__c,Account__r.Street__c,Account__r.Postal_Code__c,Account__r.City__c,Account__r.State__c,
             toLabel(Account__r.Country__c),Account__r.Code__c,Plant_Bank_Detail__c,toLabel(Ship_to_Party__r.Account__r.Country__c),toLabel(Bill_to_Party__r.Account__r.Country__c),
             Plant_Bank_Detail__r.name,Plant_Bank_Detail__r.Bank_A_C_No__c,Plant_Bank_Detail__r.IFSC_Code__c,Plant_Bank_Detail__r.Bank_Address__c,Plant_Bank_Detail__r.Swift_Code__c,
             Plant_Bank_Detail__r.Branch__c,Quote__r.Bill_to_Party__r.Account__c,Quote__r.Ship_to_Party__r.Account__c,Ship_to_Party__r.Account__r.Name,Bill_to_Party__r.Account__r.Name,Plant_Information_Name__c,
             Quote__r.BillingCity,Quote__r.BillingCountry,Quote__r.BillingPostalCode,Quote__r.BillingStreet,Quote__r.BillingName,
             Quote__r.ShippingCity,Quote__r.ShippingCountry,Quote__r.ShippingPostalCode,Quote__r.ShippingStreet,Quote__r.ShippingName
             FROM Proforma_Invoice__c Where id=: qid];

       // system.debug('quo.Ship_to_Party__r.Account__r.Country__c==>'+toLabel(quo.Ship_to_Party__r.Account__r.Country__c);
        emailId=quo.Contact__r.Email;
        subject=quo.Subject__c;
    //    DocType=quo.Document_Type__c;
        system.debug('emailId-------'+emailId);
        rsWallAddress = '';
        
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Email__c)+'/';
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Phone_1__c);
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Phone_2__c);
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Phone_3__c);
        
      /*BilltoPartyAddress = '';
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Account__r.Street__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Account__r.Postal_Code__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Account__r.City__c); */
        
       // BilltoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Account__r.State__c);
        
      /*BilltoPartyAddress = '';
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.Number_Address_line_1__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.Address_line_2__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.Address_line_3__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.City__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.Region__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.District__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.Pin_Code__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.State__c);
      //  BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.Country__c);
      //  BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Bill_to_Party__r.Partner_code__c);  */
      
       /* BilltoPartyAddress = '';
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Quote__r.BillingStreet);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Quote__r.BillingCity);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Quote__r.BillingPostalCode);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.Quote__r.BillingCountry); */
        try{
        AccPlant =[Select Id,name,Code__c,Street__c,City__c,Postal_Code__c,State__c,toLabel(Country__c),SAP_Customer_Code__c from Account where Code__c =: quo.Plant_Code__r.name];
        BilltoPartyAddress = '';
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress,  AccPlant.Street__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress,  AccPlant.City__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress,  AccPlant.Postal_Code__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress,  AccPlant.State__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress,  AccPlant.Country__c.substring(5,AccPlant.Country__c.length()-0));
      //  try{

      //  BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress,  AccPlant.Country__c.substring(5,AccPlant.Country__c.length()-0)+ ' - ' +AccPlant.Code__c);
      //  BilltoPartyAddress += ' -' + checkAddressFieldForNull(BilltoPartyAddress,  quo.Account__r.Code__c);
       //   BilltoPartyAddress += ' -' + checkAddressFieldForNull(BilltoPartyAddress,  AccPlant.Code__c);
        }Catch(Exception e){}
     /* ShiptoPartyAddress = '';
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Account__r.Street__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Account__r.Postal_Code__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Account__r.City__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Account__r.State__c); */
      //  ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Account__r.Country__c);
        
        BuyerSoldtoparty = '';
        BuyerSoldtoparty += checkAddressFieldForNull(BuyerSoldtoparty, quo.Quote__r.BillingStreet);
        BuyerSoldtoparty += checkAddressFieldForNull(BuyerSoldtoparty, quo.Quote__r.BillingCity);
        BuyerSoldtoparty += checkAddressFieldForNull(BuyerSoldtoparty, quo.Quote__r.BillingPostalCode);
        BuyerSoldtoparty += checkAddressFieldForNull(BuyerSoldtoparty, quo.Quote__r.BillingCountry);
        
        ShiptoPartyAddress = '';
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Quote__r.ShippingStreet);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Quote__r.ShippingCity);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Quote__r.ShippingPostalCode);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Quote__r.ShippingCountry); 
      
      /*ShiptoPartyAddress = '';
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.Number_Address_line_1__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.Address_line_2__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.Address_line_3__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.City__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.Region__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.District__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.Pin_Code__c);
        ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.State__c); */
      //  ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.Country__c);
      //  ShiptoPartyAddress += checkAddressFieldForNull(ShiptoPartyAddress, quo.Ship_to_Party__r.Partner_code__c);
        
        if(DocType =='Proforma Invoice'){
            ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'Quote PDF cannot be generated because Document Type is "Proforma Invoice" ');
            ApexPages.addMessage(msg);
        }
        
        piitem = [Select ID,Batch_No__c,CreatedById,CreatedDate,CurrencyIsoCode,Discount__c,First_Date__c,HSN_Code__c,IsDeleted,Item_Category__c,Item_Description__c,
                   Item_Master__c,LastActivityDate,LastModifiedById,LastModifiedDate,List_Price__c,Name,Plant_Code__c,Proforma_Invoice__c,Qty__c,
                   Quote_Document_Line_Item_No__c,Quote_Document_No__c,Sales_UOM__c,SystemModstamp,Item_Master__r.Display_name__c,Item_Master__r.Item_No__c,
                   Item_Master__r.Description,Sales_UOM__r.name,Item_Master__r.Name,Total_Value__c,Sales_Price__c,Total_Value2__c,Container_type__c,No_of_drums__c,
                   Display_name__c,Item_Master__r.Code__c,Plant_Code_Name__c
                   FROM Proforma_Invoice_Line_Item__c Where Proforma_Invoice__c =: quo.id  Limit 1];
        
        system.debug('piitem-------'+piitem);
        
        piitemList = [Select ID,Batch_No__c,CreatedById,CreatedDate,CurrencyIsoCode,Discount__c,First_Date__c,HSN_Code__c,IsDeleted,Item_Category__c,Item_Description__c,
                   Item_Master__c,LastActivityDate,LastModifiedById,LastModifiedDate,List_Price__c,Name,Plant_Code__c,Proforma_Invoice__c,Qty__c,
                   Quote_Document_Line_Item_No__c,Quote_Document_No__c,Sales_UOM__c,SystemModstamp,Item_Master__r.Display_name__c,Item_Master__r.Item_No__c,
                   Item_Master__r.Description,Sales_UOM__r.name,Item_Master__r.Name,Total_Value__c,Item_Master__r.ProductCode,Sales_Price__c,Total_Value2__c,Container_type__c,No_of_drums__c,
                   Pallet__c,No_of_drums_Text__c,Display_name__c,Item_Master__r.Code__c,Plant_Code_Name__c
                   FROM Proforma_Invoice_Line_Item__c Where Proforma_Invoice__c =: quo.id];
        
        bankList = [SELECT ID,Name,Account_Name__c,Bank_Address__c,Bank_Detail_Type__c,Branch__c,CurrencyIsoCode,IFSC_Code__c,Swift_Code__c,Plant_Code__c,Bank_A_C_No__c 
                   // FROM Bank_Information__c where Plant_Code__c =: quo.Plant_Code__c  and Bank_Detail_Type__c='Plant Detail' Limit 1];
                  //  FROM Bank_Information__c where Account_Name__c =: quo.Account__c Limit 1];
                    FROM Bank_Information__c where id =: quo.Plant_Bank_Detail__c OR Account_Name__c =: quo.Account__c Limit 1];
        Set<Id> quoteids = new Set<Id>();
        
        for(Proforma_Invoice_Line_Item__c test1 : piitemList){
            
            quoteids.add(test1.id);
            ActualQuoteLine = [Select id ,Proforma_Invoice_Line_Item__c
                               from QuoteLineItem  WHERE Proforma_Invoice_Line_Item__c=: test1.id];
            
            listwrap.add(new wrapclass(test1,ActualQuoteLine));
        }
        piitemListCount = piitemList.size();
    }
    
    public class wrapclass{
        public Proforma_Invoice_Line_Item__c quo {get;set;}
        public list<QuoteLineItem>tList{get;set;}
        public wrapclass(Proforma_Invoice_Line_Item__c ben,list<QuoteLineItem>data){
        this.quo=ben;
        this.tList=data;
        }
        
    } 
    
    public pageReference SavePdf(){  
        
        Proforma_Invoice__c quo11= [SELECT Id,Name,Account__r.Name, Company_Master__r.Name,Owner.Alias,Total_Value__c
                      From Proforma_Invoice__c Where id=: qid];
        quoteNo=quo11.Name;
        accountName=quo11.Account__r.Name;
        // accountShortName=quo11.Account_short_name__c;
        factoryName=quo11.Company_Master__r.Name;
        //  recordTypeName=quo11.RecordType.name;
        ownerAlias=quo11.Owner.Alias;
        financialYear='2023-24';
        String dateStr = Date.today().format();
        /* quo11.Is_PDF_Created__c=true;
if(quo11.Is_PDF_Created__c==true){
quo11.Quote_PDF_Number__c=quo11.Quote_PDF__c;
}
update quo11;*/
        try{
            Attachment a;
            PageReference pdf;
            pdf = Page.Proforma_Invoice_PDF;
            pdf.getParameters().put('id',qid);
            Blob pdfBody;
            if(!test.isRunningTest()){
                pdfBody = pdf.getContentAsPDF();
            }
            else
            {
                pdfBody = blob.valueof('TEST');
            }
            list<Attachment> at=[select id,name,body from Attachment where ParentId=:qid];
            system.debug('atttt'+at);
            String name;
            if(at.size()!=0)
              //  name=accountShortName +'/'+   financialYear + '/'+ RecordTypeName + '/'+ ownerAlias +'/'+ quoteNo + '/V'+at.size()+'.pdf';
                name= quoteNo +'/'+ dateStr + '/V'+at.size()+'.pdf';
            else
            {
                // name=accountName +'-'+ quoteNo + '_V'+'.pdf'; // 'Quote Pdf.pdf';
               // name=accountShortName +'/'+   financialYear + '/'+ RecordTypeName + '/'+ ownerAlias +'/'+ quoteNo + '/V'+at.size()+'.pdf';
                name= quoteNo +'/'+ dateStr + '/V'+at.size()+'.pdf';
            }
            Attachment attach = new Attachment();
            attach.ParentId =qid;
            attach.name = name;
            attach.body = pdfBody ;
            System.debug('tId '+qid);
            INSERT attach;
            system.debug('attach'+attach);
            
            
        }
        catch(exception e){
            system.debug('SaveQuotePdf'+e);
        }
        
        PageReference pageRef = new PageReference('/'+qid);
        pageRef.setRedirect(true);
        return pageRef;
    }
    
    public pageReference saveAndSend() {
                
        Proforma_Invoice__c pi11= [SELECT Id,Name,Account__r.Name, Company_Master__r.Name,Owner.Alias ,Total_Value__c,Quote__c,Quote__r.Quote_Status__c
                      From Proforma_Invoice__c Where id=: qid];
        
       /* if(pi11.Quote__r.Quote_Status__c!='Won'){
        ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'To Send the Proforma Invoice Please Close the Quote First...!!!');
        ApexPages.addMessage(msg);
        return null;
        } */
        
        user usremail = [Select id,name,Email from User where id =: pi11.OwnerId];
        quoteNo=pi11.Name;
        accountName=pi11.Account__r.Name;
        //   accountShortName=pi11.Account_short_name__c;
        factoryName=pi11.Company_Master__r.Name;
        //   recordTypeName=pi11.RecordType.name;
        ownerAlias=pi11.Owner.Alias;
        financialYear='2023-24';
        String dateStr = Date.today().format();
        Attachment a; 
        for(String key : emailId.split(';'))
        {
            wrapperList.add(new Wrapper(key));
        }
        String[] addresses = new string [wrapperList.size()];
        String[] ccAddresses = new string [wrapperList.size()];
        PageReference pdf;
        pdf = Page.Proforma_Invoice_PDF;
        pdf.getParameters().put('id',qid);
        Blob pdfBody;
        if(!test.isRunningTest()){
            pdfBody = pdf.getContentAsPDF();
        }
        else
        {
            pdfBody = blob.valueof('TEST');
        }
        list<Attachment> at=[select id,name,body from Attachment where ParentId=:qid];
        String name;
        if(at.size()!=0)
            //  name=accountName +'-'+ quoteNo + '_V'+at.size()+'.pdf';
           // name=accountShortName +'/'+  financialYear + '/'+ RecordTypeName + '/'+ ownerAlias +'/'+ quoteNo + '/V'+at.size()+'.pdf';
                name= quoteNo +'/'+ dateStr + '/V'+at.size()+'.pdf';
        else
        {
            // name=accountName +'-'+ quoteNo + '_V'+'.pdf'; // 'Quote Pdf.pdf';
           // name=accountShortName +'/'+  financialYear + '/'+ RecordTypeName + '/'+ ownerAlias +'/'+ quoteNo + '/V'+at.size()+'.pdf';
                name= quoteNo +'/'+ dateStr + '/V'+at.size()+'.pdf';
        }
        
        Attachment attach = new Attachment();
        attach.ParentId =qid;
        attach.name = name;
        attach.body = pdfBody ;
        System.debug('tId '+qid);
        INSERT attach;
        
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setToAddresses(new String[] {emailId});
        System.debug('email==>'+email);
        for (Integer i = 0; i < wrapperList.size(); i++) {
            
            addresses[i] = wrapperList[i].email;
        }
        
         System.debug('wrapperList==>'+wrapperList);
        System.debug('addresses==>'+addresses);
        
         if(String.isNotBlank(emailId)) {
                emailId = emailId.replaceAll('[;,:]', ',');
                Set<String> Emails = new Set<String>();
                for(String str : emailId.split(',')) {
                    if(String.isNotBlank(str))
                        Emails.add(str);
                }
                
                email.setToAddresses(new List<String>(Emails));
                System.debug('emailId==>'+emailId);
        }
        Set<String> CCEmails = new Set<String>();
        if(String.isNotBlank(CC_Addresses)) {
                CC_Addresses = CC_Addresses.replaceAll('[;,:]', ',');
                for(String str : CC_Addresses.split(',')) {
                    if(String.isNotBlank(str))
                        CCEmails.add(str);
                }
        }
        
        if (usremail.email !=null){
             CCEmails.add(usremail.email);
        }
        
        if(CCEmails.size() > 0) {
            email.setCcAddresses(new List<String>(CCEmails));
            System.debug(CC_Addresses);
        }
                
        
        
        if(String.isNotBlank(BCC_Addresses)) {
                BCC_Addresses = BCC_Addresses.replaceAll('[;,:]', ',');
                Set<String> bccEmail = new Set<String>();
                for(String str : BCC_Addresses.split(',')) {
                    if(String.isNotBlank(str))
                        bccEmail.add(str);
                }
                
                email.setBccAddresses(new List<String>(bccEmail));
                System.debug(BCC_Addresses);
        }
        
        email.setSubject(Subject);
        //email.setToAddresses(ccAddresses);
        //email.setToAddresses(addresses); //Used SOQL to retrieve addresses in the address
        // email.setToAddresses(customerEmail);
        email.setHtmlBody(body);
        user u = [Select id,name from User where id =: pi11.OwnerId];
        
        User currUser = [Select Id,Signature from User where Id=:userinfo.getuserId()];
        string userSignature = currUser.Signature;
        if (String.isNotBlank(userSignature)) {
        userSignature = userSignature.replace('\n','<br>');
        }
        
        string uId = u.id;
       // EmailTemplate et = [select Id, Name from EmailTemplate where DeveloperName = 'Sig_T'];
       // System.debug('et==>'+et);
        Messaging.Emailfileattachment efa = new Messaging.Emailfileattachment();
        efa.setFileName(attach.Name);
        efa.setBody(attach.Body);
        email.setTargetObjectId(uId);
        email.setWhatId(pi11.id);
        email.setTreatTargetObjectAsRecipient(false);
       // email.setTemplateId(et.Id);
        email.setSaveAsActivity(true);
        System.debug('email.setTemplateId(et.Id)==>'+email);
        email.setFileAttachments(new Messaging.EmailFileAttachment[] {efa});
        System.debug('email===>'+email);
        System.debug('email.ToAddresses===>'+email.ToAddresses);
        System.debug('emailId===>'+emailId);
        if(emailId == null || emailId == ''){
        ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'To Send the Proforma Invoice PDF,Please Add Sender Email Id...!!!');
        ApexPages.addMessage(msg);
        return null;
        } 
        else{
        Messaging.SendEmailResult [] r = Messaging.SendEmail(new Messaging.SingleEmailMessage[] {email}); 
        }
        PageReference pageRef = new PageReference('/'+qid);
        pageRef.setRedirect(true);
        return pageRef;
    }
    
    public class Wrapper{
        public String email{get;set;}
        public Wrapper(String i){
            email = i;
        }
    }
    
    public String checkAddressFieldForNull(String quoteAddress, String str) {
        String retStr = '';
        if(String.isNotBlank(str)) {
            if(String.isNotBlank(quoteAddress))
                retStr = ', '+str;
            else 
                retStr = str;
        }
        return retStr;
    }
    
    Public Pagereference Cancel(){
        
        pagereference pg=new pagereference('/'+qid);
        pg.setRedirect(true);
        return pg;        
    }  
}