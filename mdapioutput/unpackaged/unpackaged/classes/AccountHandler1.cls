public class AccountHandler1 {
    
    public static void copyAddress(list<Account>acclist)
    {
        for(Account acc:acclist)
        {
            if(acc.CopyBillingToShipping__c==True)
            {
                  acc.ShippingCity=acc.BillingCity;
                  acc.ShippingCountry=acc.BillingCountry;
                  acc.ShippingPostalCode=acc.BillingPostalCode;
                  acc.ShippingState=acc.BillingState;
                  acc.ShippingStreet=acc.BillingStreet;

            }
        }
    }

}