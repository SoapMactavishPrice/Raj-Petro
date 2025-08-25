global class ScheduleDeleteAPILogsBatchClass implements Schedulable {
   global void execute(SchedulableContext sc) {
      DeleteAPILogsBatchClass b = new DeleteAPILogsBatchClass(); 
      Database.executeBatch(b);
   }
}