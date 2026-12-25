-- Q1. Total revenue by gender
SELECT gender, SUM(purchase_amount) AS revenue
FROM customer
GROUP BY gender;

-- Q2. Customers who used a discount but spent more than the average purchase amount
SELECT customer_id, purchase_amount
FROM customer
WHERE discount_applied = 'Yes'
  AND purchase_amount > (SELECT AVG(purchase_amount) FROM customer);

-- Q3. Top 5 products by average review rating
SELECT item_purchased, ROUND(AVG(review_rating)::numeric, 2) AS average_rating
FROM customer
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC, item_purchased
LIMIT 5;

-- Q4. Average purchase amount: Standard vs Express shipping
SELECT shipping_type, ROUND(AVG(purchase_amount), 2) AS avg_spend
FROM customer
WHERE shipping_type IN ('Standard', 'Express')
GROUP BY shipping_type;

-- Q5. Do subscribers spend more than non-subscribers?
SELECT subscription_status,
       COUNT(customer_id) AS total_customers,
       ROUND(AVG(purchase_amount), 2) AS avg_spend,
       SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY subscription_status
ORDER BY total_revenue DESC, avg_spend DESC;

-- Q6. Top 5 products by percentage of purchases with a discount
SELECT item_purchased,
       ROUND(100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC, item_purchased
LIMIT 5;

-- Q7. Number of New, Returning and Loyal customers
SELECT CASE
           WHEN previous_purchases = 1 THEN 'New'
           WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
           ELSE 'Loyal'
       END AS customer_segment,
       COUNT(*) AS customer_count
FROM customer
GROUP BY 1
ORDER BY customer_count DESC;

-- Q8. Top 3 most purchased products in each category
WITH ranked_products AS (
    SELECT category, item_purchased, COUNT(*) AS purchase_count,
           ROW_NUMBER() OVER (PARTITION BY category
                              ORDER BY COUNT(*) DESC, item_purchased) AS rn
    FROM customer
    GROUP BY category, item_purchased
)
SELECT category, item_purchased, purchase_count
FROM ranked_products
WHERE rn <= 3
ORDER BY category, rn;

-- Q9. Are repeat buyers (more than 5 previous purchases) more likely to subscribe?
SELECT CASE WHEN previous_purchases > 5 THEN 'Repeat' ELSE 'Other' END AS buyer_type,
       COUNT(*) AS customers,
       ROUND(100.0 * AVG(CASE WHEN subscription_status = 'Yes' THEN 1 ELSE 0 END), 2) AS subscription_rate
FROM customer
GROUP BY 1;

-- Q10. Revenue by age group
SELECT age_group, SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;

-- Q11. Average spend with and without discounts
SELECT discount_applied,
       COUNT(*) AS purchases,
       ROUND(AVG(purchase_amount), 2) AS avg_spend,
       SUM(purchase_amount) AS revenue
FROM customer
GROUP BY discount_applied;

-- Q12. Revenue and average spend by customer segment
SELECT CASE
           WHEN previous_purchases = 1 THEN 'New'
           WHEN previous_purchases BETWEEN 2 AND 10 THEN 'Returning'
           ELSE 'Loyal'
       END AS customer_segment,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount), 2) AS avg_spend,
       SUM(purchase_amount) AS revenue
FROM customer
GROUP BY 1
ORDER BY revenue DESC;

-- Q13. Top 2 categories in each season by revenue
WITH season_sales AS (
    SELECT season, category, SUM(purchase_amount) AS revenue,
           ROW_NUMBER() OVER (PARTITION BY season
                              ORDER BY SUM(purchase_amount) DESC, category) AS rn
    FROM customer
    GROUP BY season, category
)
SELECT season, category, revenue
FROM season_sales
WHERE rn <= 2
ORDER BY season, rn;

-- Q14. Top 10 states by revenue
SELECT location, SUM(purchase_amount) AS revenue
FROM customer
GROUP BY location
ORDER BY revenue DESC, location
LIMIT 10;
