public class AfterInsertHandlerAccount1 {
    
    Public static void  createContactOrOpp(List<Account> acclist)
    {
        List<Contact> conlist=new List<Contact>();
        List<Opportunity> opplist=new List<Opportunity>();
        for(Account acc:acclist)
        {
            Contact con=new Contact();
            If(acc.Contact__c)
            {
                con.LastName='Last';
                con.AccountId=acc.Id;
                conlist.add(con);
            }
            
            Opportunity opp=new Opportunity();
            If(acc.Opportunity__c && acc.Active__c=='Yes')
            {
                opp.AccountId=acc.Id;
                opp.Name='opp1';
                opp.StageName='Prospecting';
                opp.CloseDate = System.today();
                opp.Amount = 1000;
                oppList.add(opp);
            }
            
            }
        
        if(oppList.size()>0)
            {
                insert oppList;
            }
            
            if(conList.size()>0)
            {
                insert conList;
            }
    }

}