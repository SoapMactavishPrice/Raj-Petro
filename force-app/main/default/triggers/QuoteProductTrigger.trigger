trigger QuoteProductTrigger on QuoteLineItem (before delete) {
    if(Trigger.isdelete)
    {
      QuoteLineItemTriggerHandler.DeleteQuoteLineRecord(Trigger.old);
    }
}