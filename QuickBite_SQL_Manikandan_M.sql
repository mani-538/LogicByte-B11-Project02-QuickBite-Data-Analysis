CREATE TABLE customers (
  customer_id  VARCHAR(10) PRIMARY KEY,
  name         VARCHAR(100),
  city         VARCHAR(30),
  signup_date  DATE,
  age_group    VARCHAR(10)
);

CREATE TABLE restaurants (
  restaurant_id    VARCHAR(10) PRIMARY KEY,
  restaurant_name  VARCHAR(100),
  city             VARCHAR(30),
  cuisine          VARCHAR(30),
  price_band       VARCHAR(5),
  is_cloud_kitchen VARCHAR(3)
);

CREATE TABLE riders (
  rider_id     VARCHAR(10) PRIMARY KEY,
  city         VARCHAR(30),
  vehicle_type VARCHAR(20),
  joined_date  DATE
);

CREATE TABLE orders (
  order_id          VARCHAR(10) PRIMARY KEY,
  customer_id       VARCHAR(10),
  restaurant_id     VARCHAR(10),
  rider_id          VARCHAR(10),
  order_time        DATETIME,
  order_month       VARCHAR(7),
  order_hour        INT,
  promised_minutes  INT,
  delivered_time    DATETIME,
  delivery_minutes  DECIMAL(6,1),
  is_late           INT,
  status            VARCHAR(12),
  cancel_reason     VARCHAR(40),
  items_count       INT,
  order_value       DECIMAL(10,2),
  discount          DECIMAL(10,2),
  delivery_fee      DECIMAL(10,2),
  net_revenue       DECIMAL(10,2),
  coupon_code       VARCHAR(20),
  payment_mode      VARCHAR(10),
  rating            INT
);

-- ==========================================
-- Verification & Reconciliation Queries
-- ==========================================

-- 1. Row-count reconciliation (preserves unassigned/cancelled orders via LEFT JOIN)
SELECT
  (SELECT COUNT(*) FROM orders) AS base_orders,
  COUNT(*) AS joined_orders
FROM orders o
LEFT JOIN customers c   ON o.customer_id   = c.customer_id
LEFT JOIN restaurants r ON o.restaurant_id = r.restaurant_id
LEFT JOIN riders rd     ON o.rider_id      = rd.rider_id;

-- 2. Customers with 2 or more delivered orders
SELECT
  customer_id,
  COUNT(*) AS delivered_orders
FROM orders
WHERE status = 'Delivered'
GROUP BY customer_id
HAVING COUNT(*) >= 2;

-- 3. Top revenue-generating restaurants (e.g., R104 - Express Tandoor)
SELECT
  r.restaurant_id,
  r.restaurant_name,
  r.city,
  COUNT(o.order_id) AS total_orders,
  ROUND(SUM(o.net_revenue), 1) AS total_net_revenue,
  ROUND(AVG(o.rating), 2) AS avg_rating
FROM orders o
LEFT JOIN restaurants r ON o.restaurant_id = r.restaurant_id
LEFT JOIN riders rd     ON o.rider_id      = rd.rider_id
GROUP BY r.restaurant_id, r.restaurant_name, r.city
ORDER BY total_net_revenue DESC;

-- 4. Cancellation rate by city (Chennai highest, Pune lowest)
SELECT
  COALESCE(r.city, o.order_month) AS city,
  COUNT(*) AS total_orders,
  SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
  ROUND(
    100.0 * SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*),
    2
  ) AS cancel_rate_pct
FROM orders o
LEFT JOIN restaurants r ON o.restaurant_id = r.restaurant_id
LEFT JOIN riders rd     ON o.rider_id      = rd.rider_id
GROUP BY r.city
ORDER BY cancel_rate_pct DESC;