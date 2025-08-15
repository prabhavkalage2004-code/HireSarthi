trigger AfterInsertTriggerAccount1 on Account (After insert) {
    
    if(Trigger.isinsert)
    {
        if(Trigger.isafter)
        {
            AfterInsertHandlerAccount1.createContactOrOpp(Trigger.new);
        }
    }

}