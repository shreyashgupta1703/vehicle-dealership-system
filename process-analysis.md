# Process Analysis: AS-IS vs TO-BE
## Vehicle Dealership Management System

### AS-IS Process (Manual)

```mermaid
flowchart TD
    A([Customer enquiry — walk-in/phone]) --> B[Salesperson notes it\nin notebook/WhatsApp]
    B --> C[Test drive arranged verbally]
    C --> D{Vehicle still\navailable?}
    D -- Unknown / not checked --> E[Risk: vehicle shown\nto two customers]
    D -- Checked manually --> F[Test drive happens]
    F --> G{Customer decides to buy?}
    G -- No --> H[Lead often goes cold —\nno structured follow-up]
    G -- Yes --> I[Salesperson crosses vehicle\noff spreadsheet manually]
    I --> J[Finance status tracked by\nphoning finance company]
    J --> K[Month-end report rebuilt\nmanually from sales book]
    H --> L([End])
    E --> L
    K --> L
```

**Pain points identified:**
1. No central record of leads — follow-up depends entirely on individual salesperson memory.
2. No real-time inventory status — vehicles can be double-shown or double-booked.
3. Finance status requires a phone call every time someone wants to know where a deal stands.
4. Salesperson performance can't be measured consistently — no structured conversion data.
5. Inventory ageing is invisible until someone manually audits the spreadsheet.

---

### TO-BE Process (System-Based)

```mermaid
flowchart TD
    A([Customer enquiry]) --> B[Salesperson logs lead in system]
    B --> C[Lead assigned to salesperson]
    C --> D[Salesperson books test drive\nagainst a specific vehicle]
    D --> E{System checks\nvehicle status}
    E -- Sold --> F[Booking blocked automatically]
    E -- Available --> G[Test drive confirmed]
    G --> H{Customer decides to buy?}
    H -- No --> I[Lead stays open,\nfollow-up note logged]
    H -- Yes --> J[Salesperson records sale]
    J --> K[Vehicle auto-marked Sold\nFinance status set to Pending]
    K --> L[Finance/Admin updates\nstatus in system]
    L --> M[Sales Manager views real-time\ninventory & performance dashboard]
    I --> N([End])
    F --> N
    M --> N
```

**Improvements delivered:**
1. Every lead is captured and owned by a named salesperson.
2. Vehicle availability is checked automatically — no double-booking or double-selling.
3. Finance status is visible to everyone in real time, no phone calls needed.
4. Conversion data (lead → test drive → sale) is captured automatically per salesperson.
5. Inventory ageing is visible continuously, not just at manual audit time.

### Process Comparison Summary

| Aspect | AS-IS | TO-BE |
|---|---|---|
| Lead capture | Notebook/WhatsApp | Structured system record |
| Test-drive booking | Verbal, untracked | System-checked against live vehicle status |
| Vehicle status | Manually updated spreadsheet | Automatically updated on sale |
| Finance status visibility | Phone call required | Real-time in system |
| Salesperson performance | Not measured | Tracked automatically |
| Inventory ageing | Manual audit | Continuous, flagged automatically |
