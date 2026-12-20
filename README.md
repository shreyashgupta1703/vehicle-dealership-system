# DriveDesk — Vehicle Dealership Management System

## 1. Project Overview
DriveDesk replaces notebook/spreadsheet-based dealership operations with a structured system covering inventory, leads, test drives, sales, and finance-status tracking — with reporting for inventory ageing and salesperson performance.

## 2. Business Problem
Leads go cold with no structured follow-up, vehicles get double-shown because inventory status isn't updated in real time, and management has no visibility into ageing stock or salesperson conversion rates. Full detail: [`docs/business-requirements.md`](docs/business-requirements.md).

## 3. Proposed Solution
A role-aware web application (Salesperson / Sales Manager) backed by a relational database covering vehicles, leads, test drives, and sales — with vehicle status updated automatically at each stage, and a Power BI dashboard for inventory and performance reporting.

## 4. Objectives
- Single system for leads, test drives, and sales — no more notebooks
- Automatic inventory status updates (no double-booking/double-selling)
- Full lead → test drive → sale pipeline visibility with conversion rates
- Consistent salesperson performance measurement

## 5. Stakeholders
Sales Manager, Salespeople, Dealership Owner/Executive, Finance/Admin Clerk. Detail in [`docs/business-requirements.md`](docs/business-requirements.md).

## 6. Requirements
Full functional/non-functional requirements, user stories, use cases, and acceptance criteria: [`docs/functional-requirements.md`](docs/functional-requirements.md).

## 7. Business Process
AS-IS and TO-BE process flows (BPMN-style, Mermaid diagrams): [`docs/process-analysis.md`](docs/process-analysis.md).

## 8. Database Design
- Schema: [`database/schema.sql`](database/schema.sql) — `salespeople`, `customers`, `vehicles`, `leads`, `test_drives`, `sales`
- Realistic sample data — 4 salespeople, 40 customers, 60 vehicles, 90 leads, 64 test drives, 33 sales: [`database/seed.sql`](database/seed.sql)
- 15 reporting queries: [`database/queries.sql`](database/queries.sql)

## 9. Power BI Dashboard
Full build spec — data model, DAX measures, 4-page layout (Sales Overview, Inventory Ageing, Salesperson Performance, Lead & Pipeline Management): [`powerbi/dashboard-specification.md`](powerbi/dashboard-specification.md)

## 10. Technologies
PostgreSQL (schema, queries), Power BI (dashboard spec + DAX), HTML/CSS/vanilla JS (working prototype), Mermaid (process diagrams).

> **Note on the prototype:** `frontend/index.html` simulates the same schema as `database/schema.sql` in-memory, so it runs instantly with no setup. Each in-memory operation (log lead, book test drive, record sale, auto-update vehicle status) maps directly to the SQL logic in `database/queries.sql` and a future FastAPI/Express backend.

## 11. Features
- Role switcher (Salesperson / Sales Manager) for demo purposes
- Lead logging, assignment, and status tracking
- Test-drive booking with automatic blocking for Sold vehicles
- Sale recording that automatically marks the vehicle Sold and converts the related lead
- Inventory view with live days-in-stock and an ageing-stock flag (>60 days)
- Manager reports: revenue, gross profit, salesperson performance, ageing inventory

## 12. Installation
```bash
psql -U youruser -d drivedesk -f database/schema.sql
psql -U youruser -d drivedesk -f database/seed.sql
```
For the prototype: open `frontend/index.html` in any browser — no installation needed.

## 13. How to Run
1. Open `frontend/index.html`.
2. Use the "Viewing as" dropdown to switch between a Salesperson and the Sales Manager.
3. As a salesperson: **New Lead** → log an enquiry → **Test Drives** → book one against it → **Record Sale** → complete the sale and watch the vehicle flip to Sold and the lead auto-convert.
4. Switch to the Sales Manager → **Manager Reports** → see revenue, salesperson performance, and ageing inventory update in real time.
5. Try booking a test drive against an already-Sold vehicle to see the block in action.

## 14. Testing
Manual test cases and results: [`docs/test-cases.md`](docs/test-cases.md) — covers lead logging, test-drive booking/blocking, sale recording/blocking, lead auto-conversion, role-based visibility, and inventory ageing.

## 15. Results
The prototype demonstrates the full TO-BE process end-to-end: lead → test drive → sale → automatic inventory update → manager reporting, with zero manual spreadsheet handling.

## 16. Business Value
Faster, structured lead follow-up; elimination of double-booked/double-sold vehicles; early visibility into ageing stock; and consistent, comparable salesperson performance data. Detail in [`docs/business-requirements.md`](docs/business-requirements.md#9-expected-business-benefits).

## 17. Future Improvements
- Replace in-memory data with a live PostgreSQL backend (FastAPI)
- SMS/email notifications for test-drive reminders and lead follow-ups
- Trade-in valuation and finance-decisioning integration
- Photo/document upload per vehicle
