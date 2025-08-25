({
    init : function(component, event, helper) {
        console.log('===> component.get("v.recordId") ',component.get("v.recordId"));
        component.set("v.refRecordId", component.get("v.recordId"));
        
        
        var defaultMessage = component.get("v.recordId");

        var action = component.get("c.getRecordTypeName"); // referring to apex controller method.
        action.setParams({"recordId":defaultMessage});
		console.log('test == > ');
        action.setCallback(this, function (response) { 
            var state = response.getState();
            console.log('state == > ',response.getReturnValue());
            if (state === 'SUCCESS') {
                var result = response.getReturnValue();
                if(result=='Export'){
                    component.set('v.isExport', true); // setting attribute value with the fetched results.
                }else{
                    component.set('v.isDomestic', true); // setting attribute value with the fetched results.
                }
                
                // Code when Success
            } else if (state === 'INCOMPLETE') {
                // Code when Imcomplete
            } else if (state === 'ERROR') {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " + errors[0].message);
                    }
                } else {
                        console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action); // Invoking the action
    }
})