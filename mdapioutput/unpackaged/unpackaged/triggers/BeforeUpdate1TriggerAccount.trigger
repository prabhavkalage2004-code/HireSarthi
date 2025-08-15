trigger BeforeUpdate1TriggerAccount on Account (before update) {
    
    if(Trigger.isUpdate)
    {
        if(Trigger.isBefore)
        {
            BeforeUpdate1HandlerAccount.updateDescription(Trigger.new,Trigger.oldMap);
            
        }
    }

}