import { LightningElement, api,wire } from 'lwc';
import {
    NavigationMixin
} from 'lightning/navigation';
import {CurrentPageReference} from 'lightning/navigation';

export default class AddConditionQuoteNevigation extends NavigationMixin(LightningElement) {
    @api recordId;

    @wire(CurrentPageReference)
    getStateParameters(currentPageReference) {
        if (currentPageReference) {
            this.recordId = currentPageReference.state.recordId;
        }
    }
    connectedCallback() {
        console.log(this.recordId)
       var compDefinition = {
            componentDef: "c:addConditionOnQuote",
            attributes: {
                propertyValue: this.recordId
            }
        };
        console.log(compDefinition);
        // Base64 encode the compDefinition JS object
       var encodedCompDef = btoa(JSON.stringify(compDefinition));
        this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes: {
                url: '/one/one.app#' + encodedCompDef
            }
        });
    }
}