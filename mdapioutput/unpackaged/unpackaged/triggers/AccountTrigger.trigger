trigger AccountTrigger on Account (before insert) {
    
    if(Trigger.isinsert)
    {
        if(Trigger.isbefore){
            AccountHandler.updateRating(Trigger.new);
        }
    }

}