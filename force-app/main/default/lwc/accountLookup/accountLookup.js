import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import search from '@salesforce/apex/AccountLookupController.search';

export default class AccountLookup extends LightningElement {
    @track results = [];

    // Fires on every keystroke in the search box.
    handleSearch(event) {
        const term = event.target.value;

        // The controller binds this value into the query, so it can't be
        // injected. Errors are surfaced to the user via a toast.
        search({ searchKey: term })
            .then((res) => {
                this.results = res;
            })
            .catch((error) => {
                this.dispatchEvent(
                    new ShowToastEvent({
                        title: 'Search failed',
                        message: error?.body?.message ?? 'Please try again.',
                        variant: 'error'
                    })
                );
            });
    }
}
