# Power BI Dashboard Specification
## Vehicle Dealership Management System

Built against the tables created by `database/schema.sql` + `database/seed.sql`.

### 1. Data Model
Tables: `salespeople`, `customers`, `vehicles`, `leads`, `test_drives`, `sales`

**Relationships:**
- `sales[vehicle_id]` → `vehicles[vehicle_id]` (one-to-one — one sale per vehicle)
- `sales[customer_id]` → `customers[customer_id]`
- `sales[salesperson_id]` → `salespeople[salesperson_id]`
- `leads[vehicle_id]` → `vehicles[vehicle_id]`
- `leads[salesperson_id]` → `salespeople[salesperson_id]`
- `test_drives[lead_id]` → `leads[lead_id]`
- `test_drives[vehicle_id]` → `vehicles[vehicle_id]`

### 2. Key DAX Measures
```dax
Vehicles Sold = COUNTROWS(sales)
Total Revenue = SUM(sales[sale_price])
Gross Profit = SUMX(sales, sales[sale_price] - RELATED(vehicles[cost_price]))
Avg Days to Sell = AVERAGEX(sales, sales[sale_date] - RELATED(vehicles[intake_date]))
Inventory Value = CALCULATE(SUM(vehicles[list_price]), vehicles[status] IN {"Available","Reserved"})
Lead Conversion % = DIVIDE(CALCULATE(COUNTROWS(leads), leads[status]="Converted"), COUNTROWS(leads), 0)
Days In Stock (current) = TODAY() - vehicles[intake_date]
```

### 3. Page 1 — Sales Overview
**KPI cards:** Vehicles Sold · Total Revenue · Gross Profit · Avg Days to Sell · Inventory Value

**Visuals:**
- Line chart: Monthly units sold and revenue trend
- Bar chart: Best-selling models (units sold)
- Donut: New vs. Pre-Owned sales mix
- Slicers: Date range, Make, Condition

### 4. Page 2 — Inventory Ageing
- Table: Vehicle, Make, Model, Intake Date, Days in Stock, List Price — sorted oldest first
- Conditional formatting: red flag for vehicles over 60 days in stock
- Bar chart: Inventory value by make

### 5. Page 3 — Salesperson Performance
- Table: Salesperson, Vehicles Sold, Revenue, Avg Gross Profit, Lead Conversion %
- Bar chart: Revenue by salesperson
- Funnel chart: Leads → Test Drives → Sales (overall and filterable per salesperson)

### 6. Page 4 — Lead & Pipeline Management
- KPI cards: Open Leads, Test-Drive Conversion %, Lead Source with highest conversion
- Table: Open leads with no test drive booked yet (follow-up queue) — from `queries.sql` query 14
- Bar chart: Lead source effectiveness (conversion % by source)

### 7. Business Insights Expected From This Data
- A handful of fast-moving models (e.g. compact hatchbacks) selling well under the average days-to-sell
- A long tail of ageing pre-owned stock worth flagging for markdown
- Noticeable spread in lead-to-sale conversion between salespeople — a coaching opportunity
- Referral and walk-in leads likely converting better than cold online enquiries

### 8. Recommendations Template for Management
- "Markdown or feature [vehicle] — in stock [X] days, well above the [Y]-day average."
- "[Salesperson] converts leads at [X]%, nearly double the team average — review their follow-up approach for team training."
- "[Lead source] converts poorly — review how enquiries from that channel are being handled."
