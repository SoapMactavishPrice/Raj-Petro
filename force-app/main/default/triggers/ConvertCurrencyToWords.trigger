trigger ConvertCurrencyToWords on Proforma_Invoice__c (before insert, before update) {

 /*   for (Proforma_Invoice__c c : Trigger.new) {
        if (c.Total_Value__c != null && c.Total_Value__c >= 0) {
         
            Long n = c.Total_Value__c.longValue();
            string amo = ConvertCurrencyToWords.english_number(n);
            string amo1 = amo.remove(',');
            c.Amount_in_Words__c = amo1;
        } else {
            c.Amount_in_Words__c = null;
        }
    }
} */

/*  NumberTOWordConvertion ntoWord = new NumberTOWordConvertion();

    For(Proforma_Invoice__c T : trigger.new){

        if(T.Total_Value__c>0){

         String numbertoWord = ntoWord.getNumberTOWordConvertion(T.Total_Value__c);

         T.Amount_in_Words__c = numbertoWord;

          

        }

    } */
    
    CurrencyToWords ntoWord = new CurrencyToWords();

    For(Proforma_Invoice__c T : trigger.new){

        if(T.Total_Value__c>0){

       //  String numbertoWord = ntoWord.CurrencyToWordsFormat(T.Total_Value__c);
        String numbertoWord = ntoWord.CurrencyToWordsFormat(T.FOB__c);
         T.Amount_in_Words__c = numbertoWord;

          

        }

    } 

}