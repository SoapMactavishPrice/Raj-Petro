import { LightningElement, track, api, wire } from "lwc";
import { CurrentPageReference } from 'lightning/navigation';
import { getRecord, getRecordNotifyChange } from 'lightning/uiRecordApi';
import { ShowToastEvent } from "lightning/platformShowToastEvent";

import getCustomerSalesArea from "@salesforce/apex/addSalesAreaController.getCustomerSalesArea";
import getCustomerSalesLineList from "@salesforce/apex/addSalesAreaController.getCustomerSalesLineList";
import save from "@salesforce/apex/addSalesAreaController.save";

import { NavigationMixin } from "lightning/navigation";

export default class AddSalesArea extends NavigationMixin(LightningElement) {

  @track refId = '';

  customerSalesAreaValue = null;

  jsonTosend = null;
  customerSalesOptions = null;

  @track disableButton = true;
  @track insListFlag = false;
  @track customerSalesAreaLineList = [];
  @track validateCustomerSalesAreaLineList = [];

  
  @track isModalOpen = false;
  @track type
  @track bid
  @track inputVal

  @track opps = null;
  @track pageSizeOption = [10, 5, 20];

  @track showSpinner = false;

  isFPList = false;


  @wire(CurrentPageReference)
  setCurrentPageReference(currentPageReference) {
    this.currentPageReference = currentPageReference;
    if (this.currentPageReference) {
      this.refId = this.currentPageReference.state.c__refRecordId;
      console.log('connected callback refRecordId -> ' + this.refId);
    }
  }

  showToast(toastTitle, toastMsg, toastType) {
    const event = new ShowToastEvent({
      title: toastTitle,
      message: toastMsg,
      variant: toastType,
      mode: "dismissable"
    });
    this.dispatchEvent(event);
  }

  constructor() {
    super();
    console.log("Add Sales Area constructor");

  }
  connectedCallback() {
    console.log("LwcEditInstalmentDates Connected Call Back");
    this.wiredCustomerSalesArea();
    this.customerSalesAreaLineList = null;
  }

  
  wiredCustomerSalesArea() {
    this.showSpinner = true;
    new Promise((resolve, reject) => {
      setTimeout(() => {
        getCustomerSalesArea({
          Id: this.refId
        }).then((data) => {
          this.customerSalesOptions = null;
          if(data != 'No Account is asscoiated with Enquiry') {
            console.log(JSON.parse(data));
            this.customerSalesOptions = JSON.parse(data);
            console.log("getPrograms Result:>>", this.customerSalesOptions.length);
            if (this.customerSalesOptions.length == 0) {
              this.showToast('No Records!', 'No Customer Sales Area found!','info');
            }
            this.showSpinner = false;
            resolve();
          } else {
            this.showToast('No Records!', 'No Account is asscoiated with the Enquiry!','info');
            this.customerSalesOptions = null;
            this.showSpinner = false;
            resolve();
          }
        });
      }, 0);
    }).then(() => this.showSpinner = false);
  }

  handleCustomerAreaChange(event) {
    console.log(
      "handleCustomerAreaChange",
      JSON.parse(JSON.stringify(event.target.value))
    );
    this.customerSalesAreaValue = event.target.value;
    this.insListFlag = null;
    this.getCustomerSalesLineList();
  }


  getCustomerSalesLineList() {
    this.showSpinner = true;
    new Promise((resolve, reject) => {
      setTimeout(() => {
        getCustomerSalesLineList({
          Id: this.refId,
          customerSalesAreaValue : this.customerSalesAreaValue
        }).then((data) => {
          console.log('==>', JSON.parse(data));
          this.customerSalesAreaLineList = [];
          if (data) {
            console.log('Inside Data');
            this.customerSalesAreaLineList = JSON.parse(data);
            console.log('this.customerSalesAreaLineList', JSON.stringify(this.customerSalesAreaLineList));
            if (this.customerSalesAreaLineList.length > 0) {
              this.disableButton = false;
              this.insListFlag = true;
              this.showSpinner = false;
              this.setpaginationAndtable();
            } else {
              this.showToast('info', 'No record found!');
              this.disableButton = true;
              this.customerSalesAreaLineList = [];

              this.insListFlag = false;
              resolve();
            }
          }
        });
      }, 0);
    }).then(() => this.showSpinner = false);
  }


  navigateToRecordPage() {
    this[NavigationMixin.Navigate]({
      type: "standard__recordPage",
      attributes: {
        recordId: this.refId,
        objectApiName: 'Opportunity',
        actionName: "view"
      }
    });
  }


  handlePaginatorChange(event) {
    this.customerSalesAreaLineList = event.detail;
    this.rowNumberOffset = this.customerSalesAreaLineList[0].rowNumber - 1;
  }

  setpaginationAndtable() {
    if (this.customerSalesAreaLineList.length > 0) {
      let recs = [];
      this.selectedrecom = [];

      for (let i = 0; i < this.customerSalesAreaLineList.length; i++) {
        // if (this.allselectedrecom[i]['catvisible'] == true) {
        // action
        let opp = {};
        //// console.log('--Ter-->',JSON.parse(JSON.stringify(this.allselectedrecom[i])));
        opp.rowNumber = "" + (i + 1);
        opp.oppLink = "/" + this.customerSalesAreaLineList[i].Id;

        opp = Object.assign(opp, this.customerSalesAreaLineList[i]);
        recs.push(opp);
        this.selectedrecom.push(this.customerSalesAreaLineList[i]);
        //}
      }

      if (this.selectedrecom.length > 0) {
        this.opps = recs;
      } else {
        this.opps = null;
      }
    } else {
      this.opps = null;
    }

  }

 
  val_save() {
    return true;
  }

  submit(event) {
    this.showSpinner = true;
    new Promise(
      (resolve, reject) => {
        console.log('==> ', JSON.parse(JSON.stringify(this.customerSalesAreaLineList)));
        setTimeout(() => {
          console.log('this.refId', this.refId);
          console.log('this.customerSalesAreaValue', this.customerSalesAreaValue);
          if (this.val_save()) {
            save({
              json: JSON.stringify(this.customerSalesAreaLineList),
              Id: this.refId,
              customerSalesAreaValue : this.customerSalesAreaValue
            }).then((data) => {
              if (data) {
                console.log('data', data);
                if (data == true) {

                  this.showToast('Success', 'Enquiry Sales Area Line Item has been Inserted successfuly', 'success');
                  this.jsonTosend = null;
                  this.showSpinner = false;
                  this.navigateToRecordPage();
                  resolve();
                } else {
                  this.jsonTosend = null;
                  this.showSpinner = false;
                  resolve();
                }
              } else {
                this.jsonTosend = null;
                this.showSpinner = false;
                resolve();
              }
            });
          }

        }, 0);
      }).then(
       
      );
  }

  reset(event) {
    this.customerSalesAreaValue = null;
    this.customerSalesAreaLineList = null;
    this.insListFlag = false;
    this.disableButton = true;
  }

}