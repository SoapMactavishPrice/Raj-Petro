import { LightningElement, track, api, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { CurrentPageReference } from 'lightning/navigation';

import { getPicklistValues } from 'lightning/uiObjectInfoApi';
import { getObjectInfo } from 'lightning/uiObjectInfoApi';
import OBJECT_OrderItem from '@salesforce/schema/OrderItem';
import OBJECT_Order from '@salesforce/schema/Order';
import FIELD_Planning_Delay_Reason from '@salesforce/schema/OrderItem.Planning_Delay_Reason__c';
import FIELD_Status from '@salesforce/schema/Order.Status';
import getSOData from '@salesforce/apex/Snop.getSOData';
import getSOLineItem from '@salesforce/apex/Snop.getSOLineItem';
import getSOLineItems from '@salesforce/apex/Snop.getSOLineItems';
import getSearchSOData from '@salesforce/apex/Snop.getSearchSOData';
// import getSchedulingLineItem from '@salesforce/apex/Snop.getSchedulingLineItem';
import saveline from '@salesforce/apex/Snop.saveline';
import getPicklistFieldValues from '@salesforce/apex/NewEnquiryController.GetPicklistFieldValues';
import getShipToAccount from "@salesforce/apex/NewEnquiryController.getShipToAccount";
import FORM_FACTOR from '@salesforce/client/formFactor';

export default class Snop extends NavigationMixin(LightningElement) {

    processing = true;
    noData = false;

    @api rId;
    @api fromPage;
    @track recordList = null;
    @track isDialogVisible = false;
    @track txtBarcode = '';
    @track flag_no_of_pallete = false;
    @track hasRendered = true
    @track delayreasonOption = [];
    @track soStatus = [];
    @track toggleClick = 2;

    @wire(CurrentPageReference)
    setCurrentPageReference(currentPageReference) {
        /* this.currentPageReference = currentPageReference;
        if (this.currentPageReference) {
            this.rId = this.currentPageReference.state.c__rId;
            this.fromPage = this.currentPageReference.state.c__fromPage;
        } */
    }

    @wire(getObjectInfo, { objectApiName: OBJECT_OrderItem })
    obj_Orderitem;


    @wire(getPicklistValues, { recordTypeId: '$obj_Orderitem.data.defaultRecordTypeId', fieldApiName: FIELD_Planning_Delay_Reason })
    wiredData({ error, data }) {
        if (data) {
            this.delayreasonOption = data.values.map(objPL => {
                return {
                    label: `${objPL.label}`,
                    value: `${objPL.value}`
                };
            });
            console.log('delayreasonOption' + JSON.stringify(this.delayreasonOption));
        } else if (error) {
            console.error(JSON.stringify(error));
        }
    }

    @wire(getObjectInfo, { objectApiName: OBJECT_Order })
    obj_Order;
    @wire(getPicklistValues, { recordTypeId: '$obj_Order.data.defaultRecordTypeId', fieldApiName: FIELD_Status })
    wiredData({ error, data }) {
        if (data) {
            this.soStatus = [{ label: 'None', value: '' }, ...data.values.map(objPL => {
                return {
                    label: `${objPL.label}`,
                    value: `${objPL.value}`
                };
            })];
            console.log('soStatus' + JSON.stringify(this.soStatus));
        } else if (error) {
            console.error(JSON.stringify(error));
        }
    }

    get pageVisible1() {
        return true;
    }

    f_msg_error(p_tittle, p_msg) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: p_tittle,
                message: p_msg,
                variant: 'error'
            })
        );
    }
    f_msg_success(p_tittle, p_msg) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: p_tittle,
                message: p_msg,
                variant: 'success'
            })
        );
    }

    connectedCallback() {
        setTimeout(() => {
            console.log('connected callback rId -> ' + this.rId);
        }, 3000);

        this.f_getSOData();
        this.fetchPicklistFields('Order', 'SBU1__c');
        this.fetchPicklistFields('Order', 'Sales_District__c');
        this.fetchPicklistFields('Order', 'BillingStateCode');
        this.fetchPicklistFields('Product2', 'Material_Group_3__c');
        this.getShipToAccount();
        console.log('this.FORM_FACTOR', FORM_FACTOR);
        // this.mobileData();
    }
    // mobileData() {
    //     if (FORM_FACTOR == 'Small') {
    //         console.log('before');
    //         this.template.querySelector('.slds-line-height_reset').classList.add('mobiledata');
    //         console.log('after');
    //     }
    // }
    // renderedCallback() {
    //     setTimeout(() => {
    //         if (FORM_FACTOR == 'Small') {
    //             console.log('before1');
    //             const elements = this.template.querySelectorAll('.slds-line-height_reset');
    //             elements.forEach(element => {
    //                 element.classList.add('mobiledata');
    //             });
    //             console.log('after1');
    //         }
    //     }, 7000);
    // }


    handleClick() {
        const filterSection = this.template.querySelector('.filter-section');
        if (filterSection) {
            const inputFields = this.template.querySelectorAll('lightning-input-field');
            if (inputFields) {
                inputFields.forEach(element => {
                    if (filterSection.contains(element)) {
                        console.log('contains input-field');
                        element.reset();
                        element.value = '';
                    }
                })
            }

            const inputs = filterSection.querySelectorAll('lightning-input');
            if (inputs) {
                inputs.forEach(element => {
                    element.value = '';
                })
            }

            const lookupComponents = filterSection.querySelectorAll('c-lookup-component');
            if (lookupComponents) {
                lookupComponents.forEach(element => {
                    element.reset();
                })
            }

            const searchableComboboxes = filterSection.querySelectorAll('c-searchable-combobox');
            if (searchableComboboxes) {
                searchableComboboxes.forEach(element => {
                    element.reset();
                })
            }
        }

        this.sbuFilter = '';
        this.distributionChannelFilter = '';
        this.divisionFilter = '';
        this.dispatchLocationCodeFilter = '';
        this.soStatusFilter = '';
        this.salesOrderNoFilter = '';
        this.soDateFilter = '';
        this.executiveFilter = '';
        this.customerCodeFilter = '';
        this.shipToPartyCodeFilter = '';
        this.regionFilter = '';
        this.cityFilter = '';
        this.materialGroup3Filter = '';
        this.skuCodeFilter = '';
        this.scheduleDateFilter = '';
        this.orderClearanceDateFilter = '';
        this.inspectionOrderFilter = '';
        this.vehicleTypeFilter = '';
        this.customerExpectedDateFilter = '';

        this.f_getSOData();
    }

    @track ShipToaccountOptions = ''
    getShipToAccount() {
        this.showSpinner = true;

        getShipToAccount({
            salesOrg: '',
            distribChannel: '',
            division: ''
        }).then((data) => {
            this.ShipToaccountOptions = JSON.parse(data);
            this.showSpinner = false;
        }).catch((error) => {
            console.log("Error 4");
        })
    }



    @track SBUPicklistValues = '';
    @track REGPicklistValues = '';
    @track STATEPicklistValues = '';
    @track MaterialPicklistValues = '';
    fetchPicklistFields(objectApiName, fieldApiName) {
        getPicklistFieldValues({
            objectName: objectApiName,
            fieldName: fieldApiName,
        })
            .then((result) => {
                // console.log('fetchPicklistFields', result);
                if (fieldApiName == 'SBU1__c') {
                    this.SBUPicklistValues = [
                        {
                            "label": "--None--",
                            "value": ""
                        },
                        ...result
                    ];
                }


                if (fieldApiName == 'Sales_District__c') {
                    this.REGPicklistValues = [
                        {
                            "label": "--None--",
                            "value": ""
                        },
                        ...result
                    ];
                }

                if (fieldApiName == 'BillingStateCode') {
                    this.STATEPicklistValues = [
                        {
                            "label": "--None--",
                            "value": ""
                        },
                        ...result
                    ];
                }

                if (fieldApiName == 'Material_Group_3__c') {
                    this.MaterialPicklistValues = [
                        {
                            "label": "--None--",
                            "value": ""
                        },
                        ...result
                    ];
                }
            })
            .catch((error) => {
                console.error(error);
            });
    }

    handleSBUChange(event) {
        this.sbuFilter = event.detail.Label;
        // console.log('this.sbuFilter', this.sbuFilter);
        // console.log('this.sbuFilter', event.detail.label);

    }
    handleDCChange(event) {
        // console.log('event.detail.selectedRecordId ',event.detail.selectedRecordId);
        this.distributionChannelFilter = event.detail.selectedRecordId;
    }
    handleREGChange(event) {
        this.regionFilter = event.detail.value;
    }
    handleDIVChange(event) {
        this.divisionFilter = event.detail.selectedRecordId;
        // console.log(' this.divisionFilter ', this.divisionFilter);
    }
    handleSTATEChange(event) {
        this.stateFilter = event.detail.value;
    }

    handlePlantSelection(event) {
        console.log('event.detail.selectedRecordId ', event.detail.selectedRecordId);
        this.dispatchLocationCodeFilter = event.detail.selectedRecordId;
    }
    handleOrderSelection(event) {
        this.salesOrderNoFilter = event.detail.selectedRecordId;
    }
    handleStatus(event) {
        this.soStatusFilter = event.detail.value;
    }
    handleCustomerSelection(event) {
        this.customerCodeFilter = event.detail.selectedRecordId;
        console.log('customerCodeFilter', this.customerCodeFilter);
    }
    handleMAT3Change(event) {
        this.materialGroup3Filter = event.detail.value;
        console.log('this.materialGroup3Filter', this.materialGroup3Filter);
        console.log('material', event.detail.Label);
    }
    handleProductSelection(event) {
        this.skuCodeFilter = event.detail.selectedRecordId;
    }

    handleVehicalType(event) {
        this.vehicleTypeFilter = event.detail.value;
    }

    handleSODate(event) {
        this.soDateFilter = event.detail.value;
    }

    handleSalesExecutive(event) {
        this.executiveFilter = event.detail.value;
    }

    handleCityChange(event) {
        this.cityFilter = event.detail.value;
    }

    handleScheduleDate(event) {
        this.scheduleDateFilter = event.detail.value;
        console.log('schedule Date', this.scheduleDateFilter);
    }
    handleClearanceDate(event) {
        this.orderClearanceDateFilter = event.detail.value;
    }

    handleDelDate(event) {
        this.customerExpectedDateFilter = event.detail.value;
    }

    handleInspectionChange(event) {
        this.inspectionOrderFilter = event.detail.checked;
    }

    @track ShipToaccountOptions = [];

    handleShipToAccountChange(event) {
        this.shipToPartyCodeFilter = event.detail.value;
    }


    handleEvent(messageFromEvt) {
        // window.console.log('event handled ',messageFromEvt);
        console.log(' messageFromEvt.rId', messageFromEvt.rId);
        this.rId = messageFromEvt.rId;
        this.f_getWOid();
    }


    openStockInventoryPage() {
        const vfPageUrl = '/apex/StockInventoryB2B';
        window.location.href = vfPageUrl;
    }


    f_getSOData() {
        console.log('f_getData -> ' + this.rId);
        this.noData = false;
        this.processing = true;

        getSOData({ woid: this.rId })
            .then((result) => {

                //this.setDelay();

                console.log('woid-->> ', JSON.stringify(result));
                if (result) {
                    this.recordList = JSON.parse(JSON.stringify(result));
                    console.log('length', this.recordList.length);
                    this.recordList.forEach((element) => {
                        element['edit_record'] = false;
                        if (element.Order_Header_Text__r != null) {
                            element['internal_remark'] = element.Order_Header_Text__r[0].Text_Description__c;
                        } else {
                            element['internal_remark'] = '';
                        }
                    });

                    /* let recs = [];
                    for (let i = 0; i < result.length; i++) {
                        let opp = {};
                        opp = Object.assign(opp, result[i]);
                        opp.Pick_Loose_Quantity__c = '';
                        opp.Loose_Gross_Weight__c = '';
                        opp.Loose_Net_Weight__c = '';
                        recs.push(opp);
                        console.log('recs ', recs);
                    }
                    this.recordList = recs; */
                    if (this.recordList.length > 0) {
                        // this.searchButton();
                        this.f_getSOLineItem();
                        // this.getSchLineItem();


                        /* if (this.recordList[0].Work_Order_Line_Item__r.hasOwnProperty('Stock_Transfer_Line_Items__c') 
                            &&  this.recordList[0].Work_Order_Line_Item__r.Stock_Transfer_Line_Items__c != null) {
                            this.flag_no_of_pallete = true;
                        } */
                    }
                    // console.log("recordList--->", JSON.stringify(this.recordList));
                    // console.log("recordList-->", JSON.stringify(this.recordList.length));
                } else {
                    new ShowToastEvent({ title: 'No Records', message: 'No Records', variant: 'info' });
                }
            })
            .catch(error => {
                this.setDelay();
                this.f_msg_error('Error', error);
            });

    }
    getSearchSODataJS(filterValue) {
        this.processing = true;
        getSearchSOData({
            pData: JSON.stringify(this.allClients),
            filters: JSON.stringify(filterValue)
        })
            .then((result) => {
                //this.setDelay();
                console.log('woid :  ', JSON.stringify(result));
                if (result) {
                    this.recordList = JSON.parse(JSON.stringify(result));
                    this.recordList.forEach((element) => {
                        element['edit_record'] = false;
                        if (element.Order_Header_Text__r != null) {
                            element['internal_remark'] = element.Order_Header_Text__r[0].Text_Description__c;
                        } else {
                            element['internal_remark'] = '';
                        }
                    });

                    if (this.recordList.length > 0) {
                        this.f_getSOLineItem();
                    }
                    else {
                        this.processing = false;
                        this.noData = true;




                    }
                    // console.log("recordList->", JSON.stringify(this.recordList));
                    // console.log("recordList-->", JSON.stringify(this.recordList.length));
                } else {
                    new ShowToastEvent({ title: 'No Records', message: 'No Records', variant: 'info' });

                }

            })
            .catch(error => {
                this.setDelay();
                this.f_msg_error('Error', error);
            });
    }

    f_getSOLineItem() {
        this.processing = true;
        getSOLineItem({ pdata: JSON.stringify(this.recordList) }).then(data => {
            this.setDelay();
            console.log("f_getSOLineItem data-->", JSON.stringify(data));
            if (data) {
                let v_linelist = JSON.parse(JSON.stringify(data));
                v_linelist.forEach((ele, i) => {
                    ele['Name'] = ele.Product2.Name + ' (' + ele.Product2.ProductCode + ')';
                });

                this.recordList.forEach((ele, i) => {
                    let filteredArray = v_linelist.filter(function (item) {
                        return item.OrderId == ele.Id;
                    });
                    ele.item_list = filteredArray;
                    // ele.item_list.Product2.Name = `SKU CODE & NAME : ${ele.item_list.Product2.Name}`;
                    ele.styleHistory = "display:none";
                    // ele.styleHistory = "";
                    if (ele.item_list.length == 0) {
                        ele.flagHistory = false;
                    } else {
                        ele.flagHistory = true;
                    }


                    //console.log("ele.item_list-->", JSON.stringify(ele.item_list));
                });
                this.totalRecords = this.recordList.length;
                if (this.recordList.length) {
                    this.noData = false;
                }
                console.log('length2', this.totalRecords);
                this.allClients = this.recordList;
                this.allFilteredClients = this.recordList;
                setTimeout(() => {
                    this.template.querySelector('c-common-pagination').handlePagination(this.allFilteredClients);
                    this.template.querySelector('c-common-pagination').validatePagination();
                }, 1000);
                // console.log("recordList data-->", JSON.stringify(this.recordList));
                this.processing = false;
            }
        })
            .catch(error => {
                this.setDelay();
                this.f_msg_error('Error', error);
            });
    }
    //  rohit
    // getSchLineItem() {
    //     getSchedulingLineItem({ schdata: JSON.stringify(this.recordList) }).then(data => {
    //         this.setDelay();
    //         console.log("getSchLineItem data-->", JSON.stringify(data));
    //         if (data) {
    //             let v_linelist = JSON.parse(JSON.stringify(data));
    //             /* v_linelist.forEach((ele, i) => {
    //                 ele['CreatedDate'] = ele.CreatedDate.substr(0, 10).split("-").reverse().join("-");
    //             }); */

    //             // this.recordList.forEach((ele, i) => {
    //             //     let filteredArray = v_linelist.filter(function (item) {
    //             //         return item.OrderId == ele.Id;
    //             //     });
    //             //     ele.item_list = filteredArray;
    //             //     ele.styleHistory = "display:none";
    //             //     // ele.styleHistory = "";
    //             //     if (ele.item_list.length == 0) {
    //             //         ele.flagHistory = false;
    //             //     } else {
    //             //         ele.flagHistory = true;
    //             //     }

    //             // });
    //             console.log("recordList data-->", JSON.stringify(this.recordList));
    //         }
    //     })
    //         .catch(error => {
    //             this.setDelay();
    //             this.f_msg_error('Error', error);
    //         });
    // }
    // 

    saveline(event) {
        // console.log('get json---', JSON.stringify(this.recordList));
        let v_data = [];

        v_data = this.recordList.filter(function (element) {
            return element.edit_record == true;
        });

        this.recordList.forEach(e => {
            let t_data = e.item_list.filter(function (ele) {
                return ele.edit_record == true;
            });
            if (t_data.length > 0) {
                v_data = v_data.concat(t_data);
            }
        });

        if (v_data.length == 0) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Updating record',
                    message: 'No Record have updated',
                    variant: 'error'
                })
            );
            return false;
        }

        this.processing = true;

        saveline({ lineItem: JSON.stringify(v_data) })
            .then((result) => {
                console.log('result : ', JSON.stringify(result));
                this.setDelay();

                let vData = JSON.parse(result);

                if (!vData.status) {
                    this.f_msg_error('Error', vData.msg);
                }
                else {
                    this.f_msg_success('Success', vData.msg);
                    //this.isDialogVisible=true;
                }
            })
            .catch(error => {
                this.setDelay();
                this.f_msg_error('Error', error);
            });
    }


    f_getWOid() {
        console.log('f_getWOid -> ' + this.rId);
        this.processing = true;

        getWOid({ woid: this.rId })
            .then((result) => {

                this.setDelay();

                console.log('woid :  ', JSON.stringify(result));
                if (result) {
                    this.recordList = JSON.parse(JSON.stringify(result));
                    this.recordList.forEach((element) => {
                        element['customQuantity'] = null;
                        element['No_of_Pallete'] = null;
                    });

                    /* let recs = [];
                    for (let i = 0; i < result.length; i++) {
                        let opp = {};
                        opp = Object.assign(opp, result[i]);
                        opp.Pick_Loose_Quantity__c = '';
                        opp.Loose_Gross_Weight__c = '';
                        opp.Loose_Net_Weight__c = '';
                        recs.push(opp);
                        console.log('recs ', recs);
                    }
                    this.recordList = recs; */
                    if (this.recordList.length > 0) {
                        this.f_get_Pick_Line_Item();

                        if (this.recordList[0].Work_Order_Line_Item__r.hasOwnProperty('Stock_Transfer_Line_Items__c')
                            && this.recordList[0].Work_Order_Line_Item__r.Stock_Transfer_Line_Items__c != null) {
                            this.flag_no_of_pallete = true;
                        }
                    }
                    // console.log("recordList---->", JSON.stringify(this.recordList));
                } else {
                    new ShowToastEvent({ title: 'No Records', message: 'No Records', variant: 'info' });
                }
            })
            .catch(error => {
                this.setDelay();
                this.f_msg_error('Error', error);
            });

    }

    f_dok_save(event) {
        if (event.detail !== 1) {
            if (event.detail.status === 'confirm') {
                this.f_getWOid();
            }
            else if (event.detail.status === 'cancel') {
            }
        }
        console.log('f_dok_save');
        console.log('Event firing');

        let message = {
            "rId": this.rId
        }
        console.log('Event Fired ');

        this.isDialogVisible = false;
    }

    handleQtyChange(event) {
        this.recordList[event.target.dataset.index].customQuantity = event.currentTarget.value;
    }

    handle_No_of_Pallete(event) {
        this.recordList[event.target.dataset.index].No_of_Pallete = event.currentTarget.value;
    }

    handleCustomControlChange(event) {
        var inputFieldValue = event.detail.value;
        var inputFieldName = event.target.name;
        var inputFieldNameRecordEdit = event.currentTarget.dataset.fieldname;

        console.log('inputFieldValue', inputFieldValue);
        console.log('inputFieldName', inputFieldName);
        console.log('inputFieldNameRecordEdit', inputFieldNameRecordEdit);

        if (inputFieldName == 'Planning_Ready_by_Date__c') {
            //this.recordList[this.getIndex(event.currentTarget.dataset.id)].Planning_Ready_by_Date__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Planning_Ready_by_Date__c = inputFieldValue;
        }
        /* if (inputFieldName == 'Planning_Delay_Reason__c') {
            // this.recordList[this.getIndex(event.currentTarget.dataset.id)].Planning_Delay_Reason__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Planning_Delay_Reason__c = inputFieldValue;
        } */
        if (inputFieldName == 'Planning_Dispatch_Remark__c') {
            // this.recordList[this.getIndex(event.currentTarget.dataset.id)].Planning_Dispatch_Remark__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Planning_Dispatch_Remark__c = inputFieldValue;
        }
        if (inputFieldName == 'Planning_Remark__c') {
            // this.recordList[this.getIndex(event.currentTarget.dataset.id)].Planning_Remark__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Planning_Remark__c = inputFieldValue;
        }
        if (inputFieldName == 'Logistics_Vehicle_Placement_Date__c') {
            // this.recordList[this.getIndex(event.currentTarget.dataset.id)].Logistics_Vehicle_Placement_Date__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Logistics_Vehicle_Placement_Date__c = inputFieldValue;
        }
        if (inputFieldName == 'Logistics_Vehicle_Delay_Reason__c') {
            // this.recordList[this.getIndex(event.currentTarget.dataset.id)].Logistics_Vehicle_Delay_Reason__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Logistics_Vehicle_Delay_Reason__c = inputFieldValue;
        }
        if (inputFieldName == 'Logistics_Remark__c') {
            // this.recordList[this.getIndex(event.currentTarget.dataset.id)].Logistics_Remark__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Logistics_Remark__c = inputFieldValue;
        }
        if (inputFieldNameRecordEdit == 'Planning_RM_Confirmation__c') {
            // this.recordList[this.getIndex(event.currentTarget.dataset.id)].Logistics_Remark__c = inputFieldValue;
            this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Planning_RM_Confirmation__c = inputFieldValue;
            console.log('recordList', this.recordList);
        }
        // this.recordList[this.getIndex(event.currentTarget.dataset.id)].edit_record = true;
        this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].edit_record = true;
    }

    handleChange(event) {
        // this.recordList[event.target.dataset.index].Planning_Delay_Reason__c =  event.currentTarget.value;
        // this.recordList[event.target.dataset.index].edit_record =  true;

        this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].Planning_Delay_Reason__c = inputFieldValue;
        this.recordList[event.target.dataset.index].item_list[event.target.dataset.yindex].edit_record = true;
    }

    /**
     * get position of matched record
     */
    getIndex(param) {
        const filterIndex = this.recordList.findIndex((element, index) => {
            if (element.Id === param) {
                return true;
            }
        })
        return filterIndex;
    }

    saveline1(event) {
        console.log('get json---', JSON.stringify(this.recordList));
        let v_data = [];

        v_data = this.recordList.filter(function (element) {
            return parseInt(element.customQuantity) > 0;
        });

        if (v_data.length == 0) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Updating record',
                    message: 'Enter Pick Quantity',
                    variant: 'error'
                })
            );
            return false;
        }

        let v_flag = true;
        v_data.forEach((e, i) => {
            if (e.Pending_Pick_Quantity__c < e.customQuantity) {
                v_flag = false;
            }
        });

        if (!v_flag) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error Updating record',
                    message: 'Cannot enter more than Pending Quantity',
                    variant: 'error'
                })
            );
            return false;
        }

        this.processing = true;

        savePickLineDetails({ wolineItem: JSON.stringify(v_data) })
            .then((result) => {
                console.log('result : ', JSON.stringify(result));
                this.setDelay();

                let vData = JSON.parse(result);

                if (!vData.status) {
                    this.f_msg_error('Error', vData.msg);
                }
                else {
                    this.f_msg_success('Success', vData.msg);
                    this.isDialogVisible = true;
                }
            })
            .catch(error => {
                this.setDelay();
                this.f_msg_error('Error', error);
            });
    }

    f_get_Pick_Line_Item() {
        getPickLineItem({ pdata: JSON.stringify(this.recordList) }).then(data => {
            console.log("f_get_Pick_Line_Item data-->", JSON.stringify(data));
            if (data) {
                let v_linelist = JSON.parse(JSON.stringify(data));
                v_linelist.forEach((ele, i) => {
                    ele['CreatedDate'] = ele.CreatedDate.substr(0, 10).split("-").reverse().join("-");
                    /*  if (!ele.hasOwnProperty('Aisle__r')) {
                         ele.Aisle__r = {"Name":"","Id":""};
                     }
                     if (!ele.hasOwnProperty('Rack__r')) {
                         ele.Rack__r = {"Name":"","Id":""};
                     }
                     if (!ele.hasOwnProperty('Pallete__r')) {
                         ele.Pallete__r = {"Name":"","Id":""};
                     } */
                });

                this.recordList.forEach((ele, i) => {
                    let filteredArray = v_linelist.filter(function (item) {
                        item['stylePickDelete'] = true;
                        if (item.Quantity__c > 0) {
                            item['stylePickDelete'] = false;
                        }
                        return item.Work_Order_Pick_Line_Item__c == ele.Id;
                    });
                    ele.item_list = filteredArray;


                    ele.styleHistory = "display:none";
                    if (ele.item_list.length == 0) {
                        ele.flagHistory = false;
                    } else {
                        ele.flagHistory = true;
                    }

                    console.log("ele.item_list-->", JSON.stringify(ele.item_list));
                });
                console.log("recordList data-->", JSON.stringify(this.recordList));

                //resolve();
            }
        })
            .catch(error => {
                this.setDelay();
                this.f_msg_error('Error', error);
            });
    }

    f_delete_Work_Order_Pick_Item(event) {

        this.processing = true;

        let v_id = event.target.dataset.id;
        deleteWorkOrderPickItem({ pid: v_id })
            .then((result) => {

                this.setDelay();

                console.log('result---', result);

                this.isDialogVisible = true;
            })
    }

    f_flag_showhide(event) {
        console.log('Input index->', event.target.dataset.index);
        console.log("recordList>", JSON.parse(JSON.stringify(this.recordList)));

        if (this.recordList[event.target.dataset.index].styleHistory == "display:none") {
            this.recordList[event.target.dataset.index].styleHistory = "";
        }
        else {
            this.recordList[event.target.dataset.index].styleHistory = "display:none";
        }
    }
    f_flag_styleShowHide(event) {
        console.log('Input index->', event.target.dataset.index);
        console.log("recordList-->", JSON.parse(JSON.stringify(this.recordList)));
        console.log('log--->', this.recordList[event.target.dataset.index].styleShowHide);

        if (this.recordList[event.target.dataset.index].styleShowHide == "display:none") {
            console.log('log2--->', this.recordList[event.target.dataset.index].styleShowHide);
            this.recordList[event.target.dataset.index].styleShowHide = "";
        }
        else {
            this.recordList[event.target.dataset.index].styleShowHide = "display:none";
            console.log('log3--->', this.recordList[event.target.dataset.index].styleShowHide);

        }
    }


    handleCancel(event) {
        /* this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: this.rId,
                // objectApiName: 'Warehouse__c',
                actionName: 'view'
            },
        }); */

        this[NavigationMixin.Navigate]({
            type: 'standard__navItemPage',
            attributes: {
                apiName: this.fromPage
            },
            state: {
                c__rId: event.currentTarget.dataset.clid,
                // c__refsObjectName: '',
            }
        });
    }

    handleScanBarcode(event) {
        this.txtBarcode = event.currentTarget.value;
    }

    handleKeypressBarcode(component, event, helper) {
        let vFlag = false;
        let vFlag1 = false;
        let vFlag2 = false;

        if (component.which == 13) {
            this.recordList.forEach((e, i) => {
                e.styleItem = "";

                /* if(e.Work_Order_Line_Item__r.GRN_Line_Item__c.toUpperCase() == this.txtBarcode.toUpperCase() && !vFlag) { */
                if ((e.SKU_Code__c.toUpperCase() == this.txtBarcode.toUpperCase()
                    || e.SKU_Code__r.Name.toUpperCase() == this.txtBarcode.toUpperCase()) && !vFlag) {
                    vFlag1 = true;
                    e.styleItem = "background-color: #f4a1a1;";

                    if (e.Pending_Pick_Quantity__c > 0 && e.Pending_Pick_Quantity__c > e.customQuantity) {
                        //e.customQuantity = (e.customQuantity * 1) + 1;
                        e.customQuantity = (e.Pending_Pick_Quantity__c * 1);
                        vFlag2 = true;
                        vFlag = true;
                        e.styleItem = "background-color: lightgreen;";
                    }
                }
            })
            this.txtBarcode = "";

            if (!vFlag1) {
                this.f_msg_error('Error', 'Item Not Found');
                return false;
            }

            if (!vFlag2) {
                this.f_msg_error('Error', 'Item Found But Quantity are Over Flow');
                return false;
            }
        }
    }

    setDelay() {
        let timer = window.setTimeout(() => {
            this.processing = false;
            window.clearTimeout(timer);
        }, 300);
    }
    /*----------------------------------------For Paginaction------------------------------*/

    /**
     * description this event is calling from pagniation component 
     * @param {*} event 
     */
    handlePaginationEvent(event) {
        // console.log('handlePaginationEvent ', JSON.stringify(event.detail));
        this.recordList = event.detail.dataToDisplay;
        // console.log('handlePaginationEvent ', JSON.stringify(this.recordList.length));
    }


    /**
     * Purpose of this method is to show asending & descending ASN list 
     */
    handleSort() {
        this.template.querySelector('c-common-pagination').handleSort(this.recordList);
    }

    /**
     * Purpose of this method is to filter records base on user input in search box.
     * @param {*} event 
     */
    handleFilter(event) {
        this.allFilteredClients = event.detail.allFilteredClients;
    }


    // 
    onHandleFilterChange(event) {
        let fieldValue = event.target.value;
        let fieldName = event.currentTarget.dataset.fieldname;

        console.log('fieldValue-->', fieldValue);
        console.log('fieldName-->', fieldName);


        // if (fieldName == 'customersname') {
        //     this.allCustomersFilterQuery = fieldValue;
        // }
        // if (fieldName == 'propertyname') {
        //     this.allPropertyFilterQuery = fieldValue;
        // }
        // if (fieldName == 'unitcode') {
        //     this.allUnitcodeFilterQuery = fieldValue;
        // }
        // if (fieldName == 'commissionstatus') {
        //     this.allCommissonstatusFilterQuery = fieldValue;
        // }
    }
    searchButton() {
        console.log('click', JSON.stringify(this.allClients.length))
        var filterValue = {
            SBU1__c: this.sbuFilter,
            Distribution_Channel__c: this.distributionChannelFilter,
            Division__c: this.divisionFilter,
            Plant_Code__c: this.dispatchLocationCodeFilter,
            // dispatchLocationName: this.dispatchLocationNameFilter,
            soStatus: this.soStatusFilter,
            Id: this.salesOrderNoFilter,
            EffectiveDate: this.soDateFilter,
            Sales_Executive__c: this.executiveFilter,
            AccountId: this.customerCodeFilter,
            Ship_to_Party__c: this.shipToPartyCodeFilter,
            // shipToPartyName: this.shipToPartyNameFilter,
            Sales_District__c: this.regionFilter,
            // state: this.stateFilter,
            City__c: this.cityFilter,
            Material_Group_3__c: this.materialGroup3Filter,
            // materialFrieghtGroup: this.materialFrieghtGroupFilter,
            Product2Id: this.skuCodeFilter,
            // skuName: this.skuNameFilter,
            First_Date__c: this.scheduleDateFilter,
            Order_Clearance_Date__c: this.orderClearanceDateFilter,
            inspectionOrder: this.inspectionOrderFilter,
            Customer_Raj_Petro_Vehical__c: this.vehicleTypeFilter,
            // nddSku: this.nddSkuFilter,
            customerExpectedDate: this.customerExpectedDateFilter
        }
        console.log('filterValue', filterValue);
        this.getSearchSODataJS(filterValue);
        // getSOLineItems({
        //     // accountId:this.AccountId,

        //     pData: JSON.stringify(this.allClients),
        //     filters: JSON.stringify(filterValue)
        // }).then((data) => {
        //     // console.log("f_getSOLineItem data-->", JSON.stringify(data));
        //     // console.log('searchbutton--->>', JSON.parse(data));
        //     // console.log('pData--->>', JSON.stringify(this.recordList));
        //     this.setDelay();
        //     if (data) {
        //         let v_linelist = JSON.parse(JSON.stringify(data));

        //         this.filterValues(v_linelist);
        //     }
        // })
        //     .catch(error => {
        //         this.setDelay();
        //         this.f_msg_error('Error', error);
        //         console.log('error == >error ', error);
        //     });
    }

    filterValues(v_linelist) {
        // console.log('v_linelist ',v_linelist.length);
        // console.log('v_linelist ',JSON.stringify(v_linelist));
        var filterCount = 0;
        v_linelist.forEach((ele, i) => {
            ele['Name'] = ele.Product2.Name + ' (' + ele.Product2.ProductCode + ')';
        });

        this.allClients.forEach((ele, i) => {
            // console.log('ele Id ',ele.Id);
            let filteredArray = v_linelist.filter(function (item) {
                return item.OrderId == ele.Id;
            });
            // console.log('filteredArray ',JSON.stringify(filteredArray));
            ele.item_list = filteredArray;
            ele.styleHistory = "display:none";
            // ele.styleHistory = "";
            if (ele.item_list.length == 0) {
                ele.flagHistory = false;
            } else {
                ele.flagHistory = true;
                filterCount = filterCount + 1;
            }
            //console.log("ele.item_list-->", JSON.stringify(ele.item_list));
        });
        // console.log('filterCount ', this.allClients.length);
        this.totalRecords = this.allClients.length;
        this.allClients = this.allClients;
        this.allFilteredClients = this.allClients;
        setTimeout(() => {
            this.template.querySelector('c-common-pagination').handlePagination(this.allFilteredClients);
            this.template.querySelector('c-common-pagination').validatePagination();
        }, 1000);
        // console.log("recordList data-->", JSON.stringify(this.recordList));
        // console.log("recordList data-->", JSON.stringify(this.recordList));
    }
    collapse() {
        // console.log('click collapse');
        if (this.toggleClick == 1) {


            if (FORM_FACTOR == 'Small') {
                this.template.querySelector('.custom-left-side-section').classList.remove('mobileview');
            } else {
                this.template.querySelector('.stage-left').classList.remove('open');
                this.template.querySelector('.stage-left').classList.add('close');
            }
            this.template.querySelector('.custom-lightning-accordion').classList.add('lightning-accordion-hide');
            this.template.querySelector('.custom-lightning-accordion').classList.remove('lightning-accordion-show');
            // window.clearTimeout(timer);

            // let timer = window.setTimeout(() => {

            //     console.log('timeout');
            // }, 500);

            this.toggleClick = 2;
        } else if (this.toggleClick == 2) {


            if (FORM_FACTOR == 'Small') {
                this.template.querySelector('.custom-left-side-section').classList.add('mobileview');
                const scrollOptions = {
                    left: 0,
                    top: 0,
                    behavior: 'smooth'
                }
                window.scrollTo(scrollOptions);
            } else {
                this.template.querySelector('.stage-left').classList.remove('close');
                this.template.querySelector('.stage-left').classList.add('open');
            }

            let timer = window.setTimeout(() => {
                this.template.querySelector('.custom-lightning-accordion').classList.remove('lightning-accordion-hide');
                this.template.querySelector('.custom-lightning-accordion').classList.add('lightning-accordion-show');
                window.clearTimeout(timer);
            }, 500);
            this.toggleClick = 1;
        }




    }



}