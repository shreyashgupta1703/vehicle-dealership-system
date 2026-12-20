-- =========================================================
-- Vehicle Dealership Management System — Reporting Queries
-- =========================================================

-- 1. Vehicles sold and total revenue
SELECT COUNT(*) AS vehicles_sold, SUM(sale_price) AS total_revenue
FROM sales;

-- 2. Current inventory value (unsold vehicles, at list price)
SELECT SUM(list_price) AS inventory_value, COUNT(*) AS vehicles_in_stock
FROM vehicles
WHERE status IN ('Available','Reserved');

-- 3. Gross profit per sale (sale price vs. vehicle cost)
SELECT s.sale_id, v.make, v.model, s.sale_price, v.cost_price,
       (s.sale_price - v.cost_price) AS gross_profit
FROM sales s
JOIN vehicles v ON v.vehicle_id = s.vehicle_id
ORDER BY gross_profit DESC;

-- 4. Average days in stock for sold vehicles
SELECT ROUND(AVG(s.sale_date - v.intake_date), 1) AS avg_days_to_sell
FROM sales s
JOIN vehicles v ON v.vehicle_id = s.vehicle_id;

-- 5. Days in stock for current (unsold) inventory, oldest first
SELECT make, model, year, intake_date,
       (CURRENT_DATE - intake_date) AS days_in_stock
FROM vehicles
WHERE status IN ('Available','Reserved')
ORDER BY days_in_stock DESC;

-- 6. Ageing inventory alert (in stock > 60 days)
SELECT make, model, year, (CURRENT_DATE - intake_date) AS days_in_stock, list_price
FROM vehicles
WHERE status = 'Available' AND (CURRENT_DATE - intake_date) > 60
ORDER BY days_in_stock DESC;

-- 7. Best-selling models (by units sold)
SELECT v.make, v.model, COUNT(*) AS units_sold, SUM(s.sale_price) AS revenue
FROM sales s
JOIN vehicles v ON v.vehicle_id = s.vehicle_id
GROUP BY v.make, v.model
ORDER BY units_sold DESC;

-- 8. Salesperson performance: vehicles sold, revenue, avg gross profit
SELECT sp.first_name, sp.last_name,
       COUNT(s.sale_id) AS vehicles_sold,
       SUM(s.sale_price) AS revenue,
       ROUND(AVG(s.sale_price - v.cost_price), 0) AS avg_gross_profit
FROM sales s
JOIN salespeople sp ON sp.salesperson_id = s.salesperson_id
JOIN vehicles v ON v.vehicle_id = s.vehicle_id
GROUP BY sp.first_name, sp.last_name
ORDER BY revenue DESC;

-- 9. Lead conversion rate per salesperson (leads -> sales)
SELECT sp.first_name, sp.last_name,
       COUNT(l.lead_id) AS total_leads,
       COUNT(l.lead_id) FILTER (WHERE l.status = 'Converted') AS converted,
       ROUND(100.0 * COUNT(l.lead_id) FILTER (WHERE l.status = 'Converted') / NULLIF(COUNT(l.lead_id),0), 1) AS conversion_pct
FROM leads l
JOIN salespeople sp ON sp.salesperson_id = l.salesperson_id
GROUP BY sp.first_name, sp.last_name
ORDER BY conversion_pct DESC;

-- 10. Test drive -> sale conversion rate
WITH td_leads AS (
    SELECT DISTINCT lead_id FROM test_drives
)
SELECT
    COUNT(*) AS leads_with_test_drive,
    COUNT(*) FILTER (WHERE l.status = 'Converted') AS converted_after_test_drive,
    ROUND(100.0 * COUNT(*) FILTER (WHERE l.status = 'Converted') / NULLIF(COUNT(*),0), 1) AS conversion_pct
FROM td_leads t
JOIN leads l ON l.lead_id = t.lead_id;

-- 11. Monthly sales trend
SELECT DATE_TRUNC('month', sale_date) AS month, COUNT(*) AS vehicles_sold, SUM(sale_price) AS revenue
FROM sales
GROUP BY 1
ORDER BY 1;

-- 12. Lead source effectiveness (which channel converts best)
SELECT source,
       COUNT(*) AS total_leads,
       COUNT(*) FILTER (WHERE status = 'Converted') AS converted,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'Converted') / NULLIF(COUNT(*),0), 1) AS conversion_pct
FROM leads
GROUP BY source
ORDER BY conversion_pct DESC;

-- 13. Finance application status breakdown
SELECT finance_status, COUNT(*) AS sale_count, SUM(sale_price) AS revenue
FROM sales
GROUP BY finance_status
ORDER BY sale_count DESC;

-- 14. Open leads with no test drive yet (follow-up needed)
SELECT l.lead_id, c.first_name, c.last_name, sp.first_name AS rep_first, sp.last_name AS rep_last, l.created_at
FROM leads l
JOIN customers c ON c.customer_id = l.customer_id
JOIN salespeople sp ON sp.salesperson_id = l.salesperson_id
LEFT JOIN test_drives td ON td.lead_id = l.lead_id
WHERE l.status = 'Open' AND td.test_drive_id IS NULL
ORDER BY l.created_at ASC;

-- 15. New vs. pre-owned sales mix
SELECT v.condition, COUNT(*) AS units_sold, SUM(s.sale_price) AS revenue
FROM sales s
JOIN vehicles v ON v.vehicle_id = s.vehicle_id
GROUP BY v.condition;
