create database customercohert;
use customercohert;
create table customer_orders
(
  OrderID VARCHAR(20) PRIMARY KEY,
    CustomerID VARCHAR(20) NOT NULL,
    OrderDate DATE NOT NULL,
    Product VARCHAR(100),
    Category VARCHAR(100),
    Quantity INT,
    Revenue DECIMAL(12,2),
    Country VARCHAR(100)
);
select count(*) as total_orders,count(distinct customerid) as unique_customers from customer_orders;
select date_format(orderdate,'%Y-%m') as order_month,count(distinct orderid) as orders,round(sum(revenue),2) as revenue from customer_orders group by order_month order by order_month;
SELECT CustomerID,
       MIN(DATE_FORMAT(OrderDate, '%Y-%m-01')) AS CohortMonth
FROM customer_orders
GROUP BY CustomerID;
SELECT CohortMonth,
       CohortIndex,
       COUNT(DISTINCT CustomerID) AS ActiveCustomers
FROM cohort_activity
GROUP BY CohortMonth, CohortIndex
ORDER BY CohortMonth, CohortIndex;
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT CustomerID
    FROM customer_orders
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT OrderID) > 1
) AS repeat_list;

-- 7. Revenue by product category
SELECT Category, ROUND(SUM(Revenue), 2) AS total_revenue
FROM customer_orders
GROUP BY Category
ORDER BY total_revenue DESC;

-- 8. Customer-level order frequency
SELECT CustomerID,
       COUNT(DISTINCT OrderID) AS order_count,
       ROUND(SUM(Revenue), 2) AS lifetime_revenue
FROM customer_orders
GROUP BY CustomerID
ORDER BY order_count DESC, lifetime_revenue DESC;

