import { LightningElement, track, api } from 'lwc';
import { CloseActionScreenEvent } from 'lightning/actions';
import { RefreshEvent } from 'lightning/refresh';
import { notifyRecordUpdateAvailable } from 'lightning/uiRecordApi';

import APICalloutGetInvoices from '@salesforce/apex/IntegrationHandler.APICalloutGetInvoices';


export default class GetInvoicesActionLWC extends LightningElement {

    @api
    get recordId() {
        return this._recordId;
    }
    set recordId(value) {
        if (value) {
            this._recordId = value;
            this.getInvoiceData();
        }
    }

    @track showSpinner = true;

    connectedCallback() {

    }

    async getInvoiceData() {
        await APICalloutGetInvoices({ recordId: this.recordId })
            .then(result => {
                console.log('getInvoiceData result', result);
            })
            .catch(error => {
                console.log('getInvoiceData error', error);
            });

        await notifyRecordUpdateAvailable([this.recordId]);
        await this.dispatchEvent(new RefreshEvent());
        setTimeout(() => {
            this.dispatchEvent(new CloseActionScreenEvent());
        }, 2000);
    }


}