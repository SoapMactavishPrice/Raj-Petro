import { LightningElement,track,api,wire } from 'lwc';
import createQuoteAndRelated from '@salesforce/apex/createVersionController.createQuoteAndRelated';
import { CloseActionScreenEvent } from 'lightning/actions';

export default class CreateVersionControl extends LightningElement {

    @api recordId;
    @api objectApiName;
    @track showSpinner=false;
    @track ResponseMessage='';
    @track quoteName='';
    @track quoteId='';
    @track errorResponseMessage='';
    connectedCallback(){
        this.showSpinner=true;
        setTimeout(() => {
            console.log('this.recordId ',this.recordId);
            createQuoteAndRelated({quoteId:this.recordId})
        .then((result)=>{
            console.log('result ',result);
            this.showSpinner=false;
            if(result.includes('true')){
                var after_ = result.slice(result.indexOf(',') + 1);
                this.quoteId='/lightning/r/Quote/'+after_+'/view';
                console.log('this.quoteId '+this.quoteId);
                this.ResponseMessage='Quote cloned successfully';
            }else{
                this.errorResponseMessage='Something went wrong , can you please try again.'
            }
            console.log('ResponseMessage',this.ResponseMessage);
            console.log('errorResponseMessage',this.errorResponseMessage);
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