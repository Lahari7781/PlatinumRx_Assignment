-- =========================================
-- 02_Hotel_Queries.sql
-- Solutions for Hotel System (Part A)
-- =========================================


-- =========================================
-- Q1: Last booked room for each user
-- =========================================
SELECT user_id, room_no
FROM bookings b1
WHERE booking_date = (
    SELECT MAX(booking_date)
    FROM bookings b2
    WHERE b1.user_id = b2.user_id
);


-- =========================================
-- Q2: Booking_id and total billing amount
-- for November 2021
-- =========================================
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date LIKE '2021-11%'
GROUP BY bc.booking_id;


-- =========================================
-- Q3: Bills > 1000 in October 2021
-- =========================================
SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date LIKE '2021-10%'
GROUP BY bc.bill_id
HAVING total_bill > 1000;


-- =========================================
-- Q4: Most and least ordered item per month
-- =========================================
SELECT *
FROM (
    SELECT 
        strftime('%m', bill_date) AS month,
        item_id,
        SUM(item_quantity) AS total_qty,
        RANK() OVER (
            PARTITION BY strftime('%m', bill_date)
            ORDER BY SUM(item_quantity) DESC
        ) AS most_rank,
        RANK() OVER (
            PARTITION BY strftime('%m', bill_date)
            ORDER BY SUM(item_quantity) ASC
        ) AS least_rank
    FROM booking_commercials
    GROUP BY month, item_id
) t
WHERE most_rank = 1 OR least_rank = 1;


-- =========================================
-- Q5: Second highest bill per month
-- =========================================
SELECT *
FROM (
    SELECT 
        strftime('%m', bc.bill_date) AS month,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill,
        RANK() OVER (
            PARTITION BY strftime('%m', bc.bill_date)
            ORDER BY SUM(bc.item_quantity * i.item_rate) DESC
        ) AS rnk
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY month, bc.bill_id
) t
WHERE rnk = 2;