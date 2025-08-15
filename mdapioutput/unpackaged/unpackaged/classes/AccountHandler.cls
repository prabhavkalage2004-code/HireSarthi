public class AccountHandler {
    public static void updateRating(List<Account>acclist)
    {
        for(Account acc:acclist)
        {
            if(acc.Industry!=null && acc.Industry=='Media')
            {
                acc.Rating='Hot';
            }
        }
        
    }

}