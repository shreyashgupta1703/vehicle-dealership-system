# Business Requirements Document
## Vehicle Dealership Management System

### 1. Project Overview
A mid-sized vehicle dealership (new and pre-owned) currently manages inventory in a spreadsheet, tracks leads on paper or in a notebook, and has no formal way to measure salesperson performance or how long vehicles sit in stock before selling. This project delivers a management system covering inventory, leads, test drives, and sales, with reporting to support both sales operations and dealership management.

### 2. Business Problem
| Issue | Impact |
|---|---|
| Inventory tracked in spreadsheets | Stock levels and vehicle status (available/reserved/sold) go out of date |
| Leads tracked informally (notebook/WhatsApp) | Leads go cold with no structured follow-up |
| No test-drive booking system | Double-bookings, no record of who test-drove what |
| No visibility into days-in-stock | Ageing inventory isn't flagged for markdown/promotion |
| No salesperson performance tracking | Management can't see conversion rates or who needs coaching |
| Manual finance-status tracking | Deals get delayed because finance application status isn't visible in one place |

### 3. Business Objectives
1. Give sales staff a single system to manage leads, test drives, and sales — no more notebooks.
2. Give management visibility into inventory ageing, so slow-moving stock gets flagged early.
3. Track the full sales pipeline from lead → test drive → sale, with conversion rates per stage.
4. Measure salesperson performance consistently (vehicles sold, revenue, lead conversion).

### 4. Stakeholders
| Stakeholder | Interest |
|---|---|
| Sales Manager | Pipeline visibility, team performance, inventory ageing |
| Salespeople | Manage their own leads and test drives, track their own sales |
| Dealership Owner/Executive | Revenue, inventory value, overall performance |
| Finance/Admin Clerk | Finance application status tracking |
| Customers | Faster response to enquiries, smoother test-drive booking (indirect beneficiary) |

### 5. Scope
**In scope:** Vehicle inventory, customer/lead management, test-drive bookings, salesperson assignment, sales recording, finance application status (tracked as a status field only — not full loan processing), basic reporting.

**Out of scope (Phase 1):** Actual credit/finance decisioning, trade-in valuation tools, service/workshop booking.

### 6. AS-IS Process (summary)
A walk-in or phone enquiry is noted in a notebook or WhatsApp by whichever salesperson is free. Test drives are arranged verbally with no central record. When a sale happens, the vehicle is crossed out in the inventory spreadsheet — sometimes after a delay, causing a vehicle to be shown to two customers at once. Finance status is tracked by phoning the finance company directly each time someone asks. End-of-month sales reporting is reconstructed manually from the sales book. See [`docs/process-analysis.md`](process-analysis.md) for the full AS-IS/TO-BE diagrams.

### 7. Business Rules
1. A vehicle's status must be one of: Available, Reserved, Sold, In Service.
2. A vehicle cannot be booked for a test drive if its status is Sold.
3. A lead can be assigned to only one salesperson at a time (ownership for follow-up accountability).
4. A sale record requires a vehicle, a customer, a salesperson, and a sale price.
5. Days-in-stock is calculated from the vehicle's intake date to either today (if unsold) or its sale date.

### 8. Risks
| Risk | Mitigation |
|---|---|
| Data migration from existing spreadsheets is incomplete/inconsistent | Run a data-cleaning pass before go-live; validate vehicle VINs are unique |
| Sales staff resist moving off familiar manual process | Keep the lead/test-drive workflow simple; train on day one |
| Inventory status not updated promptly at point of sale | Make "Mark as Sold" the final required step in the sale-recording flow |

### 9. Expected Business Benefits
- Faster lead response and structured follow-up → higher conversion
- No more double-booked test drives or double-shown "sold" vehicles
- Early visibility into ageing inventory → informed markdown/promotion decisions
- Consistent, comparable salesperson performance data

### 10. Proposed Solution
A role-aware web application (Sales Manager / Salesperson) backed by a relational database covering vehicles, customers/leads, test drives, sales, and finance status, with a Power BI dashboard for inventory and performance reporting — presentable to a real dealership as a working proof of concept.
