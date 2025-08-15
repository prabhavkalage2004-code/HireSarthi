// Apex Class: AccountController.cls
public with sharing class AccountController {
    @AuraEnabled
    public static String createAccount(String accountName, String phone) {
        try {
            Account acc = new Account(Name = accountName, Phone = phone);
            insert acc;
            return 'Account created successfully with Id: ' + acc.Id;
        } catch (Exception e) {
            throw new AuraHandledException('Error: ' + e.getMessage());
        }
    }
}