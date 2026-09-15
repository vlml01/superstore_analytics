

SELECT
    DATE_PART('year', order_date) AS sales_year,
    DATE_PART('month', order_date) AS sales_month,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders
FROM public.superstore
GROUP BY
    sales_year,
    sales_month
ORDER BY
    sales_year,
    sales_month;

    -- Sales Seasonality by Month
SELECT
    DATE_PART('month', order_date) AS sales_month,
    TO_CHAR(order_date, 'Month') AS month_name,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders
FROM public.superstore
GROUP BY
    sales_month,
    month_name
ORDER BY
    sales_month;