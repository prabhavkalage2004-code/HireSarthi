public class AfterInsertHandlerCase {
    
    
    public static void  populateLatestCaseNum(List<Case> cslist)
    {
        List<Account> acclist=new List<Account>();
        for(Case cs:cslist)
        {
            Account acc=new Account();
            if(cs.AccountId!=null)
            {
                acc.Id=cs.AccountId;
                acc.Latest_Case_Number__c = Decimal.valueOf(cs.CaseNumber);
                acclist.add(acc);
                
            }
            
        }
        
        if(!acclist.isEmpty())
        {
            Update acclist;
        }
    }

}