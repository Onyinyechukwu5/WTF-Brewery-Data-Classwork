SELECT * FROM breweries

--What is the total revenue and total profit from all sales
SELECT SUM(costs) AS total_revenue, SUM(profit) AS total_profit 
FROM breweries;

--What is the total revenue and profit by year?
SELECT SUM(costs) AS total_revenue, SUM(profit) AS total_profit, years
FROM breweries 
GROUP BY years
ORDER BY total_revenue DESC; 

--Formatted
SELECT to_char(SUM(costs), 'FM999,999,999,999') AS total_revenue, to_char(SUM(profit), 'FM999,999,999,999' ) AS total_profit, years
FROM breweries 
GROUP BY years
ORDER BY total_revenue DESC; 

--What is the total quantity and revenue sold by brand?
SELECT brands, SUM(quantity) AS QTY, SUM(costs) AS total_revenue
FROM breweries
GROUP BY brands
ORDER BY QTY DESC;

--Which sales rep generated the highest total revenue?
SELECT SUM(costs) AS total_revenue, sales_rep
FROM breweries
GROUP BY sales_rep
LIMIT 1;

--What is the total profit by country?
SELECT SUM(profit) AS total_profit, countries
FROM breweries
GROUP BY countries;

--What is the total quantity sold by region and country?
SELECT SUM(quantity) AS QTY, region, countries
FROM breweries
GROUP by region, countries
ORDER by QTY DESC;

--What is the average unit price for each brand?
SELECT AVG(unit_price) AS avg_price, brands
FROM breweries
GROUP BY brands;

--What is the monthly revenue for the year 2019?
SELECT Months, SUM(costs) AS Monthly_revenue
FROM breweries
WHERE years = 2019
GROUP BY months
ORDER BY monthly_revenue DESC;

--For each brand, which year had the highest revenue?
SELECT years, brands, SUM(costs) AS highest_revenue
FROM breweries
GROUP BY years, brands
ORDER BY highest_revenue  DESC
LIMIT 1;

/*Which transactions have a profit margin greater than 30%? Profit margin = PROFIT /
COSTS */

SELECT brands, (SUM(profit)/SUM(costs))*100 AS profit_margin
FROM breweries
GROUP BY brands
HAVING (SUM(profit)/SUM(costs))*100 > 30;

--What is the total revenue by brand and country combination?
SELECT brands, countries, SUM(costs) AS total_revenue
FROM breweries
GROUP BY brands, countries;

--How many sales records does each sales rep have?
SELECT sales_rep, COUNT(*) AS no_of_sales
FROM breweries
GROUP BY sales_rep
ORDER BY no_of_Sales DESC;

--For each region, which brand generated the highest profit?
SELECT region, brands, SUM(profit) AS highest_profit
FROM breweries
GROUP BY region, brands
ORDER BY highest_profit DESC;

--What is the total revenue and profit by country and year?
SELECT countries, years, SUM(costs) AS total_revenue, SUM(profit) AS total_profit
FROM breweries
GROUP BY countries, years
ORDER BY total_profit DESC;

--Are there any duplicate SALES_ID values in the data?
SELECT sales_id, COUNT(*) AS count_of_sales_id
FROM breweries
GROUP BY sales_id
HAVING COUNT(*) > 1;