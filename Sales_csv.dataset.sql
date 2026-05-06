SELECT * FROM sales_project.sales_csv;
SELECT SUM(Profit) AS total_profit FROM sales_project.sales_csv;
SELECT COUNT(DISTINCT `Order ID`) AS total_orders FROM sales_project.sales_csv;
SELECT Region, SUM(Sales) AS total_sales
FROM sales_project.sales_csv
GROUP BY Region
ORDER BY total_sales DESC;
SELECT Category, SUM(Profit) AS total_profit
FROM sales_project.sales_csv
GROUP BY Category
ORDER BY total_profit DESC;
SELECT `Product Name`, SUM(Sales) AS total_sales
FROM sales_project.sales_csv
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;
SELECT `Customer Name`, SUM(Sales) AS total_spent
FROM sales_project.sales_csv
GROUP BY `Customer Name`
ORDER BY total_spent DESC
LIMIT 10;
SELECT 
    MONTH(`Order Date`) AS month,
    SUM(Sales) AS total_sales
FROM sales_project.sales_csv
GROUP BY month
ORDER BY month;
SELECT 
    `Customer Name`,
    SUM(Sales) AS total_spent,
    CASE
        WHEN SUM(Sales) > 10000 THEN 'High Value'
        WHEN SUM(Sales) BETWEEN 5000 AND 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM
    sales_project.sales_csv
GROUP BY `Customer Name`;
SELECT 
    Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM sales_project.sales_csv
GROUP BY Category;


