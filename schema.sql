-- =========================================================
-- Vehicle Dealership Management System
-- Database Schema (PostgreSQL)
-- =========================================================

CREATE TABLE salespeople (
    salesperson_id  SERIAL PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    hire_date       DATE NOT NULL
);

CREATE TABLE customers (
    customer_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    phone           VARCHAR(30),
    email           VARCHAR(150),
    created_at      TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE vehicles (
    vehicle_id      SERIAL PRIMARY KEY,
    vin             VARCHAR(17) NOT NULL UNIQUE,
    make            VARCHAR(50) NOT NULL,
    model           VARCHAR(50) NOT NULL,
    year             INT NOT NULL,
    condition       VARCHAR(20) NOT NULL CHECK (condition IN ('New','Pre-Owned')),
    list_price      NUMERIC(12,2) NOT NULL,
    cost_price      NUMERIC(12,2) NOT NULL,
    intake_date     DATE NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'Available'
                    CHECK (status IN ('Available','Reserved','Sold','In Service'))
);

CREATE TABLE leads (
    lead_id         SERIAL PRIMARY KEY,
    customer_id     INT NOT NULL REFERENCES customers(customer_id),
    vehicle_id      INT REFERENCES vehicles(vehicle_id),      -- vehicle of interest, optional
    salesperson_id  INT NOT NULL REFERENCES salespeople(salesperson_id),
    source          VARCHAR(50) NOT NULL DEFAULT 'Walk-in',   -- Walk-in, Phone, Online, Referral
    status          VARCHAR(20) NOT NULL DEFAULT 'Open'
                    CHECK (status IN ('Open','Converted','Lost')),
    created_at      TIMESTAMP NOT NULL DEFAULT NOW(),
    notes           TEXT
);

CREATE TABLE test_drives (
    test_drive_id   SERIAL PRIMARY KEY,
    lead_id         INT NOT NULL REFERENCES leads(lead_id),
    vehicle_id      INT NOT NULL REFERENCES vehicles(vehicle_id),
    scheduled_at    TIMESTAMP NOT NULL,
    completed       BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE sales (
    sale_id         SERIAL PRIMARY KEY,
    vehicle_id      INT NOT NULL UNIQUE REFERENCES vehicles(vehicle_id),  -- one sale per vehicle
    customer_id     INT NOT NULL REFERENCES customers(customer_id),
    salesperson_id  INT NOT NULL REFERENCES salespeople(salesperson_id),
    lead_id         INT REFERENCES leads(lead_id),
    sale_price      NUMERIC(12,2) NOT NULL,
    sale_date       DATE NOT NULL,
    finance_status  VARCHAR(20) NOT NULL DEFAULT 'Not Applied'
                    CHECK (finance_status IN ('Not Applied','Pending','Approved','Declined'))
);

CREATE INDEX idx_vehicles_status ON vehicles(status);
CREATE INDEX idx_leads_salesperson ON leads(salesperson_id);
CREATE INDEX idx_leads_status ON leads(status);
CREATE INDEX idx_test_drives_vehicle ON test_drives(vehicle_id);
CREATE INDEX idx_sales_salesperson ON sales(salesperson_id);
CREATE INDEX idx_sales_date ON sales(sale_date);
