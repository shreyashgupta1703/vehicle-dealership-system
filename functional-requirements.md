# Functional & Non-Functional Requirements
## Vehicle Dealership Management System

### 1. Functional Requirements

| ID | Requirement | Priority |
|---|---|---|
| FR-01 | System shall allow adding a vehicle to inventory with make, model, year, VIN, price, status | Must |
| FR-02 | System shall allow capturing a new sales lead (customer name, contact, interested vehicle) | Must |
| FR-03 | System shall allow assigning a lead to a salesperson | Must |
| FR-04 | System shall allow booking a test drive, linked to a lead and a specific vehicle | Must |
| FR-05 | System shall prevent booking a test drive for a vehicle marked Sold | Must |
| FR-06 | System shall allow recording a sale (vehicle, customer, salesperson, price, date) | Must |
| FR-07 | System shall automatically mark a vehicle Sold once a sale is recorded against it | Must |
| FR-08 | System shall track finance application status per sale (Not Applied / Pending / Approved / Declined) | Must |
| FR-09 | System shall calculate and display days-in-stock per vehicle | Must |
| FR-10 | System shall show a sales pipeline view: Lead → Test Drive → Sale, per salesperson | Should |
| FR-11 | System shall allow follow-up notes to be added to a lead | Should |
| FR-12 | System shall provide a management report of vehicles sold, revenue, and inventory ageing | Must |

### 2. Non-Functional Requirements

| ID | Requirement |
|---|---|
| NFR-01 | System must support at least 20 concurrent sales staff without noticeable lag |
| NFR-02 | Vehicle status changes must be reflected instantly across all users' views |
| NFR-03 | Role-based access: Salesperson sees only their own leads; Sales Manager sees all |
| NFR-04 | All sale records are immutable once finance status is "Approved" (audit integrity) |
| NFR-05 | Page response time under 2 seconds for 95% of requests |

### 3. User Stories
- **US-01** — As a salesperson, I want to log a new lead quickly, so that I don't lose a walk-in enquiry.
- **US-02** — As a salesperson, I want to book a test drive against a specific vehicle, so there's no double-booking.
- **US-03** — As a salesperson, I want to record a sale, so the vehicle is automatically marked Sold.
- **US-04** — As a sales manager, I want to see days-in-stock for every vehicle, so I can flag ageing inventory.
- **US-05** — As a sales manager, I want to see each salesperson's lead-to-sale conversion rate, so I can coach the team effectively.
- **US-06** — As a finance/admin clerk, I want to update a sale's finance status, so sales staff can see it without phoning me.

### 4. Use Cases

**UC-01: Record a Vehicle Sale**
- **Actor:** Salesperson
- **Precondition:** Vehicle status is Available or Reserved; customer and vehicle both exist in the system
- **Main flow:** Salesperson selects vehicle → selects customer (or creates new) → enters sale price → confirms → system creates sale record, sets vehicle status to Sold, sets finance status to "Not Applied"
- **Alternate flow:** Vehicle already Sold → system blocks the action

**UC-02: Book a Test Drive**
- **Actor:** Salesperson
- **Precondition:** Vehicle status is Available
- **Main flow:** Salesperson selects a lead → selects an available vehicle → picks a date/time → confirms → test drive recorded against both the lead and the vehicle

**UC-03: Review Inventory Ageing**
- **Actor:** Sales Manager
- **Main flow:** Manager opens inventory report → system calculates days-in-stock per unsold vehicle → vehicles over a configurable threshold (e.g. 60 days) are flagged

### 5. Acceptance Criteria (example — US-03)
- Given a vehicle with status "Available"
- When a salesperson records a sale for that vehicle
- Then the vehicle's status becomes "Sold" and it can no longer be selected for a new test drive or a second sale
