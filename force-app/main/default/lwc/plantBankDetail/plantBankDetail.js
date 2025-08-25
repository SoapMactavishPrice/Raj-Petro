import { LightningElement,track ,api,wire } from 'lwc';
import { updateRecord } from "lightning/uiRecordApi";
import ID_FIELD from "@salesforce/schema/Quote.Id";
import Plant_Bank_Detail__c_FIELD from "@salesforce/schema/Quote.Plant_Bank_Detail__c";
import ACCOUNTNUMBER_FIELD from "@salesforce/schema/Quote.Plant_Bank_Detail__r.Bank_A_C_No__c";
import { getRecord, getFieldValue } from "lightning/uiRecordApi";
const fields = [Plant_Bank_Detail__c_FIELD,ACCOUNTNUMBER_FIELD];
export default class PlantBankDetail extends LightningElement {
    @api recordId;
    @track lazyLoad=false;
    @api objectApiName;
    @track plantCode='';
    @track filterResult='';
    @track AccNumber=null;

    @wire(getRecord, { recordId: "$recordId",fields  })
    opp({ error, data }) {
      if (data) {
        console.log('==> getRecord', JSON.stringify(data));
        this.data = data;
        this.plantCode = this.data.fields.Plant_Bank_Detail__c.value;
        if(data.fields.Plant_Bank_Detail__r.value.fields.Bank_A_C_No__c.value!=null){
            this.AccNumber=data.fields.Plant_Bank_Detail__r.value.fields.Bank_A_C_No__c.value;
        }
      } else if (error) {
        console.log(error);
        this.error = error;
      }
    }
    connectedCallback() {
      console.log('OUTPUT connectedCallback : ',this.recordId);
      setTimeout(() => {
          this.lazyLoad=true;
      }, 2000);
    
    }
    handlePlantSelection(event) {
    if (event.detail.selectedRecordId != null) {
        console.log('handlePlantSelection call ', JSON.stringify(event.detail.selectedRecordId));
        this.plantCode = event.detail.selectedRecordId;
        this.AccNumber=event.detail.selectedData.Bank_A_C_No__c;
        const fields = {};
        console.log('OUTPUT : ',this.recordId);
        fields[ID_FIELD.fieldApiName] = this.recordId;
        fields[Plant_Bank_Detail__c_FIELD.fieldApiName] = event.detail.selectedRecordId;
        
        //5. Create a config object that had info about fields. 
        //Quick heads up here we are not providing Object API Name
        const recordInput = {
        fields: fields
        };

        // //6. Invoke the method updateRecord()
        updateRecord(recordInput).then((record) => {
          console.log(record);
        });
    } else {
      console.log('else handlePlantSelection');
      event.preventDefault();
    }
  }
}