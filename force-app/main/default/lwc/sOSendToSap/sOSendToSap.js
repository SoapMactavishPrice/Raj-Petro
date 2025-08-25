import { LightningElement,track,api,wire } from 'lwc';
import APIcalloutSalesOrder from '@salesforce/apex/IntegrationHandler.APIcalloutSalesOrder';
import { CloseActionScreenEvent } from 'lightning/actions';

export default class SOSendToSap extends LightningElement {
    @api recordId;
    @api objectApiName;
    @track showSpinner=false;
    @track ResponseMessage='';
    @track errorResponseMessage='';
    connectedCallback(){
        this.showSpinner=true;
        setTimeout(() => {
            console.log('this.recordId ',this.recordId);
        APIcalloutSalesOrder({SoId:this.recordId})
        .then((result)=>{
            console.log('result ',result);
            this.showSpinner=false;
            if(result!='false'){
                this.ResponseMessage=result;
            }else{
                this.errorResponseMessage='Something went wrong , can you please try again.'
            }
            console.log('ResponseMessage',this.ResponseMessage);
            console.log('errorResponseMessage',this.errorResponseMessage);
            history.replaceState(null, document.title, location.href);
            // window.addEventListener('popstate', function () {
            //     history.pushState(null, document.title, location.href);
            // });
            //window.location.href=location.href;
        })
        .catch((error) =>{
            console.log('= erorr',error);
            this.showSpinner=false;
        })
        }, 2000);
        
    }

    closeModal(event) {
        this.dispatchEvent(new CloseActionScreenEvent());
    }
}