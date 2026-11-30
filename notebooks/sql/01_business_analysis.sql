/*
====================================================
PROJECT: E-Commerce Fulfilment & Seller Performance
DATABASE: ecommerce_analytics
TOOL: PostgreSQL
PURPOSE: Business Analysis using SQL
====================================================
*/


-- ==========================================
-- 1. OVERALL BUSINESS PERFORMANCE
-- ==========================================

SELECT
    COUNT(*) AS total_orders,

    COUNT(DISTINCT customer_id) AS unique_customers,

    COUNT(*) FILTER (
        WHERE order_status = 'delivered'
    ) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE order_status = 'canceled'
    ) AS canceled_orders

FROM ecommerce.orders;

-- ==========================================
-- 2. MONTHLY ORDER TRENDS
-- ==========================================

SELECT
    DATE_TRUNC(
        'month',
        order_purchase_timestamp
    ) AS order_month,

    COUNT(*) AS total_orders

FROM ecommerce.orders

GROUP BY 1

ORDER BY 1;

-- ==========================================
-- 3. MONTHLY REVENUE ANALYSIS
-- ==========================================

SELECT
    DATE_TRUNC(
        'month',
        o.order_purchase_timestamp
    ) AS order_month,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        SUM(p.payment_value)::NUMERIC,
        2
    ) AS total_revenue

FROM ecommerce.orders o

JOIN ecommerce.order_payments p
    ON o.order_id = p.order_id

WHERE o.order_status = 'delivered'

GROUP BY 1

ORDER BY 1;

-- ==========================================
-- 4. AVERAGE ORDER VALUE (AOV)
-- ==========================================

SELECT
    ROUND(
        SUM(p.payment_value)::NUMERIC,
        2
    ) AS total_revenue,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        (
            SUM(p.payment_value)
            / COUNT(DISTINCT o.order_id)
        )::NUMERIC,
        2
    ) AS average_order_value

FROM ecommerce.orders o

JOIN ecommerce.order_payments p
    ON o.order_id = p.order_id

WHERE o.order_status = 'delivered';

-- ==========================================
-- 5. DELIVERY SLA PERFORMANCE
-- ==========================================

SELECT
    COUNT(*) AS delivered_orders,

    COUNT(*) FILTER (
        WHERE order_delivered_customer_date
              <= order_estimated_delivery_date
    ) AS on_time_orders,

    COUNT(*) FILTER (
        WHERE order_delivered_customer_date
              > order_estimated_delivery_date
    ) AS late_orders,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE order_delivered_customer_date
                  > order_estimated_delivery_date
        ) / COUNT(*),
        2
    ) AS late_delivery_rate

FROM ecommerce.orders

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;

  -- ==========================================
-- 6. SELLER PERFORMANCE ANALYSIS
-- ==========================================

SELECT
    oi.seller_id,
    s.seller_city,
    s.seller_state,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(DISTINCT o.order_id) FILTER (
        WHERE o.order_delivered_customer_date
              > o.order_estimated_delivery_date
    ) AS late_orders,

    ROUND(
        100.0 * COUNT(DISTINCT o.order_id) FILTER (
            WHERE o.order_delivered_customer_date
                  > o.order_estimated_delivery_date
        ) / COUNT(DISTINCT o.order_id),
        2
    ) AS late_delivery_rate

FROM ecommerce.orders o

JOIN ecommerce.order_items oi
    ON o.order_id = oi.order_id

JOIN ecommerce.sellers s
    ON oi.seller_id = s.seller_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY
    oi.seller_id,
    s.seller_city,
    s.seller_state

HAVING COUNT(DISTINCT o.order_id) >= 20

ORDER BY late_delivery_rate DESC

LIMIT 10;


-- ==========================================
-- 7. PRODUCT CATEGORY PERFORMANCE
-- ==========================================

SELECT
    ct.product_category_name_english AS category,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(DISTINCT o.order_id) FILTER (
        WHERE o.order_delivered_customer_date
              > o.order_estimated_delivery_date
    ) AS late_orders,

    ROUND(
        100.0 * COUNT(DISTINCT o.order_id) FILTER (
            WHERE o.order_delivered_customer_date
                  > o.order_estimated_delivery_date
        ) / COUNT(DISTINCT o.order_id),
        2
    ) AS late_delivery_rate,

    ROUND(
        AVG(
            EXTRACT(
                EPOCH FROM (
                    o.order_delivered_customer_date
                    - o.order_purchase_timestamp
                )
            ) / 86400
        )::NUMERIC,
        2
    ) AS avg_delivery_days

FROM ecommerce.orders o

JOIN ecommerce.order_items oi
    ON o.order_id = oi.order_id

JOIN ecommerce.products p
    ON oi.product_id = p.product_id

LEFT JOIN ecommerce.category_translation ct
    ON p.product_category_name = ct.product_category_name

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY ct.product_category_name_english

HAVING COUNT(DISTINCT o.order_id) >= 100

ORDER BY late_delivery_rate DESC

LIMIT 10;


-- ==========================================
-- 8. CUSTOMER SATISFACTION ANALYSIS
-- ==========================================

SELECT
    CASE
        WHEN o.order_delivered_customer_date
             > o.order_estimated_delivery_date
        THEN 'Late'
        ELSE 'On-time/Early'
    END AS delivery_status,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        AVG(r.review_score)::NUMERIC,
        2
    ) AS average_review_score,

    COUNT(DISTINCT o.order_id) FILTER (
        WHERE r.review_score <= 2
    ) AS low_rating_orders

FROM ecommerce.orders o

JOIN ecommerce.order_reviews r
    ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY 1
ORDER BY 1;

-- ==========================================
-- 9. STATE-WISE DELIVERY PERFORMANCE
-- ==========================================

SELECT
    c.customer_state AS state,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(DISTINCT o.order_id) FILTER (
        WHERE o.order_delivered_customer_date
              > o.order_estimated_delivery_date
    ) AS late_orders,

    ROUND(
        100.0 * COUNT(DISTINCT o.order_id) FILTER (
            WHERE o.order_delivered_customer_date
                  > o.order_estimated_delivery_date
        ) / COUNT(DISTINCT o.order_id),
        2
    ) AS late_delivery_rate

FROM ecommerce.orders o

JOIN ecommerce.customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY c.customer_state

HAVING COUNT(DISTINCT o.order_id) >= 100

ORDER BY late_delivery_rate DESC;

-- ==========================================
-- 10. CITY-WISE DELIVERY PERFORMANCE
-- ==========================================

SELECT
    c.customer_state,
    c.customer_city,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(DISTINCT o.order_id) FILTER (
        WHERE o.order_delivered_customer_date
              > o.order_estimated_delivery_date
    ) AS late_orders,

    ROUND(
        100.0 * COUNT(DISTINCT o.order_id) FILTER (
            WHERE o.order_delivered_customer_date
                  > o.order_estimated_delivery_date
        ) / COUNT(DISTINCT o.order_id),
        2
    ) AS late_delivery_rate

FROM ecommerce.orders o

JOIN ecommerce.customers c
    ON o.customer_id = c.customer_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY
    c.customer_state,
    c.customer_city

HAVING COUNT(DISTINCT o.order_id) >= 50

ORDER BY late_delivery_rate DESC

LIMIT 10;