trigger UpdateCheckboxOnFileAddedUnderLead on ContentDocumentLink (after insert) {
   String tempParentId;

	Set<Id> setParentId = new Set<Id>();

	List<Lead> Expenselst = new List<Lead>();

 for (ContentDocumentLink cdl : trigger.new ) {

			tempParentId = cdl.LinkedEntityId;

			if (tempParentId.left(3) =='00Q') {

				System.debug('Debug : found 00Q');

				System.debug('Debug : content document id ' + cdl.ContentDocumentId );

				setParentId.add(cdl.LinkedEntityId);

			}

		}

	Expenselst = [select Id , HasFilesAttached__c from Lead where Id IN :setParentId];

	 For(Lead e : Expenselst)

	 {

		e.HasFilesAttached__c = True;

	 }

	 update Expenselst;
}