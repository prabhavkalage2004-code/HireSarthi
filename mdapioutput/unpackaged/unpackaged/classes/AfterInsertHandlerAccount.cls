public class AfterInsertHandlerAccount {
    
    public static void createRelatedContact(List<Account> accList) {
        List<Contact> conList = new List<Contact>();

        for (Account acc : accList) {
            if (acc.Id != null && acc.Name != null) {
                Contact con = new Contact();
                con.AccountId = acc.Id;
                con.FirstName = acc.Name + ' FN';
                con.LastName = acc.Name + ' LN';
                conList.add(con);
            }
        }

        if (!conList.isEmpty()) {
            insert conList;
        }
    }
}