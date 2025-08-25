import { LightningElement, api, track, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

import { loadStyle } from 'lightning/platformResourceLoader';
import Quick_Action_Popup_Style from '@salesforce/resourceUrl/Quick_Action_Popup_Style';

import getL3Status from '@salesforce/apex/IntegrationHandler.getL3Status';
import APIcalloutCreditLimitExposure_v1 from '@salesforce/apex/IntegrationHandler.APIcalloutCreditLimitExposure_v1';
import APICalloutCreditControl from '@salesforce/apex/IntegrationHandler.APICalloutCreditControl';
import APICalloutCustomerAgeingReport from '@salesforce/apex/IntegrationHandler.APICalloutCustomerAgeingReport';
import APICalloutOutstandingReport from '@salesforce/apex/IntegrationHandler.APICalloutOutstandingReport';

import ACCOUNT_SAPCustomerCode from '@salesforce/schema/Account.SAP_Customer_Code__c';
import ACCOUNT_CompanyCode from '@salesforce/schema/Account.Company_Code__c';
import ACCOUNT_CompanyCodeCompanyCode from '@salesforce/schema/Account.Company_Code__r.Company_Code__c';


export default class CheckCreditLimitExposure extends LightningElement {
    @api recordId;

    /*
    @track columns = [
        { label: 'Customer Name', fieldName: 'NAME_1' },
        { label: 'Customer No.', fieldName: 'CUSTOMER', },
        { label: 'Total Receivables', fieldName: 'TOTAL_RECEIVABLES', type: 'Number' },
        { label: 'Sales Value', fieldName: 'SALES_VALUE' },
        { label: 'Credit Limit Used', fieldName: 'CREDIT_LIMIT_USED', type: 'Number' },
        { label: 'Credit Limit', fieldName: 'CREDIT_LIMIT', type: 'Number' },
        { label: 'Credit Exposure', fieldName: 'CREDIT_EXPOSURE', type: 'Number' },
        { label: 'Credit Control Area', fieldName: 'CREDIT_CONTROL_AREA' },
        { label: 'City', fieldName: 'CITY' },
    ];
    */

    @track isCreditLimitModalVisible;
    @track isCustomerOutstandingReportModalVisible;
    @track isCreditControlModalVisible;
    @track isReportsCustomerAgeingModalVisible;

    @track isButtonVisible;
    @track data;
    @track accountId;


    @track orderRecord;

    @track showSpinner;





    connectedCallback() {
        console.log('OUTPUT : ', this.recordId);

        getL3Status({ SoId: this.recordId })
            .then((result) => {
                console.log('getL3Status OUTPUT == > ', result);
                this.isButtonVisible = result.Level_2__c;
                this.orderRecord = result;
                this.accountId = result.AccountId;

                // this.isButtonVisible = true;
            })

    }


    @wire(getRecord, { recordId: "$accountId", fields: [ACCOUNT_SAPCustomerCode, ACCOUNT_CompanyCode, ACCOUNT_CompanyCodeCompanyCode] })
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


    get yearOptions() {
        let yearOptions = [];
        // add last 5 years in asc
        const currentYear = new Date().getFullYear();
        for (let i = 0; i < 5; i++) {
            yearOptions.push({ label: `${currentYear - i}`, value: `${currentYear - i}` });
        }
        return yearOptions;
    }



    handleClick(event) {
        const { action } = event.currentTarget.dataset;

        if (action === 'viewCreditLimit') {
            APIcalloutCreditLimitExposure_v1({ SoId: this.orderRecord.Id })
                .then((result) => {
                    console.log('result== > ', result);
                    this.data = JSON.parse(result);
                    if (this.data.length > 0) {
                        this.isCreditLimitModalVisible = true;
                    }
                })
                .catch((error) => {
                    console.log('error== > ', error);
                    this.showToast('Error', error, 'error', error);
                });
        }
        else if (action === 'customerOutstandingReport') {
            loadStyle(this, Quick_Action_Popup_Style + '/Quick_Action_Popup_Style_95.css');
            this.isCustomerOutstandingReportModalVisible = true;
            this.getOutstandingReport();
        }
        else if (action === 'creditControl') {
            loadStyle(this, Quick_Action_Popup_Style + '/Quick_Action_Popup_Style_85.css');
            this.isCreditControlModalVisible = true;
        }
        else if (action === 'reportsCustomerAgeing') {
            loadStyle(this, Quick_Action_Popup_Style + '/Quick_Action_Popup_Style_85.css');
            this.isReportsCustomerAgeingModalVisible = true;
        }
    }


    handleChange(event) {
        const { name, value } = event.target;
        this[name] = value;
    }

    @track customerName = '';
    getOutstandingReport(event) {
        this.isCustomerOutstandingReportModalVisible = true;
        if (this.fromDate > this.toDate) {
            this.showToast('Error', 'From Date cannot be greater than To Date', 'error', null);
            return;
        }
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
        console.log('APICalloutOutstandingReport call : ',);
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
                if (this.data.length > 0) {
                    this.customerName = this.data[0].CUSTOMER_NAME;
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


    getCreditControl(event) {
        if (this.fromYear > this.toYear) {
            this.showToast('Error', 'From Year cannot be greater than To Year', 'error', null);
            return;
        }
        if (this.fromYear == null || this.fromYear == '' || this.fromYear == undefined) {
            this.showToast('Error', 'Please enter From Year', 'error', null);
            return;
        }
        if (this.toYear == null || this.toYear == '' || this.toYear == undefined) {
            this.showToast('Error', 'Please enter To Year', 'error', null);
            return;
        }

        this.showSpinner = true;
        APICalloutCreditControl({
            accountId: this.orderRecord?.AccountId,
            orderId: this.orderRecord?.Id,
            companyCode: this.orderRecord?.Account?.Company_Code__r?.Company_Code__c,
            customerCode: this.orderRecord?.Account?.SAP_Customer_Code__c,
            fromYear: this.fromYear,
            toYear: this.toYear
        })
            .then((result) => {
                // console.log('APICalloutCreditControl result', result);
                this.data = JSON.parse(result);

                this.data.forEach((item, index) => {
                    item.index = index;
                });

                this.showSpinner = false;
            })
            .catch((error) => {
                console.log('APICalloutCreditControl error', error);
                this.showToast('Error', error, 'error', error);
                this.showSpinner = false;
            });
    }

    getCustomerAgeing(event) {
        if (this.fromYear > this.toYear) {
            this.showToast('Error', 'From Year cannot be greater than To Year', 'error', null);
            return;
        }
        if (this.fromYear == null || this.fromYear == '' || this.fromYear == undefined) {
            this.showToast('Error', 'Please enter From Year', 'error', null);
            return;
        }
        if (this.toYear == null || this.toYear == '' || this.toYear == undefined) {
            this.showToast('Error', 'Please enter To Year', 'error', null);
            return;
        }

        this.showSpinner = true;
        APICalloutCustomerAgeingReport({
            accountId: this.orderRecord?.AccountId,
            orderId: this.orderRecord?.Id,
            companyCode: this.orderRecord?.Account?.Company_Code__r?.Company_Code__c,
            customerCode: this.orderRecord?.Account?.SAP_Customer_Code__c,
            fromYear: this.fromYear,
            toYear: this.toYear
        })
            .then((result) => {
                // console.log('APICalloutCustomerAgeingReport result', result);
                this.data = JSON.parse(result);

                this.data.forEach((item, index) => {
                    item.index = index;
                });

                this.showSpinner = false;
            })
            .catch((error) => {
                console.log('APICalloutCustomerAgeingReport error', error);
                this.showToast('Error', error, 'error', error);
                this.showSpinner = false;
            });
    }






    handleClose() {
        this.isCreditLimitModalVisible = false;
        this.isCustomerOutstandingReportModalVisible = false;
        this.isCreditControlModalVisible = false;
        this.isReportsCustomerAgeingModalVisible = false;
        this.fromYear = null;
        this.toYear = null;

        this.data = null;

        const cssLinks = document.querySelectorAll("link");
        if (cssLinks) {
            cssLinks.forEach((link) => {
                const href = link.href;
                if (href && href.includes('quick_action_popup_style')) {
                    console.log('removing stylesheet', href);
                    link.remove();
                }
            })
        }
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