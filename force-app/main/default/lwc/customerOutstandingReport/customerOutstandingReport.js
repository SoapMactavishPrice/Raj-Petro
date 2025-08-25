import { LightningElement, api, track, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

import APICalloutOutstandingReport from '@salesforce/apex/IntegrationHandler.APICalloutOutstandingReport';

// import APIcalloutCreditLimitExposure from '@salesforce/apex/IntegrationHandler.APIcalloutCreditLimitExposure';
// import getL3Status from '@salesforce/apex/IntegrationHandler.getL3Status';

import ACCOUNT_SAPCustomerCode from '@salesforce/schema/Account.SAP_Customer_Code__c';
import ACCOUNT_CompanyCode from '@salesforce/schema/Account.Company_Code__c';
import ACCOUNT_CompanyCodeCompanyCode from '@salesforce/schema/Account.Company_Code__r.Company_Code__c';


export default class CustomerOutstandingReport extends LightningElement {
    @api get recordId() {
        return this._recordId;
    }
    set recordId(value) {
        this._recordId = value;
    }

    @track data;

    @track companyCode;
    @track customerCode;
    @track fromDate;
    @track toDate;



    @wire(getRecord, { recordId: "$recordId", fields: [ACCOUNT_SAPCustomerCode, ACCOUNT_CompanyCode, ACCOUNT_CompanyCodeCompanyCode] })
    wiredAccountRecord({ error, data }) {
        if (data) {
            console.log('wiredAccountRecord data', data, JSON.stringify(data));
            this.companyCode = getFieldValue(data, ACCOUNT_CompanyCodeCompanyCode);
            this.customerCode = getFieldValue(data, ACCOUNT_SAPCustomerCode);
        }
        else if (error) {
            console.log('wiredAccountRecord error', error);
            this.showToast('Error', error, 'error', error);
        }
        else {
            console.log('wireAccountRecord no data available');
        }
    }


    handleChange(event) {
        const { name, value } = event.target;
        this[name] = value;
    }
    connectedCallback() {
        console.log('OUTPUT : connectedCallback',);
       this.showSpinner=true;
       setTimeout(() => {
            this.getOutstandingReport();
        }, 2000);
    }

    getOutstandingReport() {
        // if (this.fromDate > this.toDate) {
        //     this.showToast('Error', 'From Date cannot be greater than To Date', 'error', null);
        //     return;
        // }
        // if (this.fromDate == null || this.fromDate == '' || this.fromDate == undefined) {
        //     this.showToast('Error', 'Please enter From Date', 'error', null);
        //     return;
        // }
        // if (this.toDate == null || this.toDate == '' || this.toDate == undefined) {
        //     this.showToast('Error', 'Please enter To Date', 'error', null);
        //     return;
        // }

        this.showSpinner = true;
        this.data = null;

        // const convertedFromDate = new Date(this.fromDate).toISOString().slice(0, 10).replaceAll('-', '');
        // const convertedToDate = new Date(this.toDate).toISOString().slice(0, 10).replaceAll('-', '');
        console.log('OUTPUT : getOutstandingReport',this.companyCode);
        console.log('OUTPUT : getOutstandingReport',this.customerCode);
        APICalloutOutstandingReport({
            companyCode: this.companyCode,
            customerCode: this.customerCode,
            fromDate: '',
            toDate: ''
        })
            .then((result) => {
                console.log('APICalloutOutstandingReport result', result);
                this.data = JSON.parse(result);
                if (!this.data) {
                    this.data = [];
                }
                this.showSpinner = false;
            })
            .catch((error) => {
                console.log('APICalloutOutstandingReport error', JSON.stringify(error));
                this.showToast('Error', error, 'error', error);
            })
            .finally(() => {
                this.showSpinner = false;
            });
    }







    showToast(title, message, variant, error) {
        if (error) {
            if (error.message) message = error.message;
            else if (error.body && error.body.message) message = error.body.message;
        }
        const evt = new ShowToastEvent({
            title: title,
            message: message,
            variant: variant
        });
        this.dispatchEvent(evt);
    }


}