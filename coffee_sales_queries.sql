-- 1. Total Revenue by Product (Used for Top 5 ranking)
SELECT
    coffee_name,
    ROUND(SUM(money), 2) AS total_revenue
FROM
    coffe_sales
GROUP BY
    coffee_name
ORDER BY
    total_revenue DESC;

-- 2. Average Revenue Per Item by Product (Used for High-Value Analysis)
SELECT
    coffee_name,
    ROUND(AVG(money), 2) AS average_revenue
FROM
    coffe_sales
GROUP BY
    coffee_name
ORDER BY
    average_revenue DESC;

-- 3. Sales by Day of Week and Product (Used for Day-Specific Dominance)
SELECT
    DAYNAME(date) AS day_of_week,
    coffee_name,
    COUNT(*) AS sale_count,
    ROUND(SUM(money), 2) AS revenue
FROM
    coffe_sales
GROUP BY
    DAYNAME(date), coffee_name
HAVING
    sale_count > 10
ORDER BY
    day_of_week, revenue DESC;

-- 4. Sales by Hour of Day (Used for Hourly Peak Identification)
SELECT
    HOUR(time) AS hour_of_day,
    coffee_name,
    COUNT(*) AS sale_count,
    ROUND(SUM(money), 2) AS revenue
FROM
    coffe_sales
GROUP BY
    HOUR(time), coffee_name
HAVING
    sale_count > 10
ORDER BY
    hour_of_day, revenue DESC;

-- 5. Total and Average Daily Revenue
SELECT
    DATE(date) AS sale_date,
    COUNT(*) AS num_sales,
    ROUND(SUM(money), 2) AS total_revenue,
    ROUND(AVG(money), 2) AS average_transaction
FROM
    coffe_sales
GROUP BY
    DATE(date)
ORDER BY
    sale_date;

-- 6. Peak Hours Analysis (Finding Top 3 Peaks by Volume and Revenue)
WITH hourly_stats AS (
    SELECT
        HOUR(time) AS hour_of_day,
        COUNT(*) AS transactions,
        ROUND(SUM(money), 2) AS revenue,
        -- Rank functions to find the top peaks
        RANK() OVER (ORDER BY COUNT(*) DESC) AS volume_rank,
        RANK() OVER (ORDER BY SUM(money) DESC) AS revenue_rank
    FROM
        coffe_sales
    GROUP BY
        HOUR(time)
)
SELECT
    hour_of_day,
    transactions,
    revenue,
    CASE WHEN volume_rank <= 3 THEN 'Peak' ELSE 'Regular' END AS volume_status,
    CASE WHEN revenue_rank <= 3 THEN 'Peak' ELSE 'Regular' END AS revenue_status
FROM
    hourly_stats
ORDER BY
    hour_of_day;

-- 7. Day of Week with Highest Total Revenue
SELECT
    DAYNAME(date) AS day_of_week,
    ROUND(SUM(money), 2) AS total_revenue
FROM
    coffe_sales
GROUP BY
    DAYNAME(date)
ORDER BY
    total_revenue DESC
LIMIT 1;

-- 8. Sales Volume by Time Segment (Morning, Afternoon, Night)
SELECT
    CASE
        WHEN HOUR(time) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Night'
    END AS time_segment,
    COUNT(*) AS sale_count,
    ROUND(SUM(money), 2) AS total_revenue
FROM
    coffe_sales
GROUP BY
    time_segment
ORDER BY
    sale_count DESC;

-- 9. Payment Method Analysis (Ratio)
SELECT
    cash_type,
    COUNT(*) AS transaction_count,
    ROUND(COUNT(*) / (SELECT COUNT(*) FROM coffe_sales), 4) AS transaction_ratio
FROM
    coffe_sales
WHERE
    cash_type IN ('card', 'cash')
GROUP BY
    cash_type;

-- 10. Average Item Revenue for Payment Methods
SELECT
    cash_type,
    ROUND(AVG(money), 2) AS average_item_revenue
FROM
    coffe_sales
WHERE
    cash_type IN ('card', 'cash')
GROUP BY
    cash_type;
