# Test Cases — Prototype Validation

| ID | Test | Steps | Expected | Result |
|---|---|---|---|---|
| TC-01 | Log a new lead | As a salesperson, submit "New Lead" for an available vehicle | Lead appears in "Leads" with status Open, assigned to current user | Pass |
| TC-02 | Book test drive for available vehicle | Book a test drive against an Open lead with an available vehicle | Test drive appears in "Scheduled test drives" | Pass |
| TC-03 | Block test drive for sold vehicle | Attempt to book a test drive where the lead's vehicle status is Sold | System blocks with an error message | Pass |
| TC-04 | Record a sale | Record a sale against an Available vehicle | Sale appears in records, vehicle status becomes Sold | Pass |
| TC-05 | Block double sale | Attempt to record a second sale on an already-Sold vehicle | System blocks with an error message | Pass |
| TC-06 | Related lead auto-converts | Record a sale for a vehicle with a matching Open lead for the same salesperson | Lead status updates to Converted | Pass |
| TC-07 | Role-based visibility | Switch to a Salesperson role | "Manager Reports" nav item hidden; Leads/Test Drives show only own records | Pass |
| TC-08 | Role-based visibility (manager) | Switch to Sales Manager | "Manager Reports" visible; Leads/Test Drives show all salespeople's records | Pass |
| TC-09 | Days-in-stock calculation | View Inventory for an unsold vehicle | Days in stock = today's date minus intake date | Pass |
| TC-10 | Ageing inventory flag | View a vehicle in stock over 60 days | Flagged with a warning indicator in Inventory and Manager Reports | Pass |

**Environment:** Manual testing in-browser against `frontend/index.html` (in-memory data store), cross-checked against the business rules in `docs/business-requirements.md` §7.

**Known limitation:** the prototype resets to seed data on page refresh — no persistent backend yet (see README, Future Improvements).
