public class AccountSummaryPrompt {

    @InvocableMethod(label='Soft Drink Orders'
                     description='Find Soft Drink for Account'
                     CapabilityType='PromptTemplateType://einstein_gpt__recordSummary')
    public static List<Response> getSoftDrinkData(List<Request> requests) {

        if (requests.size() != 1)
            throw new ListException('The requests list must contain one entry only');

        Account acc = requests[0].objectToSummarize;
        String responseData = '';

        // Fetch Soft Drink Orders
        List<Soft_Drink_Order__c> softDrinkOrders = [
            SELECT Id, Soft_Drink__r.Name, Quantity__c
            FROM Soft_Drink_Order__c 
            WHERE Account__c = :acc.Id
        ];

        if (softDrinkOrders.isEmpty()) {
            responseData += 'There are no Soft Drink Order records.\n';
        } else {
            for (Soft_Drink_Order__c drink : softDrinkOrders) {
                responseData += 'Soft Drink: ' + drink.Soft_Drink__r.Name +
                                ', Quantity: ' + drink.Quantity__c + '\n';
            }
        }

        // Fetch Cases
        List<Case> cases = [
            SELECT Id, Reason, Subject, Description
            FROM Case
            WHERE AccountId = :acc.Id
        ];

        if (cases.isEmpty()) {
            responseData += 'There are no Case records.\n';
        } else {
            for (Case ca : cases) {
                responseData += 'Case Details:\n' +
                                'Subject: ' + ca.Subject + '\n' +
                                'Reason: ' + ca.Reason + '\n' +
                                'Description: ' + ca.Description + '\n\n';
            }
        }

        // Return Response
        List<Response> responses = new List<Response>();
        Response res = new Response();
        res.Prompt = responseData.trim();
        responses.add(res);
        return responses;
    }

    public class Request {
        @InvocableVariable(required=true)
        public Account objectToSummarize;
    }

    public class Response {
        @InvocableVariable
        public String Prompt;
    }
}