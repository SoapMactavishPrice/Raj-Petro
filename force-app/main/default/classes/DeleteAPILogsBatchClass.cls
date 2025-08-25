public class DeleteAPILogsBatchClass implements Database.Batchable<sObject>{
public Database.QueryLocator start(Database.BatchableContext context){
// Query all API Logs records created in the last Month 
String GetInvoices = 'Get Invoices';
String deliveryOrderAPI = 'deliveryOrder API';
    String query = 'SELECT ID, CreatedDate, Log_Name__c FROM API_log__c WHERE CreatedDate < LAST_N_DAYS:30 AND (Log_Name__c=:GetInvoices OR Log_Name__c=:deliveryOrderAPI) Order BY CreatedDate DESC limit 49999';
return Database.getQueryLocator(query);
}
public void execute(Database.BatchableContext context, List<API_log__c> scope){
// Delete the API Logs records in the current batch
        delete scope;
}
public void finish(Database.BatchableContext context){
// Execute any post-processing logic if needed
}
}