import { LightningElement, track } from 'lwc';
import search from '@salesforce/apex/AccountLookupController.search';

export default class AccountLookup extends LightningElement {
    @track results = [];
    @track error;

    // Fires on every keystroke in the search box.
    handleSearch(event) {
        const term = event.target.value; // ← untrusted user input

        // Passes the raw term across the seam into Apex, which concatenates it
        // into a dynamic SOQL query. This is the LWC end of the injection path.
        search({ searchKey: term, sObjectApiName: 'Account' })
            .then((res) => {
                this.results = res;
                this.error = undefined;
            })
            .catch((err) => {
                this.error = err;
            });
    }
}
