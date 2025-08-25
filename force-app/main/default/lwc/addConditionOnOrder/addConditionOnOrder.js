import { LightningElement, api, track, wire } from 'lwc';
import {
    NavigationMixin
} from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

import { CurrentPageReference } from 'lightning/navigation';
import getOrderLine from '@salesforce/apex/addConditionOnOrder.getOrderLine';
import getOrderCondition from '@salesforce/apex/addConditionOnOrder.getOrderCondition';
import saveOrderCondition from '@salesforce/apex/addConditionOnOrder.saveOrderCondition';

export default class AddConditionOnOrder extends NavigationMixin(LightningElement) {
    @track showSpinner = false;

    lineItemList = [];
    @track conditionList = [];
    hasData = false;
    showCondition = false;
    showCondition
    @track conditionMap;
    @api propertyValue;  //record id
    @api listOfSteps = [];
    @api enqName;
    @api curProduct;


    connectedCallback() {
        console.log('recordId', this.propertyValue);
        getOrderLine({
            qId: this.propertyValue
        }).then(result => {
            if (result) {
                this.hasData = true;
                this.lineItemList = result;
                console.log('lineItemList', this.lineItemList);
                //this.enqName=this.lineItemList[0].Order.Name;
            }
        })
    }

    addCondition(event) {
        console.log('recordId' + event.target.dataset.clid);
        console.log('recordId', event.target.dataset.index);
        this.curProduct = this.lineItemList[event.target.dataset.index];
        console.log('curProduct', this.curProduct);
        const conMap = new Map();
        getOrderCondition({
            qId: this.propertyValue,
            rId: event.target.dataset.id

        }).then(result => {
            if (result) {

                this.conditionList = result;
                this.showCondition = true;
                console.log('lineItemList', JSON.stringify(this.conditionList));
                for (let i = 0; i < this.conditionList.length; i++) {
                    conMap.set(this.conditionList[i].Step_No__c, this.conditionList[i]);
                    this.listOfSteps.push(this.conditionList[i].Step_No__c);

                }
                this.conditionMap = conMap;
            }
        })

    }

    doCalculation(event) {
        console.log('event', event.target.value);
        ///console.log('data set',event.target.dataset);
        //console.log('index',event.target.dataset.index);
        var curRec = this.conditionList[event.target.dataset.index];
        curRec.Input__c = parseFloat(event.target.value);
        var inputVal = parseFloat(event.target.value);
        console.log('inputval', isNaN(inputVal));
        if (isNaN(inputVal)) {
            curRec.Input__c = 0;
            inputVal = 0;
        }
        else {
            curRec.Input__c = inputVal;
        }
        console.log('this.conditionMap', this.conditionMap);
        if (curRec.From_Step_No__c == curRec.To_Step_No__c) {
            var recForCal = this.conditionMap.get(curRec.From_Step_No__c);
            console.log('recForCal', recForCal);
            var docAmount;
            if (curRec.Calculation_Type__c == 'Quantity') {
                docAmount = recForCal.Document_Amount__c * parseFloat(inputVal);
            }

            if (curRec.Calculation_Type__c == 'Percentage') {
                docAmount = (recForCal.Document_Amount__c * parseFloat(inputVal)) / 100;
            }

            if (curRec.Calculation_Type__c == 'Fixed') {
                docAmount = parseFloat(inputVal);
            }
            curRec.Document_Amount__c = docAmount;
            curRec.Amount__c = ((docAmount) / curRec.Exchange_Rate__c).toFixed(2);

            this.updateValuesForAllRecord();
        }


    }
    updateValuesForAllRecord() {
        for (let i = 0; i < this.conditionList.length; i++) {
            var curRec = this.conditionList[i];
            var tempAmount = 0;
            if (curRec.Is_SubTotal_Column__c) {


                for (const step of this.listOfSteps) {

                    if (step >= curRec.From_Step_No__c && step <= curRec.To_Step_No__c) {
                        console.log('this.conditionList[i].PlusMinus__c', this.conditionList[i].PlusMinus__c);
                        if (this.conditionMap.get(step).PlusMinus__c == 1)
                            tempAmount = tempAmount + this.conditionMap.get(step).Document_Amount__c;
                        else
                            tempAmount = tempAmount - this.conditionMap.get(step).Document_Amount__c;


                    }

                }
                curRec.Document_Amount__c = tempAmount;
                curRec.Amount__c = ((tempAmount) / this.conditionList[i].Exchange_Rate__c).toFixed(2);


            }

        }

    }

    saveData(event) {
        this.showSpinner = true;
        console.log('savedata', JSON.stringify(this.conditionList));
        saveOrderCondition({
            enqData: JSON.stringify(this.conditionList)
        }).then(result => {
            if (result) {
                var res = JSON.parse(result);
                console.log('res', res);
                if (res.status) {
                    console.log('result', result);
                    this.showCondition = false;
                    this.showSpinner = false;
                    this.conditionList = [];
                    this.listOfSteps = [];
                    this.conditionMap == [];
                    this.showToast('Success', res.msg);
                }
                else {
                    this.showSpinner = false;
                    this.showToast('Error', res.msg);
                }


            }
            else {
                this.showCondition = false;
                this.showSpinner = false;
                this.showToast('Error', 'Something Went Wrong');
            }
        })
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

    cancel(event) {
        this.showCondition = false;
        this.conditionList = [];
        this.listOfSteps = [];
        this.conditionMap == [];
    }
    goToEnquiry(event) {
        this.navigateToRecordPage();
    }
    navigateToRecordPage() {
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: this.propertyValue,
                objectApiName: 'Order',
                actionName: 'view'
            }
        });
    }
}