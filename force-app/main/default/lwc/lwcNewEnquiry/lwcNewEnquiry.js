import { LightningElement, api, track, wire } from 'lwc';
import { CurrentPageReference } from 'lightning/navigation';
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { NavigationMixin } from "lightning/navigation";
import getSalesOrganization from "@salesforce/apex/NewEnquiryController.getSalesOrganization";
import getDistributionChannel from "@salesforce/apex/NewEnquiryController.getDistributionChannel";
import getDivision from "@salesforce/apex/NewEnquiryController.getDivision";
import getAccount from "@salesforce/apex/NewEnquiryController.getAccount";
import getShipToAccount from "@salesforce/apex/NewEnquiryController.getShipToAccount";
import getSearchShipToAccount from "@salesforce/apex/NewEnquiryController.getSearchShipToAccount";
import getAddressInfo from "@salesforce/apex/NewEnquiryController.getAddressInfo";
import getConversionRate from "@salesforce/apex/NewEnquiryController.getConversionRate";
import getConversionRate_frommaster from "@salesforce/apex/NewEnquiryController.getConversionRate_frommaster";
import getDefaultSalesAreaPlant from "@salesforce/apex/NewEnquiryController.getDefaultSalesAreaPlant";
import createPartnerFunction from "@salesforce/apex/NewEnquiryController.createPartnerFunction";
import getEnquiryCount from "@salesforce/apex/NewEnquiryController.getEnquiryCount";
import getPrimaryContact from "@salesforce/apex/DomesticOrderController.getPrimaryContact";
import getPicklistFieldValues from '@salesforce/apex/NewEnquiryController.GetPicklistFieldValues';
//add by shashank 
import { getRecord, getFieldValue } from "lightning/uiRecordApi";
import { getObjectInfo} from "lightning/uiObjectInfoApi";
import Enquiry from "@salesforce/schema/Opportunity";
import SALESORG_FIELD from "@salesforce/schema/Opportunity.Sales_Organisation__c";
import DISCHANNEL_FIELD from "@salesforce/schema/Opportunity.Distribution_Channel__c";
import Valid_Till from "@salesforce/schema/Opportunity.CloseDate";
import DIV_FIELD from "@salesforce/schema/Opportunity.Division__c";
import ACCOUNT_FIELD from "@salesforce/schema/Opportunity.AccountId";
import CONTACT_FIELD from "@salesforce/schema/Opportunity.Contact_Name__c";
import PLANT_FIELD from "@salesforce/schema/Opportunity.Plant_Code__c";
import PAYMENT_TERM_FIELD from "@salesforce/schema/Opportunity.Payment_Terms__c";
import CurrencyIsoCode_FIELD from "@salesforce/schema/Opportunity.CurrencyIsoCode";
import COUNTRY_FIELD from "@salesforce/schema/Opportunity.Country__c";
import REGION_FIELD from "@salesforce/schema/Opportunity.Sales_District__c";
import Name from "@salesforce/schema/Opportunity.Name";
import SHIP_TO_FIELD from "@salesforce/schema/Opportunity.Ship_to_Party__c";
import SHIP_TO_ACCOUNT_FIELD from "@salesforce/schema/Opportunity.Ship_to_Party__r.Name";
import STREET_FIELD from "@salesforce/schema/Opportunity.Ship_to_Party__r.Partner_Account__r.Street__c";
import STATE_FIELD from "@salesforce/schema/Opportunity.Ship_to_Party__r.Partner_Account__r.State__c";
import CITY_FIELD from "@salesforce/schema/Opportunity.Ship_to_Party__r.Partner_Account__r.City__c";
import COUNTRY_SHIP_FIELD from "@salesforce/schema/Opportunity.Ship_to_Party__r.Partner_Account__r.Country__c";
import POSTAL_FIELD from "@salesforce/schema/Opportunity.Ship_to_Party__r.Partner_Account__r.Postal_Code__c";
import ACCOUNT_NAME_FIELD from "@salesforce/schema/Opportunity.Account.Name";
import Enquiry_Document_Type_NAME_FIELD from "@salesforce/schema/Opportunity.Enquiry_Document_Type__c";

const fields = [Enquiry_Document_Type_NAME_FIELD,STREET_FIELD,STATE_FIELD,CITY_FIELD,COUNTRY_SHIP_FIELD,POSTAL_FIELD,CurrencyIsoCode_FIELD,SHIP_TO_ACCOUNT_FIELD,ACCOUNT_NAME_FIELD,SHIP_TO_FIELD,REGION_FIELD,COUNTRY_FIELD,SALESORG_FIELD, DISCHANNEL_FIELD, DIV_FIELD, ACCOUNT_FIELD, CONTACT_FIELD, PAYMENT_TERM_FIELD, PLANT_FIELD, Valid_Till,Name];

export default class LwcNewEnquiry extends NavigationMixin(LightningElement) {

  @api recordId='';
  @track data = null;
  @track buttonLabel = 'Create Enquiry';
  @track addressInfo = null;
  @track showSpinner = false;
  @track salesOrgValue;
  @track salesOrgOptions = [];
  @track distriChanValue;
  @track distriChanOptions = [];
  @track divisionValue;
  @track divisionOptions = [];
  @track accountValue='';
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
  @track showRemainingFieldsFlag=false;
  @track enqName='';
  @track CommentFieldData = {
    Comment_Field_Valid_from__c: true,
    Comment_Field_Name: true
  }
  @track isCurrencyAllowToEdit=false;
  @track recordTypeId='';
  @wire(getObjectInfo, { objectApiName: Enquiry })
    Function({error,data}){
       if(data){
        //  console.log('=> getObjectInfo ',JSON.stringify(data) );
        //  console.log('=> data rec ',JSON.stringify(data.defaultRecordTypeId) );
        //  console.log('=> data rec ',JSON.stringify(data.recordTypeInfos) );
         this.recordTypeId=data.defaultRecordTypeId;
       }else if(error){
           // perform your logic related to error 
        }
     };
  @wire(getRecord, { recordId: "$recordId", fields })
  opp({ error, data }) {
    if (data) {
      console.log('==> getRecord', JSON.stringify(data));
      this.data = data;
      this.ContactId = this.data.fields.Contact_Name__c.value;
      this.DocumentType = this.data.fields.Enquiry_Document_Type__c.value;
      // console.log('namee--->',this.ContactId);
      this.enqName = this.data.fields.Name.value;
      this.validTill = this.data.fields.CloseDate.value;
      this.countrySelected=this.data.fields.Country__c.value;
      this.countrySelectedDisplayValue=this.data.fields.Country__c.displayValue;
      this.salesDistrict=this.data.fields.Sales_District__c.value;
      this.salesDistrictDisplayValue=this.data.fields.Sales_District__c.displayValue;
      this.shipToPartyIdDisplayValue=this.data.fields.Ship_to_Party__r.displayValue;
      this.shipToPartyId=this.data.fields.Ship_to_Party__c.value;
      this.plantCode=this.data.fields.Plant_Code__c.value;

      this.paymentTermsDisplayValue=this.data.fields.Payment_Terms__c.displayValue;
      this.paymentTerms=this.data.fields.Payment_Terms__c.value;
      
       // console.log('this.currencyCode',this.currencyCode);
       getConversionRate({ isoCode: this.data.fields.CurrencyIsoCode.value })
       .then((result) => {
         this.exchangeRate = result.ConversionRate;
         // console.log('this.exchangeRate',this.exchangeRate)
       })
       getConversionRate_frommaster({ isoCode: this.data.fields.CurrencyIsoCode.value })
       .then((result) => {
          this.conrate = result;
       })

       var address='';
       if(data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value!=null){
            if(data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.Street__c.value!=null){
              address=data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.Street__c.value;
            }
            if(data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.Postal_Code__c.value!=null){
              address=address+' '+data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.Postal_Code__c.value;
            }
            if(data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.City__c.value!=null){
              address=address+' '+data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.City__c.value;
            }
            if(data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.Country__c.displayValue!=null){
              address=address+' '+data.fields.Ship_to_Party__r.value.fields.Partner_Account__r.value.fields.Country__c.displayValue;
            }
       }
       this.shipToAddress=address;
    } else if (error) {
      console.log(error);
      this.error = error;
    }
  }

  @track defaultPriceBookId;
  @track currencyCode;
  @track exchangeRate;
  @track paymentTerms;
  @track paymentTermsDisplayValue='';
  @track IncoTerms;
  @track IncoTermsRemarks;
  @track salesDistrict='';
  @track salesOffice;
  @track salesGrp;
  @track conrate='';
  @track tempPaymentTerm={};
  @track shipToAddress='';

  @wire(getRecord, { recordId: "$accountValue", fields: ['Account.Street__c','Account.Postal_Code__c','Account.City__c','Account.State__c','Account.Sales_District__c','Account.Country__c','Account.Plant_Code__c','Account.Price_Book__c', 'Account.CurrencyIsoCode', 'Account.Terms_of_Payment__c', 'Account.Other_Payment_Terms__c', 'Account.Inco_Term_1__c', 'Account.Inco_Term_2__c', 'Account.Sales_District__c','Account.Sales_office__c','Account.Sales_Group__c'] })
  acc({ error, data }) {
    console.log('=====>  accountValue change call',JSON.stringify(data));
    if(this.recordId==''){
    if (data) {
      console.log('==> accountValue change call',JSON.stringify(data));
      this.defaultPriceBookId = data.fields.Price_Book__c.value;
      this.currencyCode = data.fields.CurrencyIsoCode.value;
      if(this.paymentTermsDisplayValue =='')
      {
        if(data.fields.Terms_of_Payment__c.value !=null){
          this.tempPaymentTerm=this.PaymentPicklistValues.find(row => row.value.toLowerCase() == data.fields.Terms_of_Payment__c.value.toLowerCase())
          this.paymentTermsDisplayValue =this.tempPaymentTerm.label;
          this.paymentTerms =this.tempPaymentTerm.value;
        }
      }
      

      this.IncoTerms = data.fields.Inco_Term_1__c.value;
      this.IncoTermsRemarks = data.fields.Inco_Term_2__c.value;
      this.plantCode=data.fields.Plant_Code__c.value;
      if(this.plantCode!=''){
        this.isPlant=false;
        setTimeout(() => {
          this.isPlant = true;
        }, 300);
      }
      this.salesOffice = data.fields.Sales_office__c.value;
      this.salesGrp = data.fields.Sales_Group__c.value;
      
      getConversionRate({ isoCode: this.currencyCode })
        .then((result) => {
          this.exchangeRate = result.ConversionRate;
        })
        getConversionRate_frommaster({ isoCode: this.currencyCode })
        .then((result) => {
           this.conrate = result;
        })
      this.salesDistrict = data.fields.Sales_District__c.value;
      this.salesDistrictDisplayValue = data.fields.Sales_District__c.displayValue;
      this.countrySelected = data.fields.Country__c.value;
      this.countrySelectedDisplayValue = data.fields.Country__c.displayValue;
    } else if (error) {
      console.log('error ',error);
    }
    }
  }

  @wire(getRecord, { recordId: "$shipToID", fields: ['Account.Street__c','Account.Postal_Code__c','Account.City__c','Account.State__c','Account.Country__c'] })
  shipTo({ error, data }) {
    // console.log('=====>  accountValue change call',data);
    if (data) {
      console.log('==> shipToID change call',JSON.stringify(data));
      var address='';
      if(data.fields.Street__c!=null){
        address=data.fields.Street__c.value;
      }
      if(data.fields.Postal_Code__c.value!=null){
        address=address+' '+data.fields.Postal_Code__c.value;
      }
      if(data.fields.City__c.value!=null){
        address=address+' '+data.fields.City__c.value;
      }
      if(data.fields.State__c.value!=null){
        address=address+' '+data.fields.City__c.value;
      }
      if(data.fields.Country__c.value!=null){
        address=address+' '+data.fields.Country__c.displayValue;
      }

      this.shipToAddress=address;
    } else if (error) {
      console.log(error);
    }
  }

  @track isLoaded=false;
  connectedCallback() {
    this.showSpinner = true;
    this.fetchPicklistFields('Opportunity','Country__c');
    this.fetchPicklistFields('Opportunity','Sales_District__c');
    this.fetchPicklistFields('Opportunity','Payment_Terms__c');
    this.getSalesOrganization();
    // console.log('====> recordId',this.recordId);
    if (this.recordId != '' && this.recordId != null) {
      this.showRemainingFieldsFlag = true;
      this.buttonLabel = 'Update Enquiry';
      this.isCurrencyAllowToEdit=true;
      this.isShowModal=false;
    }
    if(this.enqName==''){
      var countOpp=0;
      getEnquiryCount().then((res)=>{
        countOpp=res+1;
        const currentDate = new Date();
        const dt = 'ENQ-'+currentDate.getDate() + '-' + (currentDate.getMonth() + 1) + '-' + currentDate.getFullYear()+'-'+countOpp;
        this.enqName=dt;
      })
    }
  }

  @track CountryPicklistValues='';
  @track regionPicklistValues='';
  @track PaymentPicklistValues='';
  fetchPicklistFields(objectApiName,fieldApiName) {
    getPicklistFieldValues({
      objectName : objectApiName,
      fieldName : fieldApiName,
  })
  .then((result) => {
      // console.log('fetchPicklistFields' ,result);
      if(fieldApiName == 'Country__c'){
        this.CountryPicklistValues = [
          {
              "label": "--None--",
              "value": ""
          },
          ...result
      ];
      // console.log('CountryPicklistValues == >',this.CountryPicklistValues);
      this.isLoaded=true;
      }

      if(fieldApiName == 'Sales_District__c'){
        this.regionPicklistValues = [
          {
              "label": "--None--",
              "value": ""
          },
          ...result
      ];
      // console.log('regionPicklistValues == >',this.regionPicklistValues);
      this.isLoaded=true;
      }

      if(fieldApiName == 'Payment_Terms__c'){
        this.PaymentPicklistValues = [
          {
              "label": "--None--",
              "value": ""
          },
          ...result
      ];
      // console.log('PaymentPicklistValues == >',this.PaymentPicklistValues);
      }
      
  })
  .catch((error) => {
     console.error(error);
  });
}
handleReset(){
  this.salesDistrict='';
  this.salesDistrictDisplayValue='';
  this.countrySelected=''
  this.countrySelectedDisplayValue='';
  this.shipToPartyId='';
  this.shiptopartyCode='';
  this.shipToPartyIdDisplayValue='';
  this.accountValue='';
  this.accountValueDisplayValue='';
  this.showRemainingFieldsFlag=false;
  window.location.reload();
}
handleSearch(){
  // if(this.accountValue !=''){
    if(this.shipToPartyId!=''){
    this.getAddressInfoJs(this.shipToPartyId);
    }
    this.getAccount();
    this.showRemainingFieldsFlag=true;
  // }else{
  //   this.showToast('Warning ', 'Sold to party is required , please select sold to party');
  // }
}

  handleSuccess(event) {
    this.recordId = event.detail.id;

    if (this.buttonLabel != 'Update Enquiry') {
      this.showToast('Success', 'A New Enquiry Record has been created');
      createPartnerFunction({ accId: this.accountValue, enqId: event.detail.id })
        .then((res) => { console.log('res', res); })
    } else {
      this.showToast('Success', 'Enquiry Record has been updated');
    }

    this.navigateToRecordPage();
  }

  handleError(event) {
    // console.log("handleError event");
    console.log('==========> ', JSON.stringify(event.detail));
  }


  navigateToRecordPage() {
    console.log('enqId ** ', this.recordId);
    this[NavigationMixin.Navigate]({
      type: 'standard__recordPage',
      attributes: {
        recordId: this.recordId,
        objectApiName: 'Opportunity',
        actionName: 'view'
      }
    });
  }

  cancel_navigateToRecordPage() {
    this[NavigationMixin.Navigate]({
      type: 'standard__objectPage',
      attributes: {
        objectApiName: 'Opportunity',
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
      // console.log("Program by stdid:>>>", JSON.stringify(data));
      this.salesOrgOptions = JSON.parse(data);
      var res=JSON.parse(data);
      res.forEach(element => {
        if(element.label.includes('Export')){
          this.salesOrgValue=element.value;
        }
      });
      this.getDistributionChannel();
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 1");
    })
  }

  getDistributionChannel() {
    this.showSpinner = true;
    getDistributionChannel({
    }).then((data) => {
      // console.log("Program by stdid:>>>", JSON.parse(data));
      this.distriChanOptions = JSON.parse(data);
      var res=JSON.parse(data);
      res.forEach(element => {
        if(element.label.includes('Export')){
          this.distriChanValue=element.value;
        }
      });
      this.getDivision();
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 2");
    })
  }



  getDivision() {
    this.showSpinner = true;
    getDivision({
    }).then((data) => {
      // console.log("Program by stdid:>>>", JSON.parse(data));
      this.divisionOptions = JSON.parse(data);
      // this.divisionValue = 'None';
      var res=JSON.parse(data);
      res.forEach(element => {
        if(element.label.includes('Export')){
          this.divisionValue=element.value;
        }
      });
      this.getShipToAccount();
      this.getAccount();
      this.showSpinner = false;
    }).catch((error) => {
      console.log("Error 3");
    })
    this.plantfilterResult = " Sales_Org_Code__c = '" + this.salesOrgValue + "' and Distribution_Channel__c = '" + this.distriChanValue + "'";
  }

  @track countrySelected='';
  @track countrySelectedDisplayValue='';
  handleCountryChange(event){
    // console.log('handleCountryChange ',this.countrySelected);
    // this.countrySelected=event.target.value;
    this.countrySelected=event.detail.value;
    this.countrySelectedDisplayValue=event.detail.Label;
     this.salesDistrict='';
    this.salesDistrictDisplayValue='';
    this.getShipToAccount();
  }

  @track salesDistrictDisplayValue='';
  handleRegion(event) {
    // this.salesDistrict = event.target.value;
    this.salesDistrict = event.detail.value;
    this.salesDistrictDisplayValue = event.detail.Label;
    this.salesDistrict='';
    this.salesDistrictDisplayValue='';
    this.getShipToAccount();
    
  }
  
  getShipToAccount(){
    //this.showSpinner = true;
    //  console.log('JSON.parse(data) ',JSON.stringify(data));
      console.log('JSON.parse(data) ',this.salesOrgValue);
      console.log('JSON.parse(data) ',this.distriChanValue);
      console.log('JSON.parse(data) ',this.divisionValue);
      console.log('JSON.parse(soldToParty) ',this.accountValue);
    getShipToAccount({
      salesOrg: this.salesOrgValue,
      distribChannel: this.distriChanValue,
      division: this.divisionValue,
      countrySel:this.countrySelected,
       region:this.salesDistrict 
    }).then((data) => {
      this.ShipToaccountOptions = JSON.parse(data);
      console.log('ShipToaccountOptions ',JSON.stringify(this.ShipToaccountOptions));

      // if(this.ShipToaccountOptions.length ==1){
      //       this.shipToPartyId = this.ShipToaccountOptions[0].value;
      //       this.shipToPartyIdDisplayValue=this.ShipToaccountOptions[0].label;
      //       this.shipToID=this.ShipToaccountOptions[0].value;
      // }
    }).catch((error) => {
      console.log("Error 4",error);
    })
  }

@track accountValueDisplayValue='';
  getAccount() {
    this.showSpinner = true;
    // console.log('this.data ', JSON.stringify(this.data));
    if (this.data != null) {
      this.salesOrgValue = this.data.fields.Sales_Organisation__c.value;
      this.distriChanValue = this.data.fields.Distribution_Channel__c.value;
      this.divisionValue = this.data.fields.Division__c.value;
      this.accountValue = this.data.fields.AccountId.value;
      this.accountValueDisplayValue = this.data.fields.Account.displayValue;
      this.ContactId = this.data.fields.Contact_Name__c.value;
    }
    getAccount({
      salesOrg: this.salesOrgValue,
      distribChannel: this.distriChanValue,
      division: this.divisionValue,
      countrySel:this.countrySelected,
      region:this.salesDistrict ,
      shiptopartyCode:this.shipToCode,
      shipToPartyId : this.excludeShiptoParty
    }).then((data) => {
      this.accountOptions = JSON.parse(data);
      console.log('account response ',JSON.stringify(data));
      // console.log('JSON.parse(data) ',this.salesOrgValue);
      // console.log('JSON.parse(data) ',this.distriChanValue);
      // console.log('JSON.parse(data) ',this.divisionValue);
       if(this.accountOptions.length == 1){
        setTimeout(() => {
            this.accountValueDisplayValue =this.accountOptions[0].label;
            this.accountValue =this.accountOptions[0].value;
            console.log('OUTPUT : ',this.accountValue);
            this.contactfilterResult = "AccountId ='" + this.accountValue + "'";
            this.getPrimaryContactJs();
            //this.showRemainingFieldsFlag=true;
            
          }, 500);
      }
      if(this.accountOptions.length == 0){
        this.showToast('Warning ', 'No Sold to party found');
        this.showRemainingFieldsFlag=false;
      }
      if (this.data != null) {
         this.accountValue = this.data.fields.AccountId.value;
         this.accountValueDisplayValue = this.data.fields.Account.displayValue;
        //this.getAddressInfoJs();

      }
      setTimeout(() => {
        this.isContact = true;
        this.isPlant = true;
      }, 2000);
      this.showSpinner = false;
      
    }).catch((error) => {
      console.log("Error 4", error);
    })
  }
  @track shipToCode='';
  @track excludeShiptoParty='';
  getAddressInfoJs(accValue) {
    this.showSpinner = true;
    console.log('getAddressInfoJs call ',accValue);
    getAddressInfo({ accId: accValue })
      .then((result) => {
        console.log('result addess ',JSON.stringify(result));
        var res = JSON.parse(result);
        // this.showSpinner = false;
        if(res.length ==1){
          if(res[0].Address_Type__c == 'SH' || res[0].Address_Type__c=='Ship-to party')
            this.shipToPartyId = res[0].Id;
            this.excludeShiptoParty=res[0].Account__c;
            this.shipToCode=res[0].Partner_SAP_Code__c;
        }
        // res.forEach(element => {
        //   console.log('==> '+JSON.stringify(element));
        //   // if (element.Address_Type__c == 'Bill To') {
        //   if (element.Address_Type__c == 'SH' || element.Address_Type__c == 'BP' || element.Address_Type__c == 'Bill - to party'  || element.Address_Type__c=='Ship-to party') {
        //     this.billToPartyId = element.Id;
        //   }

        //   if (element.Address_Type__c == 'SH' || element.Address_Type__c == 'BP' ||  element.Address_Type__c == 'Bill - to party' || element.Address_Type__c=='Ship-to party') {
        //     this.shipToPartyId = element.Id;
        //     this.excludeShiptoParty=element.Account__c;
        //     this.shipToCode=element.Partner_SAP_Code__c;
        //   }
        // });
        // setTimeout(() => {
        //    this.getAccount();
        //   // this.addressInfo = true;
        //   //this.isContact = true;
        //   //this.isPlant = true;
        // }, 300);
        this.showSpinner=false;
        console.log('==> eeeee',this.shipToPartyId);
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

  @track shipToPartyIdDisplayValue='';
  @track shipToID='';
  handleShipToAccountChange(event){
    this.shipToID=event.detail.value;
    this.shipToPartyId = event.detail.value;
    this.shipToPartyIdDisplayValue = event.detail.Label;
    console.log('handleShipToAccountChange ',event.detail.value);
    if(event.detail.value!='' && event.detail.value !=null){
      this.getAddressInfoJs(this.shipToPartyId);
    }else{
      console.log('else ');
      this.shipToCode='';
      this.accountValueDisplayValue='';
      this.accountValue='';
      // this.showRemainingFieldsFlag=false;
      // this.getShipToAccount();
    }
  }

  handleAccountChange(event) {
    console.log('handleAccountChange ', event.detail.value);
    this.accountValue = event.detail.value;
    this.accountValueDisplayValue = event.detail.Label;
    if(this.accountValue!=null &&  this.accountValue!=''){
      // this.showRemainingFieldsFlag = true;
      this.contactfilterResult = "AccountId ='" + this.accountValue + "'";
      this.ContactId = this.contactfilterResult;
      this.getPrimaryContactJs();
      getSearchShipToAccount({
      soldToParty:this.accountValue
    }).then((data) => {
      this.ShipToaccountOptions = JSON.parse(data);
      console.log('ShipToaccountOptions ',JSON.stringify(this.ShipToaccountOptions));
      if(this.ShipToaccountOptions.length ==1){
            this.shipToPartyId = this.ShipToaccountOptions[0].value;
            this.shipToPartyIdDisplayValue=this.ShipToaccountOptions[0].label;
            this.shipToID=this.ShipToaccountOptions[0].value;
      }
    }).catch((error) => {
      console.log("Error 4",error);
    })
      
    }else{
      // this.showRemainingFieldsFlag=false;
      //this.getAccount();
    }
    
  }
  handleFocus(event){
    console.log(' this.accountValue ', this.accountValue);
    // if(this.accountValue!=null || this.accountValue!=''){
      this.getAccount();
    // }
  }

  handleShipToFocus(){
    // this.getShipToAccount();
  }
  getPrimaryContactJs(){
    getPrimaryContact({AccountId:this.accountValue})
    .then((res)=>{
      console.log('getPrimaryContactJs  : ',res);
      this.isContact=null;
      if(res!=null){
        this.ContactId=res;
      }
      setTimeout(() => {
        this.isContact=true;
        console.log('OUTPUT  this.ContactId : ',this.ContactId);
      },3000)
    })
  }
  

  handleFieldChange(event) {
    let selected = event.target.value;
    if (selected < 0) {
      // console.log("selected",selected);
      event.preventDefault();
    }
  }

  handlePaymentterms(event){
    // this.paymentTerms=event.detail.value;
    // this.tempPaymentTerm.value=event.detail.value;

    this.paymentTerms=event.detail.value;
    this.paymentTermsDisplayValue=event.detail.Label;
  }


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
  @track validateValidErrorMsg = '';
  @track validateValidToErrorMsg = '';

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
          this.errorData['Error_Valid_from__c'] = `Value must be ${dt} or Before.`;
        }
        if (inputFieldName == 'Required_Delivery_Date__c') {
          this.errorData['Error_Required_Delivery_Date__c'] = `The Required Delivery Date Should be greater than to the current Date. Please Check.`;
        }
        // if(inputFieldName == 'PO_Date__c'){
        //   this.errorData['Error_PO_Date__c'] = `Value must be ${dt} or later.`;
        // }
        // if(inputFieldName == 'Valid_To__c'){
        //   this.errorData['Error_Valid_To__c'] = `Value must be ${dt} or later.`;
        // }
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
        if (inputFieldName == 'Required_Delivery_Date__c') {
          this.errorData['Error_Required_Delivery_Date__c'] = '';
        }
        // if(inputFieldName == 'PO_Date__c'){
        //   this.errorData['Error_PO_Date__c'] ='';
        // }
        // if(inputFieldName == 'Valid_To__c'){
        //   this.errorData['Error_Valid_To__c'] ='';
        // }
      }
      console.log('------>', inputValue, currentDate)

    }
  }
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
  @track validTill = '';
  validateValidToInput(event) {
    console.log('========> ' + event.detail.value);
    this.validTill = event.detail.value;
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
        this.validateValidToErrorMsg = `The Valid To Date Should be greater than to the current Date. Please Check.`;

        // console.log('--->', inputValue, currentDate)
      } else {
        inputElement.classList.remove('slds-has-error');
        this.validateValidToErrorMsg = '';
        console.log('else--->', inputValue, currentDate)
      }
      // console.log('validTill', this.validTill);
    }
  }

  @track errorData = {
    Error_CloseDate: false,
    Error_Valid_from__c: false,
    Error_Required_Delivery_Date__c: false,
    Error_PO_Date__c: false,
    Error_Valid_To__c: false
  }

  handleFieldChange(event) {
   var inputFieldValue = event.target.value;
    var inputFieldName = event.target.fieldName;
  }

  handlecheck(event) {
    // console.log('handlecheck call ',this.template.querySelector("[data-id='Ship_to_Party__c']").value);
    var res = this.template.querySelector("[data-id='Valid_To__c']").value;
    // this.paymentTerms = this.tempPaymentTerm.value;
    // console.log('reswwwwwwwww ', res);
    if (res == null) {
      this.validateValidToErrorMsg='Please Fill out this field';
      event.preventDefault();
    }else {
      this.validateValidToErrorMsg='';
    }
    

  }
  handleSubmit(event) {
    console.log('handleSubmit call ');
    if(this.plantCode==''){
      this.errorData['Error_Plant_Code__c'] = 'Please fill out this field';
      event.preventDefault();
    }

    // const { name, value } = event.target;
    // var inputFieldValue = event.target.value;
    // var inputFieldName = event.target.fieldName;

    
    // const inputFields = this.template.querySelectorAll('lightning-input-field');
    // const inputnormalFields = this.template.querySelectorAll('lightning-input');
    // var isError = [];
    // if (inputFields) {
    //   inputFields.forEach(field => {
    //     //  //console.log('field.fieldName ',field.fieldName, field.value); 
    //     if (field.fieldName == 'Inco_Remark__c' || field.fieldName == 'Inco_Terms__c' || field.fieldName == 'Plant_Code__c' || field.fieldName == 'Contact_Name__c' || field.fieldName == 'Port_of_Destination__c' || field.fieldName == 'Valid_To__c'
    //       // ||  field.fieldName == 'Nationality__c' || field.fieldName == 'Email__c' || field.fieldName == 'Passport_No__c' || field.fieldName == 'Emirate_Id__c' || field.fieldName == 'RERA_Card_No__c' || field.fieldName == 'RERA_Card_Expiry_Date__c' ||
    //       //   field.fieldName == 'Visa_Expiry_Date__c' || field.fieldName == 'roles_selection__c'
    //     )
    //       // field.fieldValue='';
    //       console.log('field.fieldName ', field.fieldName);
    //     if (field.value.length == 0) {
    //       this.errorData['Error_' + field.fieldName] = `Please Check.`;
    //       isError.push(field.value);

    //     } else {
    //       this.errorData['Error_' + field.fieldName] = ``;
    //     }


    //   });
    //   console.log('errorData', isError.length);
    //   if (isError.length > 0) {
    //     event.preventDefault();
    //   }
    // }


    // const inputElement = this.template.querySelector('.text-input');
    // // console.log('inputElement', inputElement);
    // if (inputElement) {

    //   var IncoTermsRemarks = event.target.value;
    //   console.log('inputFieldValue--->>', IncoTermsRemarks)
    //   if (IncoTermsRemarks == '') {
    //     console.log('inputFieldValue--->>', IncoTermsRemarks)
    //     inputElement.classList.add('slds-has-error');
    //     if (inputFieldName == 'Inco_Remark__c') {
    //       this.errorData['Error_IncoRemark'] = `Please Check.`;
    //       event.preventDefault();
    //     }
    //     else {
    //       inputElement.classList.remove('slds-has-error');
    //       if (inputFieldName == 'Inco_Remark__c') {
    //         this.errorData['Error_IncoRemark'] = '';
    //       }
    //     }
    //   }
    // }
  }

  // changeIncoRemarks(event) {
  //   //const inputElement = this.template.querySelector('.text-input');
  //   if (event.target.value) {
  //     //inputElement.classList.remove('slds-has-error');
  //     console.log(event.target.dataset.fieldName);
  //     if (event.target.dataset.fieldName == 'Inco_Remark__c') {
  //       this.errorData['Error_IncoRemark'] = '';
  //     }
  //   }


  // }
  handleCurrencyChange(event){
    this.currencyCode = event.target.value;
    getConversionRate({ isoCode: this.currencyCode })
        .then((result) => {
          this.exchangeRate = result.ConversionRate;
        })
        getConversionRate_frommaster({ isoCode: this.currencyCode })
        .then((result) => {
           this.conrate = result;
        })
  }

  @track isShowModal=true;
  @track DocumentType=''
  value = '';

    get options() {
        return [
            { label: 'Exports', value: 'ZEIN' },
            { label: 'Merchant Exports', value: 'ZMIN' },
        ];
    }
    handleDocumentType(event){
      this.DocumentType = event.target.value;
      console.log('this.DocumentType ',this.DocumentType);
      this.isShowModal=false;
    }

}