import { LightningElement, api, wire,track } from 'lwc';
import getRealatedList from "@salesforce/apex/NewEnquiryController.getRelatedList"; 
import getAccountBySapCode from "@salesforce/apex/NewEnquiryController.getAccountBySapCode"; 
import { updateRecord } from "lightning/uiRecordApi";
import QUOTE_OBJECT from "@salesforce/schema/Quote";
import ID_FIELD from "@salesforce/schema/Quote.Id";
import DOC_SEND from "@salesforce/schema/Quote.Document_send_L__c";
import DOC_SEND_TEMP from "@salesforce/schema/Quote.Document_upload__c";
import getQuoteData from "@salesforce/apex/NewEnquiryController.getQuoteData"; 

import PRO_ID_FIELD from "@salesforce/schema/Proforma_Invoice__c.Id";
import PRO_DOC_SEND from "@salesforce/schema/Proforma_Invoice__c.Document_send_L__c";
import PRO_DOC_SEND_TEMP from "@salesforce/schema/Proforma_Invoice__c.Document_upload__c"; 
import QuoteId from "@salesforce/schema/Proforma_Invoice__c.Quote__c"; 
import getProfData from "@salesforce/apex/NewEnquiryController.getProfData"; 

import { getRecord, getFieldValue } from "lightning/uiRecordApi";
const fields = [QuoteId];

export default class Reusepicklistinlwc extends LightningElement {
 @api recordId;
 @api objectApiName;
 @track objectName;
 @track isloaded=false;
 @track options=[];
 @track selectedValue='';
 @track quoteId='';

@wire(getRecord, { recordId: "$recordId",fields  })
    opp({ error, data }) {
      if (data) {
        console.log('==> getRecord', JSON.stringify(data));
       if(this.objectApiName =='Proforma_Invoice__c'){
            this.quoteId = data.fields.Quote__c.value;
       }
      } else if (error) {
        console.log(error);
        this.error = error;
      }
    }

    connectedCallback() {
        if(this.objectApiName =='Quote'){
            this.objectApiName='Quote__c';
            this.objectName='Quote_Header_Partner_Function__c';
        }

         if(this.objectApiName =='Proforma_Invoice__c'){
            this.objectApiName='Proforma_Invoice__c';
            this.objectName='Proforma_Invoice_Header_Partner_Function__c';
        }
        console.log('OUTPUT connectedCallback child : ',this.objectName);
        getRealatedList({ObjectName:this.objectName , 
                         pranetObjectName:this.objectApiName,
                         parentRecId:this.recordId})
                         .then((result)=>{
                             console.log('getRealatedList OUTPUT : ',JSON.parse(result));
                             this.options=JSON.parse(result);
                             console.log('getRealatedList OUTPUT : ',JSON.parse(result));
                             if(this.objectApiName =='Quote__c'){
                                   getQuoteData({qId:this.recordId})
                                .then((result)=>{
                                    console.log('OUTPUT : getQuoteData',result);
                                    this.selectedValue=result;
                                })
                             }else if(this.objectApiName =='Proforma_Invoice__c'){
                                   getProfData({qId:this.recordId})
                                .then((result)=>{
                                    console.log('OUTPUT : getProfData',result);
                                    this.selectedValue=result;
                                })

                             }
                            
                             if(this.options.length>0){
                                 this.isloaded=true;
                             }
                         })
        
    }

    handleValueChange(event){
        var selectedId = event.detail.value;
        console.log('OUTPUT : selectedId ',selectedId);
        //this.selectedValue=selectedId;
        var item =this.options.find(x => x.value == selectedId);
        console.log('OUTPUT : item ',item.code);

        getAccountBySapCode({code:item.code})
        .then((result)=>{
            console.log('OUTPUT : ',result);

            const fields = {};
            if(this.objectApiName =='Quote'){
                fields[ID_FIELD.fieldApiName] = this.recordId;
                fields[DOC_SEND.fieldApiName] = result;
                fields[DOC_SEND_TEMP.fieldApiName] = selectedId;
            }else{
                fields[PRO_ID_FIELD.fieldApiName] = this.recordId;
                fields[PRO_DOC_SEND.fieldApiName] = result;
                fields[PRO_DOC_SEND_TEMP.fieldApiName] = selectedId;
            }
            
            
        
            //5. Create a config object that had info about fields. 
            //Quick heads up here we are not providing Object API Name
            const recordInput = {
            fields: fields
            };

            //6. Invoke the method updateRecord()
            updateRecord(recordInput).then((record) => {
            console.log(record);
            });
        })

        
    }
}