public class AfterInsert1HandlerContact_PlatformFlow {
    
    public static void LeadCreationPlatformflow(List<Contact>conlist)
    {
        for (Contact con:conlist)
        {
            Create_Lead__e evt=new Create_Lead__e();
            evt.First_Name__c=con.FirstName;
            evt.Last_Name__c=con.LastName;
            evt.Company__c=con.AccountId;
            EventBus.publish(evt);
            
        }
        
    }

}