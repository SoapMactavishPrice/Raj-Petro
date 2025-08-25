@isTest
private class ScheduleDeleteAPILogsBatchClass_Test {

    static testMethod void myTestMethod() {        
         test.starttest();
         ScheduleDeleteAPILogsBatchClass myClass = new ScheduleDeleteAPILogsBatchClass ();   
         String chron = '0 0 23 * * ?';        
         system.schedule('Test Sched', chron, myClass);
         test.stopTest();
    }
}