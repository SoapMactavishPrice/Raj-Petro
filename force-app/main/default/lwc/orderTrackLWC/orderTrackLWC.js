import { LightningElement, track, api, wire } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { getRecord, updateRecord, getFieldValue } from 'lightning/uiRecordApi';
import { getRelatedListRecords } from 'lightning/uiRelatedListApi';
// import { CurrentPageReference } from 'lightning/navigation';

import getInvoiceTrackingLinksExport from '@salesforce/apex/IntegrationHandler.getInvoiceTrackingLinksExport';
import getVIMLiveTrackingLink from '@salesforce/apex/IntegrationHandler.getVIMLiveTrackingLink';
// import getTrackingStatus from '@salesforce/apex/VIMTrackingAPI.getTrackingStatus';



import ORDER_Id from '@salesforce/schema/Order.Id';
import ORDER_Name from '@salesforce/schema/Order.Name';
import ORDER_AccountId from '@salesforce/schema/Order.AccountId';
import ORDER_AccountName from '@salesforce/schema/Order.Account.Name';
import ORDER_AccountCustomerCode from '@salesforce/schema/Order.Account.SAP_Customer_Code__c';
import ORDER_RecordTypeName from '@salesforce/schema/Order.RecordType.Name';

import INVOICE_Id from '@salesforce/schema/Invoice__c.Id';
import INVOICE_Name from '@salesforce/schema/Invoice__c.Name';
import INVOICE_OrderNumber from '@salesforce/schema/Invoice__c.Order__r.SAP_Doc_no__c';
import INVOICE_CreatedDate from '@salesforce/schema/Invoice__c.CreatedDate';
import INVOICE_CreatedByName from '@salesforce/schema/Invoice__c.CreatedBy.Name';
import INVOICE_InvoiceNumber from '@salesforce/schema/Invoice__c.Invoice_No__c';
import INVOICE_OrderProductName from '@salesforce/schema/Invoice__c.Order_Product__r.Product2.Name';
import INVOICE_Quantity from '@salesforce/schema/Invoice__c.Quantity__c';
import INVOICE_TrackingId from '@salesforce/schema/Invoice__c.Tracking_Id__c';
import INVOICE_TrackingURL from '@salesforce/schema/Invoice__c.Tracking_URL__c';


const ORDER_FIELDS = [
    ORDER_Id,
    ORDER_Name,
    ORDER_AccountId,
    ORDER_AccountName,
    ORDER_AccountCustomerCode,
    ORDER_RecordTypeName
];

const INVOICE_FIELDS = [
    INVOICE_Id,
    INVOICE_Name,
    INVOICE_OrderNumber,
    INVOICE_CreatedDate,
    INVOICE_CreatedByName,
    INVOICE_InvoiceNumber,
    INVOICE_OrderProductName,
    INVOICE_Quantity,
    INVOICE_TrackingId,
    INVOICE_TrackingURL
];



export default class OrderTrackLWC extends LightningElement {

    @api
    get recordId() {
        return this._recordId;
    }
    set recordId(value) {
        if (value) {
            this._recordId = value;
            this.invoiceRelatedFields = INVOICE_FIELDS.map(field => `Invoice__c.${field.fieldApiName}`);
        }
    }

    /*
    @wire(CurrentPageReference)
    getStateParameters(currentPageReference) {
        if (currentPageReference) {
            console.log('OrderTrackLWC currentPageReference', currentPageReference.state.recordId);
            if (currentPageReference.state.recordId) {
                this.recordId = currentPageReference.state.recordId;
            }
        }
    }
    */






    @track showSpinner;
    @track showInvoiceRecordSpinner;

    @track showTrackingModal;
    @track showInvoiceModal;

    @track trackingURL;
    @track invoiceId;



    @track invoiceData;



    connectedCallback() { }

    renderedCallback() { }




    @wire(getRecord, { recordId: '$recordId', fields: ORDER_FIELDS })
    wiredOrderRecord({ error, data }) {
        if (data) {
            console.log('wiredOrderRecord data', JSON.stringify(data));
            this.customerCode = getFieldValue(data, ORDER_AccountCustomerCode);
            this.recordType = getFieldValue(data, ORDER_RecordTypeName);

            if (this.invoiceData) {
                const trackingIds = this.invoiceData.filter(invoice => invoice.trackingId && !invoice.trackingURL).map(invoice => invoice.trackingId);
                if (this.invoiceData && this.recordType && trackingIds) {
                    this.getTrackingUrls(trackingIds);
                }
            }
        }
        else if (error) {
            console.log('wiredOrderRecord error', error);
        }
        else {
            console.log('wiredOrderRecord no data');
        }
    }


    @wire(getRelatedListRecords, {
        parentRecordId: '$recordId',
        relatedListId: 'Invoices__r',
        fields: '$invoiceRelatedFields',
        sortBy: ['Invoice__c.Name']
    })
    wiredInvoiceRecords({ error, data }) {
        if (data) {
            console.log('wiredInvoiceRecords data', JSON.stringify(data));
            this.invoiceData = [];
            let trackingIds = [];
            data.records.forEach(invoice => {
                const invoiceRow = {
                    id: getFieldValue(invoice, INVOICE_Id),
                    invoiceNumber: getFieldValue(invoice, INVOICE_InvoiceNumber),
                    invoiceName: getFieldValue(invoice, INVOICE_Name),
                    orderNumber: getFieldValue(invoice, INVOICE_OrderNumber),
                    createdDate: getFieldValue(invoice, INVOICE_CreatedDate),
                    createdByName: getFieldValue(invoice, INVOICE_CreatedByName),
                    orderProduct: getFieldValue(invoice, INVOICE_OrderProductName),
                    quantity: getFieldValue(invoice, INVOICE_Quantity),
                    trackingId: getFieldValue(invoice, INVOICE_TrackingId),
                    trackingURL: getFieldValue(invoice, INVOICE_TrackingURL)
                };

                const invoiceId = getFieldValue(invoice, INVOICE_Id);
                const invoiceRowIndex = this.invoiceData.findIndex(ele => ele.id === invoiceId);
                if (invoiceRowIndex > -1) {
                    this.invoiceData[invoiceRowIndex] = invoiceRow;
                }
                else {
                    this.invoiceData.push(invoiceRow);
                }
                if (this.recordType == 'Export') {
                    if (getFieldValue(invoice, INVOICE_TrackingId) && !getFieldValue(invoice, INVOICE_TrackingURL)) {
                        trackingIds.push(getFieldValue(invoice, INVOICE_TrackingId));
                    }
                } else if (this.recordType == 'Direct') {
                    console.log();
                    trackingIds.push(getFieldValue(invoice, INVOICE_InvoiceNumber));
                }
            })

            console.log('wiredInvoiceRecords invoiceData', JSON.stringify(this.invoiceData));
            console.log('wiredInvoiceRecords invoiceData', JSON.stringify(trackingIds));

            if (this.invoiceData && this.recordType && trackingIds) {
                this.getTrackingUrls(trackingIds);
            }
        }
        else if (error) {
            console.log('wiredInvoiceRecords error', error);
        }
        else {
            console.log('wiredInvoiceRecords no data');
        }
    }


    getTrackingUrls(trackingIds) {
        const allUpdatePromises = [];
        console.log('getTrackingUrls call ', this.recordType);
        if (this.recordType == 'Export') {
            if (trackingIds && trackingIds.length > 0) {
                this.showSpinner = true;
                getInvoiceTrackingLinksExport({
                    orderId: this.recordId,
                    trackingIds: trackingIds
                })
                    .then(result => {
                        console.log('getInvoiceTrackingLinksExport result', result);
                        const trackingData = JSON.parse(result);
                        let trackingIdWiseUrl = {};
                        trackingData.updated_trackings.forEach(data => {
                            trackingIdWiseUrl[data.tracking_number] = data.tracking_link;
                        });
                        this.invoiceData.forEach(invoice => {
                            if (trackingIdWiseUrl[invoice.trackingId]) {
                                invoice.trackingURL = trackingIdWiseUrl[invoice.trackingId];

                                const fields = {};
                                fields[INVOICE_Id.fieldApiName] = invoice.id;
                                fields[INVOICE_TrackingURL.fieldApiName] = trackingIdWiseUrl[invoice.trackingId];

                                allUpdatePromises.push(
                                    new Promise((resolve, reject) => {
                                        updateRecord({ fields })
                                            .then((result) => {
                                                resolve(result);
                                            })
                                            .catch(error => {
                                                reject(error);
                                            });
                                    })
                                );
                            }
                        });
                        console.log('getTrackingUrls invoiceData', this.invoiceData);
                    })
                    .catch(error => {
                        console.log('getInvoiceTrackingLinksExport error', error);
                    })
                    .finally(() => {
                        this.showSpinner = false;
                        if (this.invoiceId) {
                            this.trackingURL = this.invoiceData.find(inv => inv.id === this.invoiceId).trackingURL;
                        }
                        if (allUpdatePromises.length > 0) {
                            Promise.all(allUpdatePromises)
                                .then(result => {
                                    if (Array.isArray(result)) {
                                        result.forEach(res => {
                                            console.log('allUpdatePromises result', res);
                                        });
                                    }
                                    else {
                                        console.log('allUpdatePromises result', result);
                                    }
                                })
                                .catch(error => {
                                    if (Array.isArray(error)) {
                                        error.forEach(err => {
                                            console.log('allUpdatePromises error', err);
                                        });
                                    }
                                    else {
                                        console.log('allUpdatePromises error', error);
                                    }
                                });
                        }
                    });
            }
        }
        else if (this.recordType == 'Direct') {
            this.getVIMLiveTrackingLinkJS(trackingIds);
        }
    }
    getVIMLiveTrackingLinkJS(trackingIds) {
        const allUpdatePromises = [];
        console.log('getVIMLiveTrackingLinkJS ');
        getVIMLiveTrackingLink({
            customer_code: this.customerCode,
            invoice_numbers: trackingIds.toString()
        })
            .then(result => {
                console.log('getVIMLiveTrackingLink result', result);
                const trackingData = JSON.parse(result);
                let trackingIdWiseUrl = {};
                trackingData.forEach(data => {
                    trackingIdWiseUrl[data.invoice_number] = data.tracking_link;
                });
                if (trackingData.length == 1) {
                    if (trackingData[0].tracking_link != null) {
                        this.trackingURL = trackingData[0].tracking_link;
                        this.showTrackingModal = true;
                    }
                }
                this.invoiceData.forEach(invoice => {
                    if (trackingIdWiseUrl[invoice.invoiceNumber]) {
                        invoice.trackingURL = trackingIdWiseUrl[invoice.invoiceNumber];
                    }
                });
                console.log('getTrackingUrls invoiceData', this.invoiceData);
            })
            .catch(error => {
                console.log('getVIMLiveTrackingLink error', error);
            })
        // .finally(() => {
        //     this.showSpinner = false;
        //     if (this.invoiceId) {
        //         this.trackingURL = this.invoiceData.find(inv => inv.id === this.invoiceId).trackingURL;
        //     }
        //     if (allUpdatePromises.length > 0) {
        //         Promise.all(allUpdatePromises)
        //             .then(result => {
        //                 if (Array.isArray(result)) {
        //                     result.forEach(res => {
        //                         console.log('allUpdatePromises result', res);
        //                     });
        //                 }
        //                 else {
        //                     console.log('allUpdatePromises result', result);
        //                 }
        //             })
        //             .catch(error => {
        //                 if (Array.isArray(error)) {
        //                     error.forEach(err => {
        //                         console.log('allUpdatePromises error', err);
        //                     });
        //                 }
        //                 else {
        //                     console.log('allUpdatePromises error', error);
        //                 }
        //             });
        //     }
        // });
    }




    handleRowAction(event) {
        console.log('handleRowAction call ');
        const { id } = event.currentTarget.dataset;
        const inv = this.invoiceData.find(inv => inv.id === id);
        if (this.recordType == 'Export') {
            if (inv.trackingURL) {
                this.trackingURL = inv.trackingURL;
                this.showTrackingModal = true;
            }
            else if (inv.trackingId) {
                this.showToast('Error', 'No Tracking URL found for this Invoice', 'error');
            }
            else {
                this.invoiceId = id;
                this.showInvoiceModal = true;
                this.showInvoiceRecordSpinner = true;
            }
        } else {
            console.log('domestic');
            var invoiceNumber = [];
            var tracking = event.currentTarget.dataset.invoice;
            invoiceNumber.push(tracking);
            console.log('invoiceNumber ', invoiceNumber);
            console.log('invoiceNumber ', inv.trackingURL);
            if (inv.trackingURL) {
                this.trackingURL = inv.trackingURL;
                this.showTrackingModal = true;
            } else {
                this.getVIMLiveTrackingLinkJS(invoiceNumber);
            }
        }
    }

    handleInvoiceUpdateLoad(event) {
        this.showInvoiceRecordSpinner = false;
    }

    handleInvoiceUpdateSuccess(event) {
        console.log(event.detail);
        console.log(JSON.stringify(event.detail));
        this.showTrackingModal = true;
        this.showInvoiceModal = false;
    }


    handleModalClose() {
        this.showTrackingModal = false;
        this.showInvoiceModal = false;
        this.trackingURL = null;
        this.invoiceId = null;
    }





    showToast(title, message, variant, error) {
        if (error) {
            let msg = error;
            if (error.message) msg = error.message;
            else if (error.body && error.body.message) msg = error.body.message;
            message = msg;
        }

        this.dispatchEvent(
            new ShowToastEvent({
                title: title,
                message: message,
                variant: variant,
            })
        );
    }


}