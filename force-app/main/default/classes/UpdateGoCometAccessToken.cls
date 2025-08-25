public without sharing class UpdateGoCometAccessToken implements Metadata.DeployCallback {


    @future
    public static void updateCustomMetadata(String accessToken) {
        try {
            Metadata.CustomMetadata customMetadata = new Metadata.CustomMetadata();
            customMetadata.fullName = 'WebService_Setting__mdt.GoCometLiveTracking';
            customMetadata.label = 'GoCometLiveTracking';

            Metadata.CustomMetadataValue customField1 = new Metadata.CustomMetadataValue();
            customField1.field = 'Access_Token__c';
            customField1.value = accessToken;
            customMetadata.values.add(customField1);

            Metadata.DeployContainer mdContainer = new Metadata.DeployContainer();
            mdContainer.addMetadata(customMetadata);

            UpdateGoCometAccessToken callback = new UpdateGoCometAccessToken();

            Id jobId = Metadata.Operations.enqueueDeployment(mdContainer, callback);

            system.debug('jobId is ' + jobId);
        }
        catch (Exception e) {
            System.debug(e.getLineNumber() + ' - ' + e.getMessage());
        }
    }



    public void handleResult(Metadata.DeployResult result, Metadata.DeployCallbackContext context) {
        System.debug(result);
        System.debug(context);
        if(result.status == Metadata.DeployStatus.SUCCEEDED) {
            System.debug(' ===>'+ result);
        }
        else {
            System.debug(' ===> fail '+ result);
        }
    }


}