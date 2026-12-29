-- ============================================================================
-- GA4 E-Commerce Channel & Funnel Analytics
-- Database: SQLite (DB Browser for SQLite)
-- Tables: channels, funnel, products
-- Author: Atakan Yalçıngediz
-- ============================================================================

-- 0. Quick Validation: Check row counts across all imported tables
SELECT 'channels' AS table_name, COUNT(*) AS row_count FROM channels
UNION ALL
SELECT 'funnel', COUNT(*) FROM funnel
UNION ALL
SELECT 'products', COUNT(*) FROM products;


-- 1. Channel Efficiency (RPS) & Revenue Share Analysis
-- Note: Since ad spend data is unavailable in the GA4 export,
-- Revenue per Session (RPS = Total Revenue / Sessions) is used instead of ROAS.
SELECT
    channel,
    sessions,
    ROUND(total_revenue_usd, 2) AS total_revenue_usd,
    ROUND(total_revenue_usd * 100.0 / SUM(total_revenue_usd) OVER (), 2) AS revenue_share_pct,
    ROUND(total_revenue_usd / sessions, 2) AS rps_usd,
    ROUND(engagement_rate * 100, 2) AS engagement_rate_pct,
    CASE
        WHEN channel = 'Unassigned' THEN 'Tracking Anomaly (Check UTMs)'
        WHEN (total_revenue_usd / sessions) >= 5.0 THEN 'High Efficiency'
        WHEN (total_revenue_usd / sessions) >= 3.0 THEN 'Core Performer'
        ELSE 'Low Efficiency / Review'
    END AS channel_segment
FROM channels
ORDER BY rps_usd DESC;


-- 2. Device-Based Funnel Conversion & Checkout Drop-off (Desktop vs. Mobile)
SELECT
    step_order,
    step_name,
    device_category,
    active_users,
    ROUND(completion_rate * 100, 2) AS completion_rate_pct,
    dropoffs,
    ROUND(dropoff_rate * 100, 2) AS dropoff_rate_pct
FROM funnel
WHERE device_category IN ('desktop', 'mobile')
ORDER BY step_order, device_category;


-- 3. Product Performance Segmentation via CASE WHEN (90-Day Period)
SELECT
    period,
    product_name,
    items_viewed,
    items_purchased,
    ROUND(cvr * 100, 2) AS cvr_pct,
    CASE
        WHEN items_purchased = 0 AND items_viewed >= 200 THEN 'Critical Anomaly (0 Sales)'
        WHEN cvr >= 0.07 THEN 'Hero Product (Scale)'
        WHEN cvr >= 0.03 THEN 'Solid Performer'
        ELSE 'Low CVR (Optimize Page/Price)'
    END AS product_tier
FROM products
WHERE period = '90d'
ORDER BY items_purchased DESC, items_viewed DESC;


-- 4. CTE & Window Function: Zero-Sale Anomalies & Period CVR Leaders
WITH ranked_products AS (
    SELECT
        period,
        product_name,
        items_viewed,
        items_purchased,
        ROUND(cvr * 100, 2) AS cvr_pct,
        RANK() OVER (PARTITION BY period ORDER BY cvr DESC) AS cvr_rank
    FROM products
)
SELECT
    period,
    product_name,
    items_viewed,
    items_purchased,
    cvr_pct,
    cvr_rank,
    CASE
        WHEN items_purchased = 0 THEN 'Zero-Sale Anomaly'
        WHEN cvr_rank = 1 THEN 'Period CVR Leader'
    END AS highlight
FROM ranked_products
WHERE cvr_rank = 1 OR items_purchased = 0
ORDER BY period, cvr_rank;