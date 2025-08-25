global class GetInvoicesBatch_SC implements System.Schedulable, Database.Batchable<sObject>, Database.AllowsCallouts {

    global void execute(SchedulableContext sc) {
        database.executebatch(new GetInvoicesBatch_SC(), 1);
    }


  /*  global Database.QueryLocator start(Database.BatchableContext bc) {
         String query = 'SELECT Id ' +
                    'FROM Order ' +
            		'WHERE Level_3__c = true AND Status != \'Completed\' ';

        return Database.getQueryLocator(query);
    } */
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
         String query = 'SELECT Id ' +
                    'FROM Order ' +
            		'WHERE Status != \'Completed\' ';

        return Database.getQueryLocator(query);
    } 

    global void execute(Database.BatchableContext bc, List<Order> scope) {
        if(scope.size() > 1) {
            throw new CustomException('Please use batch size of 1');
        }

        IntegrationHandler.APICalloutGetInvoices(scope[0].Id);
    }

    global void finish(Database.BatchableContext bc) {
        System.debug('finish');
    }

}