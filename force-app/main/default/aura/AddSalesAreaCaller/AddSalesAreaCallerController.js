({
    init : function(component, event, helper) {
        var pageReference = component.get("v.pageReference");var a = component.get("v.recordId");
        component.set("v.refRecordId", pageReference.state.c__refRecordId);
        component.set("v.sObjectName", pageReference.state.c__refsObjectName);
        console.log('HI FROM CALLER',JSON.parse(JSON.stringify(component.get("v.pageReference"))));
        console.log('HI FROM CALLER',component.get("v.recordId"));
    },
    reInit : function(component, event, helper) {
        console.log('This is fire');
        $A.get('e.force:refreshView').fire();
    }
    
})