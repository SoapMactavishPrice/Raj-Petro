/*******************************************************************************************
* ScheduleGLRateAPICls.class

* Author    :   Shashank
* Purpose   :   Schedule class for GLRateAPI
* Date      :   25/07/2022   
--------------------------------------------------------------------------------------------
Version     Date            Author          Remarks  
v1          2/22/2024      	Shashank
=======     ===========     ========        ======================
*******************************************************************************************/
global with sharing class ScheduleGLRateAPICls implements Schedulable {
    global void execute(SchedulableContext sc) {

        Date currentDate =System.today();
        String month =Datetime.now().format('MM');
        String day =Datetime.now().format('dd');
        String todayDate =currentDate.year()+''+month+''+day;

        RateAPICls.getConversionRate(todayDate);
    }
}