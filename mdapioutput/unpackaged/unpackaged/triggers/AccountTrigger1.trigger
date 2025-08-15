trigger AccountTrigger1 on Account (before insert) {
    if(Trigger.isinsert)
    {
        if(Trigger.isbefore)
    {
        AccountHandler1.copyAddress(Trigger.new);
    }
    }

}