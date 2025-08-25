import { LightningElement,track,api,wire } from 'lwc';
import mapFieldsToProformaInvoice from '@salesforce/apex/createProformaInvoiceFromOrder.mapFieldsToProformaInvoice';
import { CloseActionScreenEvent } from "lightning/actions";
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from "lightning/navigation";

export default class CreateProformaInvoiceFromOrder extends NavigationMixin(LightningElement) {
    @api recordId;
    @api objectApiName;
    @track recordDataId = '';
    @track showSpinner=false;
    @track showError = '';
    // @wire(getRecord, { recordId: '$recordId', fields })
    // soData({ error, data }) {
    //     console.log('worec call');
    //     if (data) {
    //         console.log('===== > ',data);
            
    //     } else if (error) {
    //         console.log('= erorr',error);
    //         this.isError = error;
    //     }
    // };
    connectedCallback(){
        //this.showSpinner=true;
        this.showSpinner=true;
        setTimeout(() => {
           

        mapFieldsToProformaInvoice({
            QuoteID : this.recordId
        })
        .then((result)=>{
            this.showSpinner=false;
            console.log('OUTPUT : document.URL ',location.href);
            window.open('/lightning/r/Proforma_Invoice__c/'+result+'/view');
           
            //window.location.href ='/lightning/r/Proforma_Invoice__c/'+result+'/view'
            history.replaceState(null, document.title, location.href);
            this.dispatchEvent(new CloseActionScreenEvent());
            this.showToast('Success','Proforma Invoice created successfully');
            //this.navigateToRecordPage(result);
           

        })
        .catch((error) =>{
            this.showSpinner=false;
            console.log('error',error.body.message);
            this.showError = error.body.message;
            //this.dispatchEvent(new CloseActionScreenEvent());
        })
    }, 2000);
}


showToast(toastType, toastMsg) {
    const event = new ShowToastEvent({
        title: toastMsg,
        message: toastType,
        variant: toastType,
        mode: "dismissable"
    });
    this.dispatchEvent(event);
}
navigateToRecordPage(id) {
    // console.log('enqId ** ', this.recordId);
    this[NavigationMixin.Navigate]({
      type: 'standard__recordPage',
      attributes: {
        recordId: id,
        objectApiName: 'Proforma_Invoice__c',
        actionName: 'view'
      }
    });
  }


}