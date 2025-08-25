@isTest
private class ScheduleGLRateAPICls_Test {

    static testMethod void myTestMethod() {        
         test.starttest();
        Datetime dt1 = system.today();
        String formattedDate1 = dt1.format('dd-MMM-YYYY');
        ScheduleGLRateAPICls myClass = new ScheduleGLRateAPICls();
         String chron = '0 0 23 * * ?';        
         system.schedule('Test Sched', chron, myClass);
         test.stopTest();
    }
}