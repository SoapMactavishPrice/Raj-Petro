import { LightningElement, api, track, wire } from 'lwc';
import { CurrentPageReference } from 'lightning/navigation';
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { NavigationMixin } from "lightning/navigation";
import getSalesOrganization from "@salesforce/apex/NewEnquiryController.getSalesOrganization";
import getDistributionChannel from "@salesforce/apex/NewEnquiryController.getDistributionChannel";
import getDivision from "@salesforce/apex/NewEnquiryController.getDivision";
import getAccount from "@salesforce/apex/NewEnquiryController.getAccount";
import getShipToAccount from "@salesforce/apex/NewEnquiryController.getShipToAccount";
import getAddressInfo from "@salesforce/apex/NewEnquiryController.getAddressInfo";
import getConversionRate from "@salesforce/apex/NewEnquiryController.getConversionRate";
import getDefaultSalesAreaPlant from "@salesforce/apex/NewEnquiryController.getDefaultSalesAreaPlant";
import createPartnerFunction from "@salesforce/apex/NewEnquiryController.createPartnerFunction";
import getEnquiryCount from "@salesforce/apex/NewEnquiryController.getEnquiryCount";
import getPrimaryContact from "@salesforce/apex/DomesticOrderController.getPrimaryContact";
import getPicklistFieldValues from '@salesforce/apex/NewEnquiryController.GetPicklistFieldValues';

//add by shashank 
import { getRecord, getFieldValue } from "lightning/uiRecordApi";
import { getObjectInfo } from "lightning/uiObjectInfoApi";

import SALESORG_FIELD from "@salesforce/schema/Order.Sales_Organisation__c";
import DISCHANNEL_FIELD from "@salesforce/schema/Order.Distribution_Channel__c";
// import Valid_Till from "@salesforce/schema/Order.CloseDate";
import DIV_FIELD from "@salesforce/schema/Order.Division__c";
import ACCOUNT_FIELD from "@salesforce/schema/Order.AccountId";
import CONTACT_FIELD from "@salesforce/schema/Order.Contact_Name__c";
import PAYMENT_TERM_FIELD from "@salesforce/schema/Order.Payment_Terms__c";
import PLANTCODE_FIELD from "@salesforce/schema/Order.Plant_Code__c";
import EffectiveDate from "@salesforce/schema/Order.EffectiveDate";
import CurrencyIsoCode_FIELD from "@salesforce/schema/Order.CurrencyIsoCode";
import COUNTRY_FIELD from "@salesforce/schema/Order.Country__c";
import REGION_FIELD from "@salesforce/schema/Order.Sales_District__c";
import Name from "@salesforce/schema/Order.Name";
import SHIP_TO_FIELD from "@salesforce/schema/Order.Ship_to_Party__c";
import SHIP_TO_ACCOUNT_FIELD from "@salesforce/schema/Order.Ship_to_Party__r.Name";
import ACCOUNT_NAME_FIELD from "@salesforce/schema/Order.Account.Name";





const fields = [CurrencyIsoCode_FIELD, SHIP_TO_ACCOUNT_FIELD, ACCOUNT_NAME_FIELD, SHIP_TO_FIELD, PLANTCODE_FIELD, REGION_FIELD, COUNTRY_FIELD, SALESORG_FIELD, DISCHANNEL_FIELD, DIV_FIELD, ACCOUNT_FIELD, PAYMENT_TERM_FIELD, EffectiveDate, CONTACT_FIELD, Name];

export default class LwcNewEnquiry extends NavigationMixin(LightningElement) {

  @api recordId;
  @track data = null;
  @track buttonLabel = 'Create Order';
  @track addressInfo = null;

  @track showSpinner = false;

  @track salesOrgValue;
  @track salesOrgOptions = [];

  @track distriChanValue;
  @track distriChanOptions = [];

  @track divisionValue;
  @track divisionOptions = [];

  @track accountValue;
  @track accountOptions = [];
  @track ShipToaccountOptions = [];


  @track contactfilterResult = '';
  @track ContactId = '';
  @track plantCode = '';

  @track addressShipToFilter = '';
  @track addresBillTosFilter = '';
  @track plantfilterResult = '';

  @track billToPartyId = '';
  @track shipToPartyId = '';

  @track isContact = null;
  @track isPlant = null;


  @track CommentFieldData = {
    Comment_Field_Valid_from__c: true
  }
  @track EffectiveDate = '';

  @wire(getRecord, { recordId: "$recordId", fields })
  opp({ error, data }) {
    if (data) {
      console.log('==> ', JSON.stringify(data));
      this.data = data;
      this.salesDistrict = this.data.fields.Sales_District__c.value;
      this.salesDistrictDisplayValue = this.data.fields.Sales_District__c.displayValue;
      this.countrySelected = this.data.fields.Country__c.value;
      this.countrySelectedDisplayValue = this.data.fields.Country__c.displayValue;
      this.shipToPartyIdDisplayValue = this.data.fields.Ship_to_Party__r.displayValue;
      this.shipToPartyId = this.data.fields.Ship_to_Party__c.value;
      console.log('shipToParty 1', this.shipToPartyId);
      this.ContactId = this.data.fields.Contact_Name__c.value;
      // console.log('payment 1', this.ContactId);
      this.EffectiveDate = this.data.fields.EffectiveDate.value;
      // console.log('payment 2', this.EffectiveDate);
      // this.accountValue = this.data.fields.AccountId.value;
      // console.log('payment 3', this.accountValue);
      this.paymentTermsDisplayValue=this.data.fields.Payment_Terms__c.displayValue;
      this.paymentTerms=this.data.fields.Payment_Terms__c.value;
      this.plantCode = data.fields.Plant_Code__c.value;
      console.log('payment 4', this.termsofPayment);
      this.isContact=true;

    } else if (error) {
      console.log(error);
      this.error = error;
    }
  }

  @track defaultPriceBookId;
  @track currencyCode;
  @track exchangeRate;
  @track paymentTerms;
  @track paymentTermsDisplayValue;
  @track salesDistrict = '';
  @track tempPaymentTerm={};

  @wire(getRecord, { recordId: "$accountValue", fields: ['Account.Plant_Code__c', 'Account.Price_Book__c', 'Account.CurrencyIsoCode', 'Account.Terms_of_Payment__c', 'Account.Inco_Term_1__c', 'Account.Country__c', 'Account.Sales_District__c'] })
  acc({ error, data }) {
    // console.log('=====>  accountValue change call');
    if (data) {
      console.log('=accountValue ',JSON.stringify(data));
      this.defaultPriceBookId = data.fields.Price_Book__c.value;
      this.currencyCode = data.fields.CurrencyIsoCode.value;
      this.incoTerms = data.fields.Inco_Term_1__c.value;
      // this.plantCode=data.fields.Plant_Code__c.value;
      // console.log('this.currencyCode', this.currencyCode);
      // console.log('termsofPayment', this.termsofPayment);
      // console.log('termsofPayment', this.tempPaymentTerm.value);
      getConversionRate({ isoCode: this.currencyCode })
        .then((result) => {
          var conrate = (1 / result.ConversionRate);
          this.exchangeRate = conrate;
          // console.log('this.exchangeRate', this.exchangeRate)
        })
    } else if (error) {
      console.log(error);
    }
  }



  connectedCallback() {
    this.showSpinner = true;
    this.fetchPicklistFields('Order', 'Country__c');
    this.fetchPicklistFields('Order', 'Sales_District__c');
    this.fetchPicklistFields('Order', 'Payment_Terms__c');
    this.getSalesOrganization();
    console.log('====> recordId', this.recordId);
    if (this.recordId != '' && this.recordId != null) {
      this.showRemainingFieldsFlag = true;
      this.buttonLabel = 'Update Order';
    }

  }
  @track CountryPicklistValues = '';
  @track regionPicklistValues = '';
  @track PaymentPicklistValues = '';
  fetchPicklistFields(objectApiName, fieldApiName) {
    getPicklistFieldValues({
      objectName: objectApiName,
      fieldName: fieldApiName,
    })
      .then((result) => {
        console.log('fetchPicklistFields', result);
        if (fieldApiName == 'Country__c') {
          this.CountryPicklistValues = [
            {
              "label": "--None--",
              "value": ""
            },
            ...result
          ];
          console.log('CountryPicklistValues == >', this.CountryPicklistValues);
          this.isLoaded = true;
        }

        if (fieldApiName == 'Sales_District__c') {
          this.regionPicklistValues = [
            {
              "label": "--None--",
              "value": ""
            },
            ...result
          ];
          console.log('regionPicklistValues == >', this.regionPicklistValues);
          this.isLoaded = true;
        }

        if (fieldApiName == 'Payment_Terms__c') {
          this.PaymentPicklistValues = [
            {
              "label": "--None--",
              "value": ""
            },
            ...result
          ];

        }

      })
      .catch((error) => {
        console.error('error',error);
      });
  }
  paytest=''
  handlePaymentterms(event){
    this.paytest=event.detail.value;
    console.log('OUTPUT : handlePaymentterms',JSON.stringify(event.detail));
    console.log('OUTPUT : handlePaymentterms',event.detail.value);
    console.log('OUTPUT : handlePaymentterms',event.detail.Label);
    // this.paymentTerms=event.detail.value;
    // this.paymentTermsDisplayValue=event.detail.Label;
  }


  handlePONum(event) {
    console.log('OUTPUT :  handlePONum calling');
    var Error_PoNumber__c = this.template.querySelector("[data-id='PoNumber']").value;
    if (Error_PoNumber__c == null || Error_PoNumber__c == '') {
      this.errorData['Error_PoNumber__c'] = `Please Fill out this field`;
    } else {
      this.errorData['Error_PoNumber__c'] = ``;
    }
  }
  @track termsofPayment_v1='';
  handlecheck(event) {
    console.log('handlecheck call ');
    // console.log('OUTPUT : ',this.tempPaymentTerm.value);
    if( this.paytest!=''){
      this.paymentTerms = this.paytest;
    }
    var Error_PoNumber__c = this.template.querySelector("[data-id='PoNumber']").value;
    var Error_PO_Date__c = this.template.querySelector("[data-id='PoDate']").value;
    var Error_Reqd_Del_Date__c = this.template.querySelector("[data-id='Reqd_Del_Date__c']").value;
    //console.log('reswwwwwwwww ', res);
    if (Error_PoNumber__c == null || Error_PO_Date__c == null || Error_Reqd_Del_Date__c == null) {
      this.errorData['Error_PoNumber__c'] = `Please Fill out this field`;
      this.dateValidationErrorMsg = `Please Fill out this field`;
      this.errorData['Error_Reqd_Del_Date__c'] = `Please Fill out this field`;
      event.preventDefault();
    } else {
      this.errorData['Error_PoNumber__c'] = null;
      this.dateValidationErrorMsg = null;
      this.errorData['Error_Reqd_Del_Date__c'] = null;
    }


  }
   handleFocus(event){

    console.log(' this.accountValue ', this.accountValue);

    if(this.accountValue!=null || this.accountValue!=''){

      this.getAccount();

    }

  }

  handleShipToFocus(){

    this.getShipToAccount();

  }

  handleSuccess(event) {
    this.recordId = event.detail.id;
    if (this.buttonLabel != 'Update Order') {
      this.showToast('Success', 'A New Order Record has been created');
      createPartnerFunction({ accId: this.accountValue, enqId: event.detail.id })
        .then((res) => { console.log('res', res); })
    } else {
      this.showToast('Success', 'Order Record has been updated');
    }
    this.navigateToRecordPage();
  }

  handleError(event) {
    console.log("handleError event");
    console.log(JSON.stringify(event.detail));
  }
  handleSubmit(event) {
    var Error_PoNumber__c = this.template.querySelector("[data-id='PoNumber']").value;
    var Error_PO_Date__c = this.template.querySelector("[data-id='PoDate']").value;
    var Error_Reqd_Del_Date__c = this.template.querySelector("[data-id='Reqd_Del_Date__c']").value;
    //console.log('reswwwwwwwww ', res);
    if (Error_PoNumber__c == null || Error_PO_Date__c == null || Error_Reqd_Del_Date__c == null) {
      this.errorData['Error_PoNumber__c'] = `Please Fill out this field`;
      this.dateValidationErrorMsg = `Please Fill out this field`;
      this.errorData['Error_Reqd_Del_Date__c'] = `Please Fill out this field`;
      event.preventDefault();
    } else {
      this.errorData['Error_PoNumber__c'] = null;
      this.dateValidationErrorMsg = null;
      this.errorData['Error_Reqd_Del_Date__c'] = null;

      const fields = event.detail.fields;
      fields.EffectiveDate = new Date().toISOString();
      this.template.querySelector('lightning-record-edit-form').submit(fields);
      console.log('fields.EffectiveDate', fields.EffectiveDate);
      console.log("click me");
    }

  }


  navigateToRecordPage() {
    console.log('enqId ** ', this.recordId);
    this[NavigationMixin.Navigate]({
      type: 'standard__recordPage',
      attributes: {
        recordId: this.recordId,
        objectApiName: 'Order',
        actionName: 'view'
      }
    });
  }

  cancel_navigateToRecordPage() {
    this[NavigationMixin.Navigate]({
      type: 'standard__objectPage',
      attributes: {
        objectApiName: 'Order',
        actionName: 'list'
      },
      state: {
        filterName: 'Recent'
      },
    });
  }

  showToast(toastType, toastTitle, toastMsg) {
    const event = new ShowToastEvent({
      title: toastTitle,
      message: toastMsg,
      variant: toastType,
      mode: "dismissable"
    });
    this.dispatchEvent(event);
  }

  getSalesOrganization() {
    this.showSpinner = true;
    getSalesOrganization({
    }).then((data) => {
      console.log("getSalesOrganization Program by stdid:>>>", JSON.parse(data));
      this.salesOrgOptions = JSON.parse(data);
      this.getDistributionChannel();
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 1");
    })
  }

  handleSalesOrgChange(event) {
    this.salesOrgValue = event.target.value;
    this.distriChanValue = 'None';
    this.getDistributionChannel();
  }

  getDistributionChannel() {
    this.showSpinner = true;
    getDistributionChannel({
    }).then((data) => {
      console.log("getDistributionChannel Program by stdid:>>>", JSON.parse(data));
      this.distriChanOptions = JSON.parse(data);

      this.getDivision();
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 2");
    })
  }


  handleDistriChanChange(event) {
    this.distriChanValue = event.target.value;
    this.getDivision();
    this.plantfilterResult = " Sales_Org_Code__c = '" + this.salesOrgValue + "' and Distribution_Channel__c = '" + this.distriChanValue + "'";

  }


  getDivision() {
    this.showSpinner = true;
    getDivision({
    }).then((data) => {
      // console.log("Program by stdid:>>>", JSON.parse(data));
      this.divisionOptions = JSON.parse(data);
      this.divisionValue = 'None';
      if (this.data != null) {
        this.getAccount();
        this.getShipToAccount();
      }
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 3");
    })
  }

  handleDivisionChange(event) {
    console.log('Inside division change ** ');
    this.divisionValue = event.target.value;
    console.log(' this.divisionValue ** ', this.divisionValue);
    this.getAccount();
  }

  @track countrySelected;
  @track countrySelectedDisplayValue = '';

  handleCountryChange(event) {
    this.countrySelected = event.target.value;
    this.countrySelectedDisplayValue = event.detail.Label;
    if (event.detail.value == '') {
      this.shipToPartyId = '';
      this.accountValue = '';
      // this.showRemainingFieldsFlag = false;
    } else {
      this.getShipToAccount();
      this.getAccount();
    }
  }

  @track salesDistrictDisplayValue = '';
  handleRegion(event) {
    this.salesDistrict = event.target.value;
    this.salesDistrictDisplayValue = event.detail.Label; //
    if (event.detail.value == '') { //
      this.countrySelected = ''; //
      this.shipToPartyId = ''; //
      this.accountValue = ''; //
      // this.showRemainingFieldsFlag = false; //
    } else{
      this.getAccount();
    }

    // this.getAccount();
  }

  getShipToAccount() {
    this.showSpinner = true;
    //  console.log('JSON.parse(data) ',JSON.stringify(data));
    console.log('JSON.parse(data) ', this.salesOrgValue);
    console.log('JSON.parse(data) ', this.distriChanValue);
    console.log('JSON.parse(data) ', this.divisionValue);
    getShipToAccount({
      salesOrg: this.salesOrgValue,
      distribChannel: this.distriChanValue,
      division: this.divisionValue
      // countrySel:this.countrySelected
    }).then((data) => {
      this.ShipToaccountOptions = JSON.parse(data);
      console.log('ShipToaccountOptions ', JSON.stringify(this.ShipToaccountOptions));
      if (this.data != null) {
        //this.shipToPartyId = this.data.fields.Ship_to_Party__c.value;
        // this.getAddressInfoJs();

      }
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 4");
    })
  }

  @track accountValueDisplayValue = '';
  getAccount() {
    console.log('getAccount this.data ', JSON.stringify(this.data));
    if (this.data != null) {
      this.salesOrgValue = this.data.fields.Sales_Organisation__c.value;
      this.distriChanValue = this.data.fields.Distribution_Channel__c.value;
      this.divisionValue = this.data.fields.Division__c.value;
      this.accountValue = this.data.fields.AccountId.value;
      this.accountValueDisplayValue = this.data.fields.Account.displayValue;
      this.plantCode = this.data.fields.Plant_Code__c.value;
      setTimeout(() => {
        this.isPlant = true;
      }, 500);

      // this.ContactId=this.data.fields.Contact_Name__c.value;
      // getDefaultSalesAreaPlant({ salesOrg: this.salesOrgValue, distribChannel: this.distriChanValue })
      //   .then((result) => {
      //     console.log('getDefaultSalesAreaPlant  data ', result);
      //     this.plantCode = result;
      //     this.plantfilterResult = " Sales_Org_Code__c = '" + this.salesOrgValue + "' and Distribution_Channel__c = '" + this.distriChanValue + "'";
      //     console.log('this.plantCode ', this.plantCode);
      //     setTimeout(() => {
      //       this.isPlant = true;
      //     }, 500);

      //   })



    }
    console.log('this.data 2==>', JSON.stringify(this.data));
    // console.log(' this.salesOrgValue ', this.salesOrgValue);
    // console.log(' this.distriChanValue ', this.distriChanValue);
    // console.log(' this.divisionValue ', this.divisionValue);
    // this.showSpinner = true;

    getAccount({
      salesOrg: this.salesOrgValue,
      distribChannel: this.distriChanValue,
      division: this.divisionValue,
      countrySel: this.countrySelected,
      region: this.salesDistrict,
      shiptoparty:this.shipToCode
    }).then((data) => {
      console.log("Program by stdid:>>>", JSON.parse(data));
      this.accountOptions = JSON.parse(data);
      // console.log('this.data.fields.Sales_Organisation__c.value ',JSON.stringify(this.data.fields));
      if(this.accountOptions.length == 1){
        setTimeout(() => {
            this.accountValueDisplayValue =this.accountOptions[0].label;
            this.accountValue =this.accountOptions[0].value;
            this.contactfilterResult = "AccountId ='" + this.accountValue + "'";
            this.showRemainingFieldsFlag=true;
          }, 500);
        }
      if (this.data != null) {
        this.accountValue = this.data.fields.AccountId.value;
        this.accountValueDisplayValue = this.data.fields.Account.displayValue;
        // this.getAddressInfoJs();

      }
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 4");
    })
  }
@track shipToCode=''
  getAddressInfoJs(accValue) {
    // this.showSpinner = true;
    console.log('getAddressInfoJs call ');
    getAddressInfo({ accId: accValue })
      .then((result) => {
        console.log('result addess ', JSON.stringify(JSON.parse(result)));
        var res = JSON.parse(result);
        this.showSpinner = false;
        res.forEach(element => {
          // console.log(res);
          if (element.Address_Type__c == 'SH' || element.Address_Type__c == 'BP' || element.Address_Type__c == 'Bill - to party'  || element.Address_Type__c=='Ship-to party') {
            this.billToPartyId = element.Id;
          }

          if (element.Address_Type__c == 'SH' || element.Address_Type__c == 'BP' ||  element.Address_Type__c == 'Bill - to party' || element.Address_Type__c=='Ship-to party') {
            this.shipToPartyId = element.Id;
          }
        });
       
        setTimeout(() => {
          this.getAccount();
          this.addressInfo = true;
          this.isContact = true;
          this.isPlant = true;
        }, 300);
      })
  }

  handleContactSelection(event) {
    // var tempData = this.dataToDisplay[event.detail.index];
    // console.log('log',JSON.stringify(event.detail));
    this.ContactId = event.detail.selectedRecordId;

    setTimeout(() => {
      this.isContact = true;
    }, 300);
  }
  handlePlantSelection(event) {
    // var tempData = this.dataToDisplay[event.detail.index];
    console.log('handlePlantSelection call ', JSON.stringify(event.detail));
    console.log('handlePlantSelection call ', JSON.stringify(event.detail.selectedRecordId));

    if (event.detail.selectedRecordId != null) {
      console.log('handlePlantSelection call ', JSON.stringify(event.detail.selectedRecordId));
      this.plantCode = event.detail.selectedRecordId;
    } else {
      console.log('else handlePlantSelection');
      event.preventDefault();
    }
  }
  handleBillToAddressSelection(event) {
    // console.log('log',JSON.stringify(event.detail));
    this.billToPartyId = event.detail.selectedRecordId;
    console.log('this.billToPartyId', this.billToPartyId);
  }

  handleShipAddressSelection(event) {
    // console.log('log',JSON.stringify(event.detail));
    this.shipToPartyId = event.detail.selectedRecordId;
    console.log('this.shipToPartyId', this.shipToPartyId)
  }
  @track shipToPartyIdDisplayValue = '';
  handleShipToAccountChange(event) {
    this.shipToPartyId = event.detail.value;
    this.shipToPartyIdDisplayValue = event.detail.Label;
    console.log('handleShipToAccountChange ', event.detail.value);
    if (event.detail.value != '' && event.detail.value != null) {
      this.getAddressInfoJs(this.shipToPartyId);
    } else {
      console.log('else ');
      this.getShipToAccount();
    }
  }

  handleAccountChange(event) {
    // console.log('handleAccountChange ', event.target.value);
    this.accountValue = event.target.value;
    this.accountValueDisplayValue = event.detail.Label;
    if (this.accountValue != null && this.accountValue != '') {
      this.showRemainingFieldsFlag = true;
      this.contactfilterResult = "AccountId ='" + this.accountValue + "'";
      this.ContactId = this.contactfilterResult;
      this.getPrimaryContactJs();
    } else {
      this.showRemainingFieldsFlag = false;
      if (this.data != null) {
        this.getAccount();
      }

    }

    // this.showRemainingFieldsFlag = true;
    // this.contactfilterResult = "AccountId ='" + this.accountValue + "'";

    // console.log('this.contactfilterResult ' + this.contactfilterResult);
    // console.log('accountchange');
    // this.addressInfo = null;
    // this.billToPartyId = "";
    // this.shipToPartyId = "";
    // this.getAddressInfoJs();
  }
  getPrimaryContactJs() {
    getPrimaryContact({ AccountId: this.accountValue })
      .then((res) => {
        console.log('getPrimaryContactJs  : ', res);
        this.isContact = null;
        if (res != null) {
          this.ContactId = res;
        }
        setTimeout(() => {
          this.isContact = true;
          console.log('OUTPUT  this.ContactId : ', this.ContactId);
        }, 3000)
      })
  }
  // handleFieldChange(event) {
  //   let selected = event.target.value;
  //   if (selected < 0) {
  //     // console.log("selected",selected);
  //     event.preventDefault();
  //   }
  // }


  // 
  checkNegative(event) {
    let selected = event.target.value;
    // console.log('selected',selected);

    selected = selected.replace(/^0+/, '');
    if (selected !== '' && isNaN(selected) || parseFloat(selected) <= 0) {
      event.target.value = '';
      // console.log('selected2',selected);
    }
    if (event.code == 'Minus') {
      console.log('Please enter positive number only');
      event.preventDefault();
    }
  }



  //
  @track dateValidationErrorMsg = '';

  validateDateInput(event) {
    const { name, value } = event.target;
    var inputFieldName = event.target.fieldName;


    // console.log('value', value);

    const inputElement = this.template.querySelector('.date-input');
    if (inputElement) {
      // const currentDate = new Date();
      const currentDate = new Date(new Date().getFullYear() + '-' + (new Date().getMonth() + 1) + '-' + new Date().getDate());
      const inputValue = new Date(value);
      if (inputValue < currentDate) {
        inputElement.classList.add('slds-has-error');
        const dt = currentDate.getDate() + '-' + (currentDate.getMonth() + 1) + '-' + currentDate.getFullYear();
        if (inputFieldName == 'CloseDate') {
          this.errorData['Error_CloseDate'] = `The Close Order Date Should be greater than to the current Date. Please Check.`;
        }
        if (inputFieldName == 'Valid_from__c') {
          this.errorData['Error_Valid_from__c'] = `The Valid From Date Should be greater than to the current Date. Please Check.`;
        }
        if (inputFieldName == 'Reqd_Del_Date__c') {
          this.errorData['Error_Reqd_Del_Date__c'] = `The Required Delivery Date Should be greater or equal to the current Date. Please Check.`;
        }
        // if(inputFieldName == 'PO_Date__c'){
        //   this.errorData['Error_PO_Date__c'] = `Value must be ${dt} or later.`;
        // }
        if (inputFieldName == 'Valid_To__c') {
          this.errorData['Error_Valid_To__c'] = `The Valid To Date Should be greater than to the current Date. Please Check.`;
        }
        // this.dateValidationErrorMsg = `Value must be ${dt} or later.`;
        console.log('--->', inputValue, currentDate)
      }
      else {
        inputElement.classList.remove('slds-has-error');
        // this.dateValidationErrorMsg = '';
        if (inputFieldName == 'CloseDate') {
          this.errorData['Error_CloseDate'] = '';
        }
        if (inputFieldName == 'Valid_from__c') {
          this.errorData['Error_Valid_from__c'] = '';
        }
        if (inputFieldName == 'Reqd_Del_Date__c') {
          this.errorData['Error_Reqd_Del_Date__c'] = '';
        }
        // if(inputFieldName == 'PO_Date__c'){
        //   this.errorData['Error_PO_Date__c'] ='';
        // }
        if (inputFieldName == 'Valid_To__c') {
          this.errorData['Error_Valid_To__c'] = '';
        }
      }
      console.log('------>', inputValue, currentDate)

    }
  }
  // validatePODateInput(event){
  //   const { name, value } = event.target;
  //   // console.log('value', value);
  //   const inputElement = this.template.querySelector('.date-input');
  //   if (inputElement) {
  //     const currentDate = new Date();
  //     // const EffectiveDate=this.data.fields.EffectiveDate.value;
  //     // console.log("EffectiveDate3",EffectiveDate);

  //     // const currentDate = new Date(new Date().getFullYear() +'-'+ (new Date().getMonth() +1) +'-'+ new Date().getDate());
  //     const inputValue = new Date(value);
  //     const podate=inputValue.getFullYear()+ '-' + (currentDate.getMonth() + 1) + '-' +inputValue.getDate();
  //     if (podate > currentDate) {
  //       inputElement.classList.add('slds-has-error');
  //       const dt = currentDate.getDate() + '-' + (currentDate.getMonth() + 1) + '-' + currentDate.getFullYear();
  //        this.dateValidationErrorMsg = `The Purchase Order Date Should be less or equal to the Order Start Date. Please Check.`;
  //       console.log('--->',podate,currentDate,dt,EffectiveDate);
  //     }else {
  //       inputElement.classList.remove('slds-has-error');
  //        this.dateValidationErrorMsg = '';
  //     }

  //   }
  // }
  validatePODateInput(event) {
    const { name, value } = event.target;
    // console.log('value', value);
    const inputElement = this.template.querySelector('.date-input');
    if (inputElement) {
      const currentDate = new Date();
      // const currentDate = new Date(new Date().getFullYear() +'-'+ (new Date().getMonth() +1) +'-'+ new Date().getDate());
      const inputValue = new Date(value);
      if (inputValue > currentDate) {
        inputElement.classList.add('slds-has-error');
        const dt = currentDate.getDate() + '-' + (currentDate.getMonth() + 1) + '-' + currentDate.getFullYear();
        //  this.dateValidationErrorMsg = `Value must be ${dt} or Before.`;
        this.dateValidationErrorMsg = 'The Purchase Order Date Should be less or equal to the current Date. Please Check.';
        console.log('--->', inputValue, currentDate)
      } else {
        inputElement.classList.remove('slds-has-error');
        this.dateValidationErrorMsg = '';
      }

    }
  }
  validateValidToInput(event) {
    const { name, value } = event.target;
    const inputElement = this.template.querySelector('.date-input');
    if (inputElement) {
      const currentDate = new Date();
      // const currentDate = new Date(new Date().getFullYear() +'-'+ (new Date().getMonth() +1) +'-'+ new Date().getDate());
      const inputValue = new Date(value);
      if (inputValue < currentDate) {
        inputElement.classList.add('slds-has-error');
        const dt = currentDate.getDate() + '-' + (currentDate.getMonth() + 1) + '-' + currentDate.getFullYear();
        //  this.dateValidationErrorMsg = `Value must be ${dt} or Before.`;
        this.validateValidErrorMsg = `The Valid To Date Should be greater than to the current Date. Please Check.`;

        console.log('--->', inputValue, currentDate)
      } else {
        inputElement.classList.remove('slds-has-error');
        this.validateValidErrorMsg = '';
      }
    }
  }


  @track errorData = {
    Error_CloseDate: false,
    Error_Valid_from__c: false,
    Error_Reqd_Del_Date__c: false,
    Error_PO_Date__c: false,
    Error_PoNumber__c: false,
    Error_Valid_To__c: false
  }

 


}