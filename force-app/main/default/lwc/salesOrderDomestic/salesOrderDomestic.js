import {
  LightningElement,
  api,
  track,
  wire
} from 'lwc';
import {
  CurrentPageReference
} from 'lightning/navigation';
import {
  ShowToastEvent
} from "lightning/platformShowToastEvent";
import {
  NavigationMixin
} from "lightning/navigation";
import getSalesOrganization from "@salesforce/apex/DomesticOrderController.getSalesOrganization";
import getDistributionChannel from "@salesforce/apex/DomesticOrderController.getDistributionChannel";
import getDivision from "@salesforce/apex/DomesticOrderController.getDivision";
import getDispatchList from "@salesforce/apex/DomesticOrderController.getDispatchList";
import getAccount from "@salesforce/apex/DomesticOrderController.getAccount";
import getAddressInfo from "@salesforce/apex/NewEnquiryController.getAddressInfo";
import getConversionRate from "@salesforce/apex/NewEnquiryController.getConversionRate";
import getDefaultSalesAreaPlant from "@salesforce/apex/NewEnquiryController.getDefaultSalesAreaPlant";
import getPrimaryContact from "@salesforce/apex/DomesticOrderController.getPrimaryContact";
import getSalesAreaDocumentType from "@salesforce/apex/DomesticOrderController.getSalesAreaDocumentType";
import createPartnerFunction from "@salesforce/apex/DomesticOrderController.createPartnerFunction";
import getCurrentOrderDetails from "@salesforce/apex/DomesticOrderController.getCurrentOrderDetails";

//add by shashank 
import {
  getRecord,
  getFieldValue
} from "lightning/uiRecordApi";
import SALESORG_FIELD from "@salesforce/schema/Order.Sales_Organisation__c";
import DISCHANNEL_FIELD from "@salesforce/schema/Order.Distribution_Channel__c";
import DIV_FIELD from "@salesforce/schema/Order.Division__c";
import ACCOUNT_FIELD from "@salesforce/schema/Order.AccountId";
import CONTACT_FIELD from "@salesforce/schema/Order.Contact_Name__c";
import PAYMENT_TERM_FIELD from "@salesforce/schema/Order.Payment_Terms__c";
import EffectiveDate from "@salesforce/schema/Order.EffectiveDate";
import BillingAddress from '@salesforce/schema/Account.BillingAddress';

//Add by Keshav
import Sales_District from '@salesforce/schema/Order.Sales_District__c';
import {
  getPicklistValues,
  getObjectInfo
} from 'lightning/uiObjectInfoApi';
import ACCOUNT_OBJECT from '@salesforce/schema/Order';



const fields = [SALESORG_FIELD, DISCHANNEL_FIELD, DIV_FIELD, ACCOUNT_FIELD, PAYMENT_TERM_FIELD, EffectiveDate, CONTACT_FIELD];

export default class LwcNewEnquiry extends NavigationMixin(LightningElement) {

  @track stateValue='';
  @track stateCode=[{
      SFCode:"AP",
      SAPCode:"1"
      },
      {
      SFCode:"AR",
      SAPCode:"2"
      },
      {
      SFCode:"AS",
      SAPCode:"3"
      },
      {
      SFCode:"BR",
      SAPCode:"4"
      },
      {
      SFCode:"CH",
      SAPCode:"5"
      },
      {
      SFCode:"CT",
      SAPCode:"6"
      },
      {
      SFCode:"DN",
      SAPCode:"7"
      },
      {
      SFCode:"DD",
      SAPCode:"8"
      },
      {
      SFCode:"DL",
      SAPCode:"9"
      },
      {
      SFCode:"GA",
      SAPCode:"10"
      },
      {
      SFCode:"GJ",
      SAPCode:"11"
      },
      {
      SFCode:"HR",
      SAPCode:"12"
      },
      {
      SFCode:"HP",
      SAPCode:"13"
      },
      {
      SFCode:"JK",
      SAPCode:"14"
      },
      {
      SFCode:"JH",
      SAPCode:"15"
      },
      {
      SFCode:"KA",
      SAPCode:"16"
      },
      {
      SFCode:"KL",
      SAPCode:"17"
      },
      {
      SFCode:"LD",
      SAPCode:"18"
      },
      {
      SFCode:"MP",
      SAPCode:"19"
      },
      {
      SFCode:"MH",
      SAPCode:"20"
      },
      {
      SFCode:"MN",
      SAPCode:"21"
      },
      {
      SFCode:"ML",
      SAPCode:"22"
      },
      {
      SFCode:"MZ",
      SAPCode:"23"
      },
      {
      SFCode:"NL",
      SAPCode:"24"
      },
      {
      SFCode:"OR",
      SAPCode:"25"
      },
      {
      SFCode:"PY",
      SAPCode:"26"
      },
      {
      SFCode:"PB",
      SAPCode:"27"
      },
      {
      SFCode:"RJ",
      SAPCode:"28"
      },
      {
      SFCode:"SK",
      SAPCode:"29"
      },
      {
      SFCode:"TN",
      SAPCode:"30"
      },
      {
      SFCode:"TR",
      SAPCode:"31"
      },
      {
      SFCode:"UT",
      SAPCode:"32"
      },
      {
      SFCode:"UP",
      SAPCode:"33"
      },
      {
      SFCode:"WB",
      SAPCode:"34"
      },
      {
      SFCode:"AN",
      SAPCode:"35"
      },
      {
      SFCode:"TG",
      SAPCode:"36"
      },
    ]

  //added bt Keshav
  @track optionsSalesDistrict = [];

  @wire(getObjectInfo, {
    objectApiName: ACCOUNT_OBJECT
  })
  objectInfo;

  @wire(getPicklistValues, {
    recordTypeId: '$objectInfo.data.defaultRecordTypeId',
    fieldApiName: Sales_District
  })
  wiredIndustryData({
    error,
    data
  }) {

    console.log('Inside Industry Get Picklist Values');

    if (data) {

      console.log('Data received from Industry Picklist Field ' + JSON.stringify(data.values));
      this.optionsSalesDistrict = data.values;
      console.log('optionsIndustry are ' + JSON.stringify(this.optionsIndustry));

    } else if (error) {

      console.error('Error in Industry picklist field', JSON.stringify(error));

    }

  }

  handleRegionDoChange(event) {
    this.salesDistrict = event.target.value;
    console.log("handleRegionDoChange", event.target.value);

  }

  @track exchangeRate = 1;
  @track incountry = 'IN';
  @track salesDistrict;

  @api recordId;
  @track data = null;
  @track buttonLabel = 'Create Order';
  @track addressInfo = null;

  @track showSpinner = false;

  @track salesOrgValue = '';
  @track salesOrgOptions = [];

  @track distriChanValue;
  @track distriChanOptions = [];

  @track divisionValue;
  @track divisionOptions = [];

  @track accountValue;
  @track accountOptions = [];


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

  @track showRemainingFieldsFlag = false;

  @track isState = null; //added by keshav
  @track statefilterResult = ''; //added by keshav
  @track StateId = ''; //added by keshav


  @track salesGroup='';
  @track orderType='';
  @track description='';

  @track CommentFieldData = {
    Comment_Field_Valid_from__c: true
  }
  @track EffectiveDate = '';
  @track BillingAddress = '';

  @wire(getRecord, {
    recordId: "$recordId",
    fields
  })
  opp({
    error,
    data
  }) {
     console.log('inside contact log Data ==> ', JSON.stringify(data));
    if (data) {
      console.log('inside contact log Data ==> ', JSON.stringify(data));
      this.data = data;
      this.ContactId = this.data.fields.Contact_Name__c.value;
      this.accountValue = this.data.fields.AccountId.value;
      console.log('contact0000->', this.ContactId);
      // this.StateId = this.data.fields.BillingAddress.value;
      // console.log('state0000---->', this.StateId);
      this.EffectiveDate = this.data.fields.EffectiveDate.value;
      this.termsofPayment = this.data.fields.Payment_Terms__c.value;
      console.log('payment', this.termsofPayment);
      if (this.data.fields.Payment_Terms__c.value == 'Other') {
        this.otherPaymentTerms = true;
      } else {
        this.otherPaymentTerms = false;
      }

    } else if (error) {
      console.log('error ',error);
      this.error = error;
    }
  }

  @track defaultPriceBookId;
  @track currencyCode;

  @track termsofPayment;
  @track salesOffice;
  @track incoRemarks;
  @wire(getRecord, {
    recordId: "$accountValue",
    fields: ['Account.State__c','Account.Price_Book__c', 'Account.CurrencyIsoCode','Account.Terms_of_Payment__c', 'Account.Inco_Term_1__c','Account.Inco_Term_2__c','Account.Sales_office__c']
  })
  acc({
    error,
    data
  }) {
    console.log('=====>  accountValue change call');
    if (data) {
      console.log('==> ',JSON.stringify(data));
      this.defaultPriceBookId = data.fields.Price_Book__c.value;
      this.currencyCode = data.fields.CurrencyIsoCode.value;
      this.termsofPayment = data.fields.Terms_of_Payment__c.value;
      this.incoTerms = data.fields.Inco_Term_1__c.value;
      this.incoRemarks = data.fields.Inco_Term_2__c.value;
      // this.plantCode=data.fields.Plant_Code__c.value;
      console.log('this.currencyCode', this.currencyCode);
      console.log('termsofPayment', this.termsofPayment);
      this.salesOffice = data.fields.Sales_office__c.value;
      getConversionRate({
          isoCode: this.currencyCode
        })
        .then((result) => {
          this.exchangeRate = result.ConversionRate;
          console.log('this.exchangeRate', this.exchangeRate)
        })
        //map state field 
        if(data.fields.State__c!=null){
          let result = this.stateCode.filter(o => o.SAPCode.includes(data.fields.State__c.value));
          console.log('state result : ',JSON.stringify(result[0]));
          if(result.length>0){
           this.stateValue=result[0].SFCode;
          }
        }
        
    } else if (error) {
      console.log('error== >',error);
    }
  }



  connectedCallback() {
    this.showSpinner = true;
    this.getSalesOrganization();
    this.getDispatchListJS();
    console.log('Inside Connected Call Back recordId', this.recordId);
    if (this.recordId != '' && this.recordId != null && this.recordId!=undefined) {
      this.showRemainingFieldsFlag = true;
      this.buttonLabel = 'Update Order';
       this.getCurrentOrderDetailsData();
    }

  }

  handlePONum(event){
    console.log('OUTPUT :  handlePONum calling');
    var Error_PoNumber__c = this.template.querySelector("[data-id='PoNumber']").value;
    if (Error_PoNumber__c == null || Error_PoNumber__c == ''){
      this.errorData['Error_PoNumber__c'] = `Please Fill out this field`;
    }else{
      this.errorData['Error_PoNumber__c'] = ``;
    }
  }


  handlecheck(event) {
    console.log('handlecheck call ');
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
  handleSuccess(event) {
    this.recordId = event.detail.id;
    if (this.buttonLabel != 'Update Order') {
      this.showToast('Success', 'A New Order Record has been created');
      createPartnerFunction({
          accId: this.accountValue,
          enqId: event.detail.id
        })
        .then((res) => {
          console.log('res', res);
        })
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
      console.log('fields.EffectiveDate', fields.EffectiveDate);
      console.log("click me");
      this.template.querySelector('lightning-record-edit-form').submit(fields);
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

  //fetch dispatch list
  @track dispatchOptions = [];
  @track dispatchValue = '';
  getDispatchListJS() {
    getDispatchList({}).then((data) => {
      // console.log("Program by stdid:>>>", JSON.parse(data));
      this.dispatchOptions = JSON.parse(data);
    }).catch((error) => {
      console.log("Error 1");
    })
  }
  handleDispatchDoChange(event) {
    console.log('handleDispatchDoChange call : ',event.target.value);
    this.dispatchValue = event.target.value;
    this.salesDistrict='None';
    console.log('===> ',this.dispatchValue);
    this.getSalesAreaDocumentTypeJs();
  }

 
  getSalesAreaDocumentTypeJs(){

    console.log('this.salesOrgValue',this.salesOrgValue);
    console.log('this.distriChanValue',this.distriChanValue);
    console.log('this.divisionValue',this.divisionValue);
    console.log('this.dispatchValue',this.dispatchValue);

    getSalesAreaDocumentType({
      salesOrg: this.salesOrgValue,
      distribChannel: this.distriChanValue,
      division: this.divisionValue,
      dispatch: this.dispatchValue
    }).then((data) => {
      console.log('getSalesAreaDocumentType : ',JSON.stringify(data));
      if(data!=null){
        this.salesGroup=data.Sales_Group__c;
        this.orderType=data.Order_Type__c;
        this.description=data.Description__c;
      }
     
    });
  }

  getSalesOrganization() {
    this.showSpinner = true;
    getSalesOrganization({}).then((data) => {
      console.log("getSalesOrganization Program by stdid:>>>", JSON.stringify(data));
      this.salesOrgOptions = JSON.parse(data);
      this.salesOrgValue=this.salesOrgOptions[0].value;
      this.getDistributionChannel();
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 1");
    })
  }

  handleSalesOrgChange(event) {
    this.salesOrgValue = event.target.value;
    console.log(this.salesOrgValue);
    this.distriChanValue = 'None';
    this.getDistributionChannel();
  }

  getDistributionChannel() {
    this.showSpinner = true;
    getDistributionChannel({}).then((data) => {
      console.log("Program by stdid:>>>", JSON.parse(data));
      this.distriChanOptions = JSON.parse(data);

      this.getDivision();
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 2");
    })
  }


  handleDistriChanChange(event) {
    this.distriChanValue = event.target.value;
    this.dispatchValue='None';
    console.log("handleDistriChanChange ", event.target.value);
    this.getDivision();
    this.plantfilterResult = " Sales_Org_Code__c = '" + this.salesOrgValue + "' and Distribution_Channel__c = '" + this.distriChanValue + "'";
    
    // this.salesDistrict='None';
  }


  getDivision() {
    this.showSpinner = true;
    getDivision({}).then((data) => {
      // console.log("Program by stdid:>>>", JSON.parse(data));
      this.divisionOptions = JSON.parse(data);
      this.divisionValue = 'None';
      if (this.data != null) {
        this.getAccount();
      }
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 3");
    })
  }

  handleDivisionChange(event) {
    console.log('Inside division change ** ');
    this.divisionValue = event.target.value;
    this.dispatchValue='None';
    this.salesDistrict='None';
    console.log(' this.divisionValue ** ', this.divisionValue);
    this.getAccount();
  }

  @track countrySelected = '';
  handleCountryChange(event) {
    this.countrySelected = event.target.value;
  }

  handleRegion(event) {
    this.salesDistrict = event.target.value;
    console.log("handleRegion ", event.target.value);
    this.getAccount();
  }


  getAccount() {
    console.log('getAccount this.data ', JSON.stringify(this.data));
    if (this.data != null) {
      this.salesOrgValue = this.data.fields.Sales_Organisation__c.value;
      this.distriChanValue = this.data.fields.Distribution_Channel__c.value;
      this.divisionValue = this.data.fields.Division__c.value;
      //this.salesDistrict = this.datafields.Plant_Code__c.value;
      this.accountValue = this.data.fields.AccountId.value;

      // this.ContactId=this.data.fields.Contact_Name__c.value;
      //this.StateId = this.data.fields.BillingState.value;
      getDefaultSalesAreaPlant({
          salesOrg: this.salesOrgValue,
          distribChannel: this.distriChanValue
        })
        .then((result) => {
          console.log('getDefaultSalesAreaPlant  data ', result);
          this.plantCode = result;
          this.plantfilterResult = " Sales_Org_Code__c = '" + this.salesOrgValue + "' and Distribution_Channel__c = '" + this.distriChanValue + "'";
          console.log('this.plantCode ', this.plantCode);
          setTimeout(() => {
            this.isPlant = true;
          }, 500);

        })





    }
    console.log('this.data 2==>', JSON.stringify(this.data));
    console.log(' this.salesOrgValue ', this.salesOrgValue);
    console.log(' this.distriChanValue ', this.distriChanValue);
    console.log(' this.divisionValue ', this.divisionValue);
    console.log(' this.regionValue ', this.salesDistrict);

    // this.showSpinner = true;

    getAccount({
      salesOrg: this.salesOrgValue,
      distribChannel: this.distriChanValue,
      division: this.divisionValue,
      dispatch: this.dispatchValue,
      region: this.salesDistrict
    }).then((data) => {
      console.log("Program by stdid:>>> getAccount", JSON.parse(data));
      this.accountOptions = JSON.parse(data);
      // console.log('this.data.fields.Sales_Organisation__c.value ',JSON.stringify(this.data.fields));
      if (this.data != null) {
        this.accountValue = this.data.fields.AccountId.value;
        this.getAddressInfoJs();

      }
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 4");
    })
  }

  getAddressInfoJs() {
    this.showSpinner = true;
    console.log('getAddressInfoJs call ');
    getAddressInfo({
        accId: this.accountValue
      })
      .then((result) => {
        console.log('result addess ', JSON.stringify(JSON.parse(result)));
        var res = JSON.parse(result);
        this.showSpinner = false;
        res.forEach(element => {
          // console.log(res);
          if (element.Address_Type__c == 'RE') {
            this.billToPartyId = element.Id;
          }

          if (element.Address_Type__c == 'RE') {
            this.shipToPartyId = element.Id;
          }
        });
        console.log('this.billToPartyId ', this.billToPartyId);
        console.log('this.billToPartyId ', this.shipToPartyId);
        
        this.addresBillTosFilter = " Account__c = '" + this.accountValue + "' and Address_Type__c = 'RE'";
        this.addressShipToFilter = " Account__c = '" + this.accountValue + "' and Address_Type__c = 'RE'";

        setTimeout(() => {
          this.addressInfo = true;
          this.isPlant = true;
          this.isContact = true;
          this.showSpinner=false;
          //this.isState = true; //added by keshav
        }, 300);
      })
  }

  handleContactSelection(event) {
    // var tempData = this.dataToDisplay[event.detail.index];
    // console.log('log',JSON.stringify(event.detail));
    this.ContactId = event.detail.selectedRecordId;
    console.log('this.ContactId---->>', this.ContactId);


    setTimeout(() => {
      this.isContact = true;
    }, 300);
  }

  //added by keshav

  handlestateSelection(event) {
    // var tempData = this.dataToDisplay[event.detail.index];
    // console.log('log',JSON.stringify(event.detail));
    this.StateId = event.detail.selectedRecordId;
    console.log('this.StateId', this.StateId);

    setTimeout(() => {
      this.isState = true;
    }, 300);
  }
  handlePlantSelection(event) {
    // var tempData = this.dataToDisplay[event.detail.index];
    console.log('handlePlantSelection call ', JSON.stringify(event.detail));
    console.log('handlePlantSelection call ', JSON.stringify(event.detail.selectedRecordId));

    if (event.detail.selectedRecordId != null) {
      console.log('handlePlantSelection call ', JSON.stringify(event.detail.selectedData.Plant_Code__c));
      this.plantCode = event.detail.selectedData.Plant_Code__c;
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

  handleAccountChange(event) {
    console.log('handleAccountChange ', event.target.value);
    this.accountValue = event.target.value;
    console.log('this.accountValue', this.accountValue);
    console.log('contact Testing Record ID ->', this.ContactId);
    this.showRemainingFieldsFlag = true;
    this.contactfilterResult = "AccountId ='" + this.accountValue + "'";
    console.log('this.contactfilterResult', this.contactfilterResult);
    // this.statefilterResult = "AccountId ='" + this.accountValue + "'";
    // console.log('this.statefilterResult', this.statefilterResult); //added by keshav

    // console.log('this.statefilterResult ' + this.statefilterResult); //added by keshav
    console.log('accountchange');
    this.addressInfo = null;
    this.billToPartyId = "";
    this.shipToPartyId = "";
    this.getAddressInfoJs();
    this.getPrimaryContactJs();
  }

  getPrimaryContactJs(){
    getPrimaryContact({AccountId:this.accountValue})
    .then((res)=>{
      console.log('getPrimaryContactJs  : ',res);
      this.isContact=false;
      if(res!=null){
        this.ContactId=res;
      }
      setTimeout(() => {
        this.isContact=true;
        console.log('OUTPUT  this.ContactId : ',this.ContactId);
      },3000)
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
    const {
      name,
      value
    } = event.target;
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
      } else {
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
    const {
      name,
      value
    } = event.target;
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
    const {
      name,
      value
    } = event.target;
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
 @track EffectiveDate = '';

  @track errorData = {
    Error_CloseDate: false,
    Error_Valid_from__c: false,
    Error_Reqd_Del_Date__c: false,
    Error_PO_Date__c: false,
    Error_PoNumber__c: false,
    Error_Valid_To__c: false
  }

  // DisabledAllFields() {
  // const inputFields = this.template.querySelectorAll('lightning-input-field');

  // if (inputFields == 'Valid_from__c') {
  //     this.CommentFieldData['Comment_Field_Valid_from__c'] = true;
  //   }
  // }
  @track otherPaymentTerms = false;
  // handleFieldChange(event) {
  //   var inputFieldValue = event.target.value;
  //   var inputFieldName = event.target.fieldName;
  //   console.log('inputFieldName', inputFieldName);
  //   console.log('inputFieldValue', inputFieldValue);
  //   // console.log('xyz',this.data.fields.Payment_Terms__c.value)
  //   if (inputFieldValue == 'Other') {
  //     this.otherPaymentTerms = true;
  //   } else {
  //     this.otherPaymentTerms = false;
  //   }
  // }


  getCurrentOrderDetailsData(){

    getCurrentOrderDetails({
      OrderId:this.recordId
    }).then((result)=>{
      
      let dataOrder = JSON.parse(result);
      console.log('OUTPUT :dataOrder ',dataOrder);
      this.distriChanValue = dataOrder.orderData.Distribution_Channel__c;
      this.dispatchValue = dataOrder.orderData.Plant_Code__c;
      this.salesDistrict = dataOrder.orderData.Sales_District__c;
    
      setTimeout(() => {
        this.divisionValue = dataOrder.orderData.Division__c;
        this.accountValue = dataOrder.orderData.AccountId;
        this.incoTerms = dataOrder.orderData.Inco_Terms__c;
      }, 2000);


      this.salesGroup = dataOrder.orderData.Sales_Group__c;
      this.orderType = dataOrder.orderData.Order_Type__c;
      
      
      console.log('Division__c',this.divisionValue);

    });


  }

}