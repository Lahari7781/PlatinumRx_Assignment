-- =========================================
-- 04_Clinic_Queries.sql
-- Solutions for Clinic System (Part B)
-- =========================================


-- =========================================
-- Q1: Revenue from each sales channel (2021)
-- =========================================
SELECT sales_channel,
       SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;


-- =========================================
-- Q2: Top 10 most valuable customers (2021)
-- =========================================
SELECT uid,
       SUM(amount) AS total_spent
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


-- =========================================
-- Q3: Month-wise revenue, expense, profit, status
-- =========================================
SELECT 
    strftime('%m', cs.datetime) AS month,
    SUM(cs.amount) AS revenue,
    SUM(e.amount) AS expense,
    (SUM(cs.amount) - SUM(e.amount)) AS profit,
    CASE 
        WHEN (SUM(cs.amount) - SUM(e.amount)) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM clinic_sales cs
LEFT JOIN expenses e 
    ON cs.cid = e.cid 
    AND strftime('%m', cs.datetime) = strftime('%m', e.datetime)
GROUP BY strftime('%m', cs.datetime);


-- =========================================
-- Q4: Most profitable clinic per city (September)
-- =========================================
SELECT *
FROM (
    SELECT 
        c.city,
        cs.cid,
        (SUM(cs.amount) - SUM(e.amount)) AS profit,
        RANK() OVER (
            PARTITION BY c.city 
            ORDER BY (SUM(cs.amount) - SUM(e.amount)) DESC
        ) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    WHERE strftime('%m', cs.datetime) = '09'
    GROUP BY c.city, cs.cid
) t
WHERE rnk = 1;


-- =========================================
-- Q5: Second least profitable clinic per state (September)
-- =========================================
SELECT *
FROM (
    SELECT 
        c.state,
        cs.cid,
        (SUM(cs.amount) - SUM(e.amount)) AS profit,
        RANK() OVER (
            PARTITION BY c.state 
            ORDER BY (SUM(cs.amount) - SUM(e.amount)) ASC
        ) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    WHERE strftime('%m', cs.datetime) = '09'
    GROUP BY c.state, cs.cid
) t
WHERE rnk = 2;