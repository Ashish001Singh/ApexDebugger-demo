/**
 * Backs the accountLookup LWC — a custom lookup that searches records as the
 * user types. Intentionally vulnerable: this is the "before" side of the
 * ApexDebugger demo. Do NOT ship anything like this.
 */
public without sharing class AccountLookupController {

    @AuraEnabled(cacheable=true)
    public static List<sObject> search(String searchKey, String sObjectApiName) {
        // ⚠️ searchKey and sObjectApiName both come straight from the LWC (user
        // input) and are concatenated into the query string with no
        // escapeSingleQuotes, no bind variable, and no CRUD/FLS enforcement.
        String query =
            'SELECT Id, Name FROM ' + sObjectApiName +
            ' WHERE Name LIKE \'%' + searchKey + '%\'';
        return Database.query(query);
    }
}
