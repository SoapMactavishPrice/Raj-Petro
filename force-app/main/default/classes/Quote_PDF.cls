public class Quote_PDF {
   
    public id qid {get;set;}
    public Quote quo {get;set;}
    public QuoteLineItem quoitem {get;set;}
    public List<OrderItem> ActualQuoteLine{get;set;}
    public List<QuoteLineItem> qlList{get;set;}
    public List<Opportunity> oppList{get;set;}
    public Product2 prod {get;set;}
    public List<wrapclass> listwrap{get; set;}
    public String emailId{get;set;}
    public string CC_Addresses{get;set;}
    public string BCC_Addresses{get;set;}
    public String subject{get;set;}
    public string rsWallAddress {get;set;}
    public String quoteAddress {get; set;}
    public String body{get;set;}
    public String DocType {get; set;}
    List<Wrapper> wrapperList = new List<Wrapper>();
    public string quoteNo;
    public string accountName;
    public string accountShortName;
    public string factoryName;
    public string financialYear;
    public date Qdate;
    public string recordTypeName;
    public string ownerAlias;
    public double quoteLineItemCount{get;set;}
    public String BilltoPartyAddress {get; set;}
    public string accountImageURL{
        get{
            String imageURL='';
            List<Quote> quo = new List<Quote>();
            
            quo = [SELECT Id,Name,Owner.Name,Owner.Email,Owner.Phone,AccountId,BillingAddress,BillingCity,BillingCountry,
                   Account.Name,Email__c,Phone__c,Contact.Email,
                   BillingName,BillingPostalCode,BillingState,BillingStreet,ContactId,Contact.name,Document_Type__c,
                   ContractId,CreatedDate,Description,Discount,Distribution_Channel__c,Division__c,
                   Document_upload__c,Email,Enquiry_No__c,Exchange_Rate__c,ExpirationDate,Fax,GrandTotal,Gross_Wt__c,
                   Inco_Remark__c,Inco_Terms__c,Instruction_Description__c,Instruction_Type__c,IsDeleted,IsSyncing,
                   LineItemCount,Name_HPF__c,Net_Wt__c,OpportunityId,Over_Delivery_Tolerance__c,Partner_code__c,
                   Partner_function__c,Payment_Terms__c,Phone,PO_Date__c,PO_No__c,Pricebook2Id,Price_Book_Status__c,
                   Price_Book__c,QuoteNumber,QuoteToAddress,QuoteToCity,QuoteToCountry,QuoteToName,QuoteToPostalCode,
                   QuoteToState,QuoteToStreet,Quote_Date__c,Quote_Document_No__c,Quote_Document_Version__c,
                   Sales_Organisation__c,ShippingAddress,ShippingCity,ShippingCountry,ShippingHandling,
                   ShippingName,ShippingPostalCode,ShippingState,ShippingStreet,Srno_HS__c,Srno_HT__c,Status,Status__c,
                   Subtotal,Tax,Text_Description__c,Text_Type__c,TotalPrice,Total_Wt__c,Subject__c,Company_Master__r.Logo__c,
                   Under_Delivery_Tolerance__c,UnLimited_Tolerance__c,Valid_from__c,Valid_To__c,Quote_Remarks__c,Company_Master__r.Email__c,
                   Company_Master__r.Phone_1__c, Company_Master__r.Phone_2__c, Company_Master__r.Phone_3__c,Required_Delivery_Date__c
                   From Quote Where id=: qid];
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
    
        
    
    public Quote_PDF(){
        
        qid=ApexPages.currentPage().getParameters().get('id');
        quo = new Quote(); 
        quoitem = new QuoteLineItem();
        
        qlList = new List<QuoteLineItem>();
        listwrap  = new List<wrapclass>();
        
        quo=[SELECT Id,Name,Owner.Name,Owner.Email,Owner.Phone,AccountId,BillingAddress,BillingCity,BillingCountry,
            Account.Name,Email__c,Phone__c,Contact.Email,Contact.Salutation,
            BillingName,BillingPostalCode,BillingState,BillingStreet,ContactId,Contact.name,Document_Type__c,
            ContractId,CreatedDate,Description,Discount,Distribution_Channel__c,Division__c,
            Document_upload__c,Email,Enquiry_No__c,Exchange_Rate__c,ExpirationDate,Fax,GrandTotal,Gross_Wt__c,
            Inco_Remark__c,Inco_Terms__c,Instruction_Description__c,Instruction_Type__c,IsDeleted,IsSyncing,
            LineItemCount,Name_HPF__c,Net_Wt__c,OpportunityId,Over_Delivery_Tolerance__c,Partner_code__c,
            Partner_function__c,toLabel(Payment_Terms__c),Phone,PO_Date__c,PO_No__c,Pricebook2Id,Price_Book_Status__c,
            Price_Book__c,QuoteNumber,QuoteToAddress,QuoteToCity,QuoteToCountry,QuoteToName,QuoteToPostalCode,
            QuoteToState,QuoteToStreet,Quote_Date__c,Quote_Document_No__c,Quote_Document_Version__c,
            Sales_Organisation__c,ShippingAddress,ShippingCity,ShippingCountry,ShippingHandling,
            ShippingName,ShippingPostalCode,ShippingState,ShippingStreet,Srno_HS__c,Srno_HT__c,Status,Status__c,
            Subtotal,Tax,Text_Description__c,Text_Type__c,TotalPrice,Total_Wt__c,Subject__c,Company_Master__r.Logo__c,
            Under_Delivery_Tolerance__c,UnLimited_Tolerance__c,Valid_from__c,Valid_To__c,Quote_Remarks__c,Company_Master__r.Email__c,
            Company_Master__r.Phone_1__c, Company_Master__r.Phone_2__c, Company_Master__r.Phone_3__c,Required_Delivery_Date__c,Bill_to_Party__r.Number_Address_line_1__c,
            Bill_to_Party__r.Address_line_2__c,Bill_to_Party__r.Address_line_3__c,Bill_to_Party__r.City__c,Bill_to_Party__r.Region__c,
            Bill_to_Party__r.District__c,Bill_to_Party__r.Pin_Code__c,Bill_to_Party__r.State__c,Bill_to_Party__r.Country__c
            
            From Quote Where id=: qid ];
        
        List<Address_Information__c> Addinfo = new List<Address_Information__c>();
        Addinfo =[Select id,Name,Account__c,Number_Address_line_1__c,Address_line_2__c,Address_line_3__c,City__c,toLabel(Region__c),District__c,Pin_Code__c,State__c,toLabel(Country__c),Address_Type__c
                  from Address_Information__c where Account__c=:quo.Accountid AND Address_Type__c = 'BP' limit 1];
        
        emailId=quo.Contact.Email;
        subject=quo.Subject__c;
        DocType=quo.Document_Type__c;
        system.debug('emailId-------'+emailId);
        rsWallAddress = '';
        
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Email__c)+'/';
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Phone_1__c);
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Phone_2__c);
        rsWallAddress += checkAddressFieldForNull(rsWallAddress, quo.Company_Master__r.Phone_3__c);
        
      /*  BilltoPartyAddress = '';
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].Number_Address_line_1__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].Address_line_2__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].Address_line_3__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].City__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].Region__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].District__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].Pin_Code__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].State__c);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, Addinfo[0].Country__c);
*/
        BilltoPartyAddress = '';
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.BillingStreet);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.BillingCity);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.BillingPostalCode);
        BilltoPartyAddress += checkAddressFieldForNull(BilltoPartyAddress, quo.BillingCountry);
        
        if(DocType =='Proforma Invoice'){
            ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'Quote PDF cannot be generated because Document Type is "Proforma Invoice" ');
            ApexPages.addMessage(msg);
        }
        
        quoitem = [Select id ,Product2.HSN_Code__r.Name,Quote.QuoteNumber,Product2.ProductCode,Discount,Product2Id,Product2.Name,
                   Product2.Description,Description,ListPrice,Quantity,QuoteId,Quote.name,UnitPrice,Sales_UOM__r.name,TotalPrice,
                   Product2.Item_No__c,HSN_Code__c,Product2.Display_name__c,Cust_ETA__c,Container_type__c,No_of_drums__c,No_of_drums_Text__c,Pallet__c,
                   Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Display_Name__c,
                   Product2.Code__c
                   from QuoteLineItem Where QuoteId =: quo.id  ORDER BY Product2.Name ASC NULLS LAST Limit 1];
        
        system.debug('quo-------'+quoitem);
        
        qlList = [Select id ,Product2.HSN_Code__r.Name,Quote.QuoteNumber,Product2.ProductCode,Discount,Product2Id,Product2.Name,
                  Product2.Description,Description,ListPrice,Quantity,QuoteId,Quote.name,UnitPrice,Sales_UOM__r.name,TotalPrice,
                  Product2.Item_No__c,HSN_Code__c,Product2.Display_name__c,Cust_ETA__c,Container_type__c,No_of_drums__c,No_of_drums_Text__c,Pallet__c,
                  Product2.Cust_ETA__c,Product2.Container_type__c,Product2.No_of_drums__c,Product2.No_of_drums_Text__c,Product2.Pallet__c,Display_Name__c,
                  Product2.Code__c
                  from QuoteLineItem Where QuoteId =: quo.id ORDER BY Product2.Name ASC NULLS LAST];
        
        Set<Id> quoteids = new Set<Id>();
        
        for(QuoteLineItem test1 : qlList){
            
            quoteids.add(test1.id);
            ActualQuoteLine = [Select id ,QuoteLineItem.id
                               from OrderItem  WHERE QuoteLineItem.id=: test1.id];
            
          listwrap.add(new wrapclass(test1,ActualQuoteLine));
        }
        quoteLineItemCount = qlList.size();
    }
    
    
    
    public class wrapclass{
        public QuoteLineItem quo {get;set;}
        public list<OrderItem>tList{get;set;}
        public wrapclass(QuoteLineItem ben,list<OrderItem>data){
        this.quo=ben;
        this.tList=data;
        }
        
    } 
    
    public pageReference SavePdf(){  
        
        Quote quo11= [SELECT Id, Name,Account.Name, Company_Master__r.Name,Document_Type__c,QuoteNumber,Owner.Alias
                      From Quote Where id=: qid];
        quoteNo=quo11.QuoteNumber;
        accountName=quo11.Account.Name;
       // accountShortName=quo11.Account_short_name__c;
        factoryName=quo11.Company_Master__r.Name;
      //  recordTypeName=quo11.RecordType.name;
        ownerAlias=quo11.Owner.Alias;
        financialYear='2023-24';
        Qdate = system.today();
        String dateStr = Date.today().format();
        //System.debug('>>>>' + dateStr);
        //System.assertEquals(dateStr, '24/04/2015');
       /* quo11.Is_PDF_Created__c=true;
        if(quo11.Is_PDF_Created__c==true){
            quo11.Quote_PDF_Number__c=quo11.Quote_PDF__c;
        }
        update quo11;*/
        try{
            Attachment a;
            PageReference pdf;
            pdf = Page.Quote_Template;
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
             name= quoteNo +'/'+ dateStr +'/V'+at.size()+'.pdf';
            else
            {
               // name=accountName +'-'+ quoteNo + '_V'+'.pdf'; // 'Quote Pdf.pdf';
               //name=accountShortName +'/'+   financialYear + '/'+ RecordTypeName + '/'+ ownerAlias +'/'+ quoteNo + '/V'+at.size()+'.pdf';
             name= quoteNo +'/'+ dateStr +'/V'+at.size()+'.pdf';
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
        
        
        oppList= [ SELECT Id, Name, StageName
                  FROM Opportunity WHERE Id =: quo.OpportunityId ];
        
        oppList[0].StageName='Negotiation';
        
       // update oppList;
        
        Quote quo11= [SELECT Id, Name,Account.Name,Company_Master__r.Name,
                      Opportunity.StageName,Document_Type__c, Status,QuoteNumber,Owner.Alias,Owner.Email,Quote_Status__c
                      From Quote Where id=: qid];
        
  /*    if(quo11.Quote_Status__c!='Won'){
        ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'To Send the Quote Please Close the Quote First...!!!');
        ApexPages.addMessage(msg);
        return null;
        } */
            
        user usremail = [Select id,name,Email from User where id =: quo11.OwnerId];
        quoteNo=quo11.QuoteNumber;
        accountName=quo11.Account.Name;
     //   accountShortName=quo11.Account_short_name__c;
        factoryName=quo11.Company_Master__r.Name;
     //   recordTypeName=quo11.RecordType.name;
        ownerAlias=quo11.Owner.Alias;
        financialYear='2023-24';
        Qdate = system.today();
        String dateStr = Date.today().format();
        if(quo11.Status !=null){
            quo11.Status='Submitted';
        }
        
        update quo11;

        Attachment a; 
        for(String key : emailId.split(';'))
        {
            wrapperList.add(new Wrapper(key));
        }
        String[] addresses = new string [wrapperList.size()];
        String[] ccAddresses = new string [wrapperList.size()];
        PageReference pdf;
        pdf = Page.Quote_Template;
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
             name= quoteNo +'/'+ dateStr +'/V'+at.size()+'.pdf';
        else
        {
           // name=accountName +'-'+ quoteNo + '_V'+'.pdf'; // 'Quote Pdf.pdf';
          // name=accountShortName +'/'+  financialYear + '/'+ RecordTypeName + '/'+ ownerAlias +'/'+ quoteNo + '/V'+at.size()+'.pdf';
             name= quoteNo +'/'+ dateStr +'/V'+at.size()+'.pdf';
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
       // email.setToAddresses(ccAddresses);
       // email.setToAddresses(addresses); //Used SOQL to retrieve addresses in the address
        // email.setToAddresses(customerEmail);
        email.setHtmlBody(body);
        user u = [Select id,name from User where id =: quo11.OwnerId];
        
        User currUser = [Select Id,Signature from User where Id=:userinfo.getuserId()];
        string userSignature = currUser.Signature;
        if (String.isNotBlank(userSignature)) {
        userSignature = userSignature.replace('\n','<br>');
        }
        
        string uId = u.id;
        
        Messaging.Emailfileattachment efa = new Messaging.Emailfileattachment();
        efa.setFileName(attach.Name);
        efa.setBody(attach.Body);
        email.setTargetObjectId(uId);
        email.setWhatId(quo11.id);
        email.setTreatTargetObjectAsRecipient(false);
       // email.setTemplateId(et.Id);
        email.setSaveAsActivity(true);
        System.debug('email.setTemplateId(et.Id)==>'+email);
        email.setFileAttachments(new Messaging.EmailFileAttachment[] {efa});
        System.debug('email===>'+email);
        System.debug('email.ToAddresses===>'+email.ToAddresses);
        System.debug('emailId===>'+emailId);
        if(emailId == null || emailId == ''){
        ApexPages.Message msg = new ApexPages.Message(ApexPages.Severity.ERROR,'To Send the Quote PDF,Please Add Sender Email Id...!!!');
        ApexPages.addMessage(msg);
        return null;
        } 
        else{
        Messaging.SendEmailResult [] r = Messaging.SendEmail(new Messaging.SingleEmailMessage[] {email}); 
        }
        
       // Messaging.SendEmailResult [] r = Messaging.SendEmail(new Messaging.SingleEmailMessage[] {email}); 
        
       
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