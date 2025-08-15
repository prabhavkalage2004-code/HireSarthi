trigger AfterInsert1TriggerContact_PlatformEventTriggerFlow on Contact (before insert) {
    
    if(Trigger.isinsert)
    {
        if(Trigger.isafter)
        {
            AfterInsert1HandlerContact_PlatformFlow.LeadCreationPlatformflow(Trigger.new);
        }
    }
    

}