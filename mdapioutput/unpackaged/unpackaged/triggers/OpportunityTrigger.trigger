trigger OpportunityTrigger on Opportunity (before insert) {
    
    if(Trigger.isinsert){
        if(Trigger.isbefore)
        {
            OpportunityHandler.updateDescription(Trigger.new);
        }
    }

}