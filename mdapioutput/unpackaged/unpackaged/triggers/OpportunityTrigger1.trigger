trigger OpportunityTrigger1 on Opportunity (before insert) {
    
    if(Trigger.isinsert)
    {
        if(Trigger.isbefore)
    {
        OpportunityHandler1.showError(Trigger.new);
    }
    }

}