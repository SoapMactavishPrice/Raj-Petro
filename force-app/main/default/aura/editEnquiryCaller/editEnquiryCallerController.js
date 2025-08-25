({
    init : function(component, event, helper) {
        console.log('===> component.get("v.recordId") ',component.get("v.recordId"));
        component.set("v.refRecordId", component.get("v.recordId"));
    }
})