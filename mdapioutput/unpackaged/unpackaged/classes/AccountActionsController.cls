public with sharing class AccountActionsController {
    @AuraEnabled
    public static Account createAccount(String name) {
        Account acc = new Account(Name = name);
        insert acc;
        return acc;
    }

    @AuraEnabled
    public static void deleteAccount(Id accId) {
        delete [SELECT Id FROM Account WHERE Id = :accId];
    }
}