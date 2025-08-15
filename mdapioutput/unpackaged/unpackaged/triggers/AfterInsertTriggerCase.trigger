trigger AfterInsertTriggerCase on Case (After insert) {
    
    if(Trigger.isinsert)
    {
        if(Trigger.isafter)
        {
           AfterInsertHandlerCase.populateLatestCaseNum(Trigger.new);
        }
    }

}