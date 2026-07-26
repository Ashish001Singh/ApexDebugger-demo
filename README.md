# ApexDebugger — live demo

A tiny Salesforce project that exists to be **reviewed**. Every pull request is
automatically analysed by [ApexDebugger](https://github.com/Ashish001Singh/ApexDebugger),
which posts its findings as a comment — including bugs that live *across* the
LWC ↔ Apex boundary that single-file linters can't see.

## The showcase: `accountLookup`

A custom lookup component — a user types a search term, an LWC passes it to an
Apex controller, the controller runs a query. It's one of the most common
patterns in Salesforce, and the `accountLookup` here is written the **wrong**
way on purpose:

- `accountLookup.js` passes the raw user term across the seam into Apex.
- `AccountLookupController` is `without sharing`, has no CRUD/FLS enforcement,
  and concatenates that term (and the object name) straight into a dynamic
  SOQL string — no `escapeSingleQuotes`, no bind variable.

Open a PR that adds or edits this pair and ApexDebugger flags, in one comment:

- **cross-language injection** — user input → dynamic SOQL across the JS↔Apex seam
- **cross-language security risk** — an LWC calling an unenforced controller
- per-file governor / security / error-handling issues
- a **rollup summary** that ties them into a prioritized root-cause narrative

## How the review runs

`.github/workflows/apexdebugger.yml` checks out the ApexDebugger tool, runs it
against the files changed in the PR, and comments the result. It needs an
`OPENAI_API_KEY` secret set on this repo.

> This repository is a demonstration target. The vulnerable code is intentional —
> do not copy it into a real org.
