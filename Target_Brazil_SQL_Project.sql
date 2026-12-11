USE target_db_v2;

SELECT
MIN(order_purchase_timestamp) AS first_order,
MAX(order_purchase_timestamp) AS last_order
FROM orders;

# orders data spans approximately September 2016 to October 2018

# Q1. What is the data type of all columns in the customers table?
use target_db_v2;
describe customers;

# Data types of columns in the customers table:
-- customer_id: VARCHAR(50)
-- customer_unique_id: VARCHAR(50)
-- customer_zip_code_prefix: VARCHAR(10)
-- customer_city: VARCHAR(100)
-- customer_state: VARCHAR(10)

# Q2. Get the time range between which the orders were placed.
select 
	min(order_purchase_timestamp) as first_order,
    max(order_purchase_timestamp) as last_order
from orders;

-- Orders data spans approximately September 2016 to October 2018.

# Q3. How many orders are there for each order status?
select
	order_status,
    count(*) as total_orders
from orders
group by order_status;

-- The vast majority of orders were delivered. The other statuses represent orders that were at different stages of the order process or were not successfully completed.

# Q4. How many customers are there in each state?
SELECT
	customer_state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;

-- SP has by far the highest numbers of customers, followed by RJ and MG

# Q5. How many sellers are there in each state?
select 
	seller_state,
    count(*) as total_sellers
from sellers
group by seller_state
order by total_sellers desc;

-- SP has by far highest numbers of sellers. As it also have highes no. of customers so it appears to be the main geographical hub this marketplace.
 
# Q5. How many orders were placed each year?
select
	year(order_purchase_timestamp) as order_year,
    count(*) as total_orders
from orders
group by year(order_purchase_timestamp)
order by order_year;

-- Orders increased significantly from 2016-2018,
-- 2018 had the highest number of orders (54,011), followed by 2017 (45,101). However, 2016 contains very few orders becaus ethe dataset begins in September 2016)

# Q6. How many orders were placed in each month? (Across the entire dataset which calender month has the most orders?)
select
	month(order_purchase_timestamp) as order_month,
    count(*) as total_orders
from orders
group by month(order_purchase_timestamp)
order by total_orders desc;

-- August had the highest number of orders, followed by May and July.
-- September had the lowest number of orders.

# Q7. How many orders were placed each month and year?
select 
	year(order_purchase_timestamp) as order_year,
    month(order_purchase_timestamp) as order_month,
    count(*) as total_orders
from orders
group by
	year(order_purchase_timestamp),
    month(order_purchase_timestamp)
order by 
	order_year,
    order_month;
    
-- Orders increased steadily throughout 2017 and comtinued into 2018.
-- The low number of orders in 2016 is because the dataset begins in September 2016 

# Q8. What are the top 10 product categories by number of products?
select
	product_category,
    count(*) as total_products
from products
group by product_category
order by total_products desc
limit 10;

-- Bed table and bath is the largest product category with 3,029 products followed by sport leisure with 2867.

# Q8. What are the top 10 citites with highest no. of customers?
select 
	customer_city,
    count(*) as total_customers
from customers
group by customer_city
order by total_customers desc
limit 10;
 	
-- Sao Paulo has by far the highest number of customers (15,540), followed by Rio De Janeiro (6,882). 
-- The large difference between the top two cities and the others shows that customers are highly concentrated in major cities.

# Q9. During what time of day do Brazilian customers mostly place their order?
select 
	case
		when hour(order_purchase_timestamp) between 0 and 6 then 'Dawn'
        when hour(order_purchase_timestamp) between 7 and 12 then 'Morning'
        when hour(order_purchase_timestamp) between 13 and 18 then 'Afternoon'
        when hour(order_purchase_timestamp) between 19 and 23 then 'Night'
	end as time_of_day,
    count(*) as total_orders
    from orders
    group by time_of_day
    order by total_orders desc;

-- Customers mostly place their orders in the afternoon (13-18 hrs), with 38,135 orders, followed by night and morning.
-- Dawn has the lowest number of orders with only 5,242 orders.

# Q10. What is the month on month number of orders placed in each state? 
select
	c.customer_state,
    year(o.order_purchase_timestamp) as order_year,
    month(o.order_purchase_timestamp) as order_month,
    count(*) as total_orders
from orders as o
join customers as c
	 on o.customer_id = c.customer_id
group by
	c.customer_state,
    year(o.order_purchase_timestamp),
    month(o.order_purchase_timestamp)
order by
	c.customer_state,
    order_year,
    order_month
    
-- The results show the month-on-month number of orders for each state.
-- Order volumes vary considerably across states and months, with larger states generally contributing more orders.

# Q11. How are customers distributed across all the state?
select 
	customer_state,
    count(*) as total_customers,
    round(count(*) * 100.0 / (select count(*) from customers), 2) as customer_percentage
from customers
group by customer_state
order by total_customers desc;

# Analysis:
-- São Paulo (SP) has the highest customer concentration, with 41,746
-- customers, representing 41.98% of the total customer base.
-- Rio de Janeiro (RJ) follows with 12,852 customers (12.92%),
-- while Minas Gerais (MG) accounts for 11,635 customers (11.70%).
-- The top three states contribute approximately 66.60% of all customers.
-- This indicates that Target Brazil's customer base is concentrated
-- primarily in the southeastern region of Brazil.

# Q12. % increase in cost of orders from 2017-2018 (Jan-Aug)
select 
	year(o.order_purchase_timestamp) as payment_year,
    sum(p.payment_value) as total_payment_value
from payments p
join orders o
	on p.order_id = o.order_id
where year(order_purchase_timestamp) in (2017, 2018)
	and month(o.order_purchase_timestamp) between 1 and 8
group by year(o.order_purchase_timestamp)
order by payment_year;

# Analysis:
-- The total payment value for orders placed from January to August increased from 3,669,022.12 in 2017 to 8,694,733.84 in 2018.
-- This represents an increase of approximately 136.98%, indicating strong growth in order value during the first eight months of 2018.
-- The payments and orders tables were joined using order_id because payment_value is stored in payments, while the order purchase date is stored in orders.

# Q13. What is the total and average order price for each state?
SELECT
	c.customer_state,
    SUM(oi.price) AS total_order_price,
    ROUND(AVG(oi.price), 2) AS average_order_price
FROM order_items oi
JOIN orders o
	ON oi.order_id = o.order_id
JOIN customers c
	ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_order_price DESC;

# Analysis:
-- The total and average order item price were calculated for each customer state by joining order_items with orders and customers.
-- São Paulo (SP) has the highest total order price, followed by Rio de Janeiro (RJ) and Minas Gerais (MG), indicating that these
-- states contribute significantly to the overall sales value.
-- Average prices vary across states, with some states having a relatively higher average item price despite lower total sales.

# Q14. Total & Average Order Freight for each state.
select 
	c.customer_state,
    sum(oi.freight_value) as total_freight_value,
    round(avg(oi.freight_value), 2) as average_freight_value
from order_items oi
join orders o
	on oi.order_id = o.order_id
join customers c
	on o.customer_id = c.customer_id
group by c.customer_state
order by 
	total_freight_value desc;
    
# Analysis:
-- The total and average freight value were calculated for each
-- customer state by joining order_items, orders, and customers.
-- São Paulo (SP) has the highest total freight value, followed by
-- Rio de Janeiro (RJ) and Minas Gerais (MG), mainly reflecting their
-- higher order volumes. However, states such as Pernambuco (PE)
-- have a much higher average freight value, indicating relatively
-- higher shipping costs per order item.

# Q15. Days taken to deliver each order + difference from estimated delivery
select
	order_id,
    order_purchase_timestamp,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    
    datediff(
			order_delivered_customer_date,
            order_purchase_timestamp
	) as time_to_deliver,
    
    datediff(
			order_delivered_customer_date,
            order_estimated_delivery_date
	) as diff_estimated_delivery
    
from orders
where year(order_delivered_customer_date) > 0
order by time_to_deliver;

# Analysis:
-- DATEDIFF() was used to calculate the number of days taken to deliver each order and the difference between actual and estimated delivery dates. 
-- Negative values in diff_estimated_delivery indicate that orders were delivered earlier than the estimated delivery date, while positive values indicate 
-- late delivery.
-- Orders without a valid delivery date were excluded from the analysis.

# Q16. Top 5 states with highest and lowest average freight value
select *
from (
	select
		c.customer_state,
		round(avg(oi.freight_value), 2) as average_freight_value,
		'Highest' as category
	from order_items oi
	join orders o
		on oi.order_id = o.order_id
	join customers c
		on o.customer_id = c.customer_id
	group by c.customer_state
	order by average_freight_value desc
	limit 5)
as highest_freight

union all

select *
from (
	select
		c.customer_state,
        round(avg(oi.freight_value), 2) as average_freight_value,
        'Lowest' as category
	from order_items as oi
    join orders o 
		on oi.order_id = o.order_id
	join customers c
		on o.customer_id = c.customer_id
	group by c.customer_state
    order by average_freight_value asc
    limit 5
) as lowest_freight;

# Analysis:
-- The analysis identifies the top 5 and bottom 5 states based on average freight value. 
-- Roraima (RR) has the highest average, freight value at 42.98, followed by Paraíba (PB) at 42.72.
-- São Paulo (SP) has the lowest average freight value at 15.15,
-- followed by Paraná (PR) and Minas Gerais (MG). This indicates significant variation in shipping costs across states, with
-- some states facing considerably higher average freight charges.

# Q17. Top 5 states with highest and lowest average delivery time
select *
from (
    select
        c.customer_state,
        round(
            avg(
                datediff(
                    o.order_delivered_customer_date,
                    o.order_purchase_timestamp
                )
            ), 2
        ) as average_delivery_time,
        'Highest' as category
    from orders o
    join customers c
        on o.customer_id = c.customer_id
    where year(o.order_delivered_customer_date) > 0
    group by c.customer_state
    order by average_delivery_time desc
    limit 5
) as highest_delivery

union all

select *
from (
    select
        c.customer_state,
        round(
            avg(
                datediff(
                    o.order_delivered_customer_date,
                    o.order_purchase_timestamp
                )
            ), 2
        ) AS average_delivery_time,
        'Lowest' AS category
    from orders o
    join customers c
        on o.customer_id = c.customer_id
    where year(o.order_delivered_customer_date) > 0
    group by c.customer_state
    order by average_delivery_time asc
    limit 5
) as lowest_delivery;

# Analysis:
-- The average delivery time was calculated for each customer state using the difference between the order purchase date and the actual delivery date. 
-- Roraima (RR) has the highest average delivery time at 29.34 days, while São Paulo (SP) has the lowest at 8.70 days.
-- This shows significant variation in delivery performance across states, with some regions experiencing substantially longer delivery times.

# Q18. Top 5 states where delivery is fastest compared to estimated date
select
    c.customer_state,
    round(
        avg(
            datediff(
                o.order_delivered_customer_date,
                o.order_estimated_delivery_date
            )
        ), 2
    ) as average_difference_from_estimate
from orders o
join customers c
    on o.customer_id = c.customer_id
where year(o.order_delivered_customer_date) > 0
group by c.customer_state
order by average_difference_from_estimate asc
limit 5;

# Analysis:
-- The average difference between actual and estimated delivery dates
-- was calculated for each customer state. Acre (AC) had the fastest
-- delivery compared with the estimated date, with orders arriving
-- approximately 20.73 days earlier on average. It was followed by
-- Rondônia (RO), Amapá (AP), Amazonas (AM), and Roraima (RR).
-- The negative values indicate that orders were delivered earlier
-- than the estimated delivery dates in these states.

# Q19. Month-on-month number of orders using different payment types
select
    year(o.order_purchase_timestamp) as order_year,
    month(o.order_purchase_timestamp) as order_month,
    p.payment_type,
    count(distinct p.order_id) as total_orders
from payments p
join orders o
    on p.order_id = o.order_id
group by
    year(o.order_purchase_timestamp),
    month(o.order_purchase_timestamp),
    p.payment_type
order by
    order_year,
    order_month,
    p.payment_type;
    
# Analysis:
-- The month-on-month number of orders was analyzed by payment type using the order purchase date. 
-- Credit card is the most frequently used payment type across the observed months, while debit card, UPI, 
-- and voucher account for smaller shares of orders. 
-- The results also show a strong increase in payment-based order activity as the e-commerce business expanded from 2016 to 2018.

# Q20. Number of orders based on payment installments
select
    payment_installments,
    count(distinct order_id) as total_orders
from payments
group by payment_installments
order by payment_installments;

# Analysis:
-- The number of orders was analyzed based on the number of payment installments. 
-- One-installment payments are the most common, with 49,060 orders, followed by two and three installments. 
-- Overall, customers show a stronger preference for fewer installments, although some higher installment options are also used.
-- The small number of orders with zero installments may represent cases where installments were not applicable or recorded differently.