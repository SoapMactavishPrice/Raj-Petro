import { LightningElement,api,track } from 'lwc';
export default class Reusepicklistinlwcconatiner extends LightningElement {
    @api recordId;
    @api objectApiName;
    @track objectName;
    @track fields;
    @track isLoaded=false;

    connectedCallback() {
        console.log('OUTPUT container: ',this.objectApiName);
        if(this.objectApiName =='Quote'){
            console.log('inside  : ');
            this.objectName ='Quote_Header_Partner_Function__r';
            this.fields=['Quote_Header_Partner_Function__c.Id', 'Quote_Header_Partner_Function__c.Partner_code__c'];
            this.isLoaded=true;
            console.log('inside  after: ');
        }
    }
}