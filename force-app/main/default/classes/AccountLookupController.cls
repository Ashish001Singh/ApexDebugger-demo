/**
 * Backs the accountLookup LWC — a custom lookup that searches accounts as the
 * user types. Secure version: sharing enforced, user input bound (not
 * concatenated), and access enforced with WITH USER_MODE.
 */
public with sharing class AccountLookupController {

    @AuraEnabled(cacheable=true)
    public static List<Account> search(String searchKey) {
        // Bind the user input as a value — it never enters the query string,
        // so it cannot be injected. Static SELECT means no dynamic FROM either.
        String pattern = '%' + searchKey + '%';
        return [
            SELECT Id, Name
            FROM Account
            WHERE Name LIKE :pattern
            WITH USER_MODE
        ];
    }
}
