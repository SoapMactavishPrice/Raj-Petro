import { LightningElement, track, wire, api } from "lwc";
import findRecords from "@salesforce/apex/LookupComponentController.findRecords";
import fetchDefaultRecord from "@salesforce/apex/LookupComponentController.fetchDefaultRecord";

export default class LookupComponent extends LightningElement {
    @track recordsList;
    @track searchKey = "";
    @api selectedValue;
    @api selectedData = {};
    @api selectedRecordId;
    @api objectApiName;
    @api fieldName;
    @api returnFields;
    @api displayFields;
    @api queryFields = null;
    @api filter = '';
    @api sortColumn = '';
    @api maxResults = '';
    @api iconName;
    @api showIcon = false;
    @api lookupLabel;
    @track message;
    @api recdataid;
    @api rowid;
    @api index;
    @api index_x;
    @api index_y;
    @api defaultRecordId = '';
    @api disabled = false;
    @api searchWithMiddle = false;
    @track displayFieldsList = [];
    @track isPlant = false;

    connectedCallback() {
        console.log('connectedCallback');
        if (this.objectApiName == 'Plant_Code__c') {
            this.isPlant = true;
        }

        if (this.displayFields != null && this.displayFields != '') {
            this.displayFieldsList = this.displayFields.split(',');
        }
        console.log('this.objectApiName ', this.objectApiName);

        this.handleDefaultRecordIdUpdate();
    }

    @api
    reset() {
        this.defaultRecordId = '';
        this.searchKey = '';
        this.handleDefaultRecordIdUpdate();
    }

    handleDefaultRecordIdUpdate() {
        if (this.defaultRecordId != '') {
            fetchDefaultRecord({ recordId: this.defaultRecordId, 'sObjectApiName': this.objectApiName, returnFields: this.returnFields })
                .then((result) => {
                    console.log('result : ', this.objectApiName, JSON.stringify(result));
                    if (result != null) {
                        //this.selectedRecord = result;
                        this.selectedRecordId = result.Id;
                        if (this.isPlant) {
                            this.selectedValue = result.Name + '-' + result.Plant_Code_Name__c;
                        } else {
                            this.selectedValue = result.Name;
                        }

                        this.selectedData = JSON.parse(JSON.stringify(result));
                        this.searchKey = "";
                        this.onSeletedRecordUpdate();
                        //this.handelSelectRecordHelper(); // helper function to show/hide lookup result container on UI
                    }
                })
                .catch((error) => {
                    this.error = error;
                    this.selectedRecord = {};
                });
        } else {
            console.log('blank else connected');
            this.removeRecordOnLookup();
            // this.getLookupResult();
        }
    }

    // render(){
    //   console.log('I am child render');
    // }

    @api
    showMessage(strString) {
        //alert(strString.toUpperCase());
        console.log('showmessage');
        this.defaultRecordId = strString;
        console.log('defaultRecordId', this.defaultRecordId);
        this.connectedCallback();
    }

    renderedCallback() {
        // console.log('This is From child component rendered callback'); 
    }

    onLeave(event) {
        console.log('OUTPUT : onLeave call');
        setTimeout(() => {
            this.searchKey = "";
            this.recordsList = null;
        }, 300);
    }

    onRecordSelection(event) {
        console.log('OUTPUT : onRecordSelection call');
        this.selectedRecordId = event.target.dataset.key;
        this.selectedValue = event.target.dataset.name;
        this.selectedData = this.recordsList.filter(function (item) { return item.Id == event.target.dataset.key; })[0];
        // console.log('OUTPUT selectedData: ',JSON.stringify(this.selectedData));
        // console.log('OUTPUT selectedData: ',JSON.stringify(this.recordsList));
        // console.log('OUTPUT selectedData: ',JSON.stringify(event.target.dataset.name));

        // console.log('OUTPUT : ',this.selectedData.hasOwnProperty('SAP_Doc_no__c'));
        if (this.objectApiName == 'Order') {
            if (this.selectedData.hasOwnProperty('SAP_Doc_no__c')) {
                // console.log('OUTPUT : ',this.selectedData.SAP_Doc_no__c);
                this.selectedValue = this.selectedData.SAP_Doc_no__c
                // console.log('OUTPUT : this.selectedData[0].SAP_Doc_no__c ',this.selectedData.SAP_Doc_no__c);
            }
        }
        // this.searchKey = "";
        this.onSeletedRecordUpdate();
    }

    handleKeyChange(event) {
        const searchKey = event.target.value;
        this.searchKey = searchKey;
        this.getLookupResult();
    }

    handleIconClick(event) {
        console.log('handleIconClick');
        this.searchKey = '';
        this.getLookupResult();
    }

    removeRecordOnLookup(event) {
        this.searchKey = "";
        this.selectedValue = null;
        this.selectedRecordId = null;
        this.selectedData = null;
        this.recordsList = null;
        console.log('removeRecordOnLookup call');
        this.onSeletedRecordUpdate();
    }

    getLookupResult() {
        // console.log('this.searchKey ',this.searchKey);
        findRecords({ searchKey: this.searchKey, objectName: this.objectApiName, recdataid: this.recdataid, returnFields: this.returnFields, queryFields: this.queryFields, displayFields: this.displayFields, filter: this.filter, sortColumn: this.sortColumn, maxResults: this.maxResults, searchWithMiddle: (this.searchWithMiddle == 'true') })
            .then(result => {
                console.log('findRecords ', JSON.stringify(result));
                if (result.length === 0) {
                    this.recordsList = [];
                    this.message = "No Records Found";
                } else {

                    let vData = JSON.parse(JSON.stringify(result));
                    console.log('findRecords ', JSON.stringify(vData));
                    if (this.displayFields != null && this.displayFields != '') {
                        let vDf = this.displayFields.split(',').map(e => e.trim());
                        vData.forEach((e, i) => {
                            e.c__col1 = e[vDf[0]];
                            e.c__col2 = e[vDf[1]];
                            e.c__col3 = e[vDf[2]];
                            e.c__col4 = e[vDf[3]];
                            e.c__col5 = e[vDf[4]];
                        });
                    }

                    this.recordsList = vData; //JSON.stringify(this.recordsList);
                    this.message = "";
                }
                this.error = undefined;
            })
            .catch(error => {
                console.log('error ', error);
                this.error = error;
                this.recordsList = undefined;
            });
    }

    onSeletedRecordUpdate() {
        console.log('onSeletedRecordUpdate call ');
        console.log('this.selectedRecordId  call ', this.selectedRecordId);
        // if(this.selectedRecordId !=null){
        const passEventr = new CustomEvent("recordselection", {
            detail: {
                selectedRecordId: this.selectedRecordId,
                selectedValue: this.selectedValue,
                selectedData: this.selectedData,
                rowid: this.rowid,
                index: this.index,
                index_x: this.index_x,
                index_y: this.index_y
            }
        });
        this.dispatchEvent(passEventr);
        // }

    }
}