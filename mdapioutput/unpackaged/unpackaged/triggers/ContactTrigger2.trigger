trigger ContactTrigger2 on Contact (before insert) {
    if (Trigger.isBefore && Trigger.isInsert) {
        contactHandler2.validateAccountAnnualRevenue(Trigger.new);
    }
}