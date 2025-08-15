trigger LeadTrigger on Lead (before insert) {
    
    
    if(Trigger.isinsert)
    {
        if(Trigger.isbefore)
        {
           LeadHandler.DuplicateLeadError(Trigger.new); 
        }
    }

}