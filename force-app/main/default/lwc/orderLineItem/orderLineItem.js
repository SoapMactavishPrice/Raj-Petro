import { LightningElement, api, track, wire } from 'lwc';
import { CurrentPageReference } from 'lightning/navigation';
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { NavigationMixin } from "lightning/navigation";
import { getRecord, getFieldValue } from "lightning/uiRecordApi";
import { getObjectInfo } from "lightning/uiObjectInfoApi";

import getOrderDetails from '@salesforce/apex/NewEnquiryController.getOrderDetails';







export default class orderLineItem extends NavigationMixin(LightningElement) {
    @api recordId;
    @track noData=true;
    @track recordTypeId = '';
    columns = [{
        label: 'Item Master',
        fieldName: 'Display_Name__c',
        type: 'text',
        sortable: false,
        wrapText: true,
        initialWidth: 400
    },
    {
        label: 'Quantity',
        fieldName: 'Quantity',
        type: 'text',
        sortable: false,
        wrapText: true,
        initialWidth: 150

    },
    {
        label: 'Unit Price',
        fieldName: 'UnitPrice',
        type: 'text',
        sortable: false,
        wrapText: true,
        initialWidth: 150
    },
    {
        label: 'Total Value',
        fieldName: 'TotalPrice',
        type: 'text',
        sortable: false,
        wrapText: true,
        initialWidth: 150
    }
    ]

    connectedCallback() {
        this.handleGetOrderDetails();
        console.log('OUTPUT : ',this.recordId);
    }
    data = [];

    handleGetOrderDetails() {
        getOrderDetails({
                recID: this.recordId
            // recID: '801F4000001YgsEIAS'
        }).then((result) => {
            console.log('DATA:::>> ', result);
            // let OrderData = JSON.parse(result);
            if (result) {
                this.allSelectedRows = [];
                this.data =result;
                if(result.length>0){
                    this.noData=false;
                }
                // console.log('this.data', this.data);
                // this.DisplayName = OrderData.AccountName;
                // console.log('asncustomerName', this.DisplayName);
                // this.Quantity = OrderData.Quantity;
                // console.log('currencyIsoCode', OrderData.Quantity);
                // this.UnitPrice = OrderData.UnitPrice;
                // this.TotalPrice = OrderData.TotalPrice;
            }
        })
    }



}