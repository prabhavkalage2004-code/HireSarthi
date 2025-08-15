trigger AfterInsertTriggerAccount on Account (After insert) {
    
    if(Trigger.isinsert){
        if(Trigger.isafter)
        {
            AfterInsertHandlerAccount.createRelatedcontact(Trigger.new);
        }
    }
    

}