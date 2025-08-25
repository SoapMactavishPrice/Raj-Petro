public class OrderAutoApprovalHandler {
    public static void autoSubmitAndApprove(List<Order> orders) {
        List<Id> eligibleOrderIds = new List<Id>();
        Map<Id, Order> orderIdToOrderMap = new Map<Id, Order>();

        for (Order ord : orders) {
            // Only submit for 1st approval auto-approval if meets first process criteria
            if (ord.SBU1__c == 'AF' 
                && ord.Sales_Organisation__r != null 
                && ord.Sales_Organisation__r.Name == '2000'
                && ord.Level_1__c == false
                && ord.SBU_6_Backend__c == true
                && ord.Approval_Status__c != 'Approved'
                && ord.Level_2__c == false) {
                
                eligibleOrderIds.add(ord.Id);
                orderIdToOrderMap.put(ord.Id, ord);
                System.debug('Order eligible for 1st approval auto approval: ' + ord.Id);
            }
        }

        if (eligibleOrderIds.isEmpty()) {
            System.debug('No eligible orders for auto approval.');
            return;
        }

        List<Approval.ProcessSubmitRequest> approvalRequests = new List<Approval.ProcessSubmitRequest>();
        for (Id ordId : eligibleOrderIds) {
            Approval.ProcessSubmitRequest req = new Approval.ProcessSubmitRequest();
            req.setComments('Auto-submitted for approval.');
            req.setObjectId(ordId);
            // Do NOT skip entry criteria to avoid errors
            approvalRequests.add(req);
        }

        try {
            List<Approval.ProcessResult> approvalResults = Approval.process(approvalRequests);
            List<Order> ordersToUpdate = new List<Order>();

            for (Integer i = 0; i < approvalResults.size(); i++) {
                Approval.ProcessResult result = approvalResults[i];
                Id orderId = approvalRequests[i].getObjectId();

                if (result.isSuccess()) {
                    System.debug('Approval submission succeeded for Order ' + orderId);

                    Approval.ProcessWorkitemRequest approveRequest = new Approval.ProcessWorkitemRequest();

                    if (result.getNewWorkitemIds().size() > 0) {
                        Id workitemId = result.getNewWorkitemIds()[0];
                        approveRequest.setComments('Auto-approved by system.');
                        approveRequest.setAction('Approve');
                        approveRequest.setWorkitemId(workitemId);

                        Approval.ProcessResult approveResult = Approval.process(approveRequest);

                        if (approveResult.isSuccess()) {
                            System.debug('Auto-approval succeeded for Order ' + orderId);
                            Order ordToUpdate = new Order(Id = orderId, Level_1__c = true);
                            ordersToUpdate.add(ordToUpdate);
                        } else {
                            System.debug('Auto-approval failed for Order ' + orderId + ' with errors: ' + approveResult.getErrors());
                        }
                    } else {
                        System.debug('No workitem found to approve for Order ' + orderId);
                    }
                } else {
                    System.debug('Approval submission failed for Order ' + orderId + ' with errors: ' + result.getErrors());
                }
            }

            if (!ordersToUpdate.isEmpty()) {
                try {
                    update ordersToUpdate;
                    System.debug('Level_1__c updated to true for approved orders.');
                } catch (Exception e) {
                    System.debug('Error updating Level_1__c: ' + e.getMessage());
                }
            }
        } catch (Exception ex) {
            System.debug('Exception during approval process: ' + ex.getMessage());
        }
    }
}