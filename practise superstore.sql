use batch5
select * from People$
select * from Returns$
Select * from SalesOrder$
---practise questions------------practise questions-------------------practise questions---------------------------practise questions---------------------------------------------
---- WHERE Clause & Operators (16 Qs)----------------------------
--1  Retrieve all columns for orders shipped via Same Day.
SELECT * FROM SalesOrder$ WHERE [Ship Mode] = 'Same Day'

--List all orders where region = 'West' and category = 'Furniture'.
select * from SalesOrder$ Where region = 'West' And Category = 'Furniture'

--3. Find all orders with sales > 500.
select * from SalesOrder$ where Sales > 500

--4. Find all orders with discount = 0.
select * from SalesOrder$ where Discount = 0

--5. List orders where quantity BETWEEN 5 AND 10.
select * from SalesOrder$ Where Quantity Between 5 and 10

--6. Find all orders where state IN ('California', 'New York', 'Texas').
SELECT *
FROM SalesOrder$
WHERE state IN ('California', 'New York', 'Texas');

--7. Find orders where profit < 0 (loss-making line items).
select * from SalesOrder$ where Profit < 0

--8. List orders where ship_mode <> 'Standard Class'.
Select * from SalesOrder$ where [Ship Mode]='Standard Class'

--9. Find orders where sales > 1000 AND profit < 0 (high sales but a loss — investigate discount impact).
Select * from SalesOrder$ where Sales > 1000 And Profit < 0

--10. Find orders where discount BETWEEN 0.2 AND 0.5 AND category = 'Technology'.
Select * from SalesOrder$ Where Discount between 0.2 And 0.5 And Category = 'Technology'

--11. Retrieve orders where region NOT IN ('West', 'East').
SELECT * FROM SalesOrder$ WHERE Region NOT IN ('West', 'East')

--12. Find orders placed in 2017 where segment = 'Corporate' (use a date range, not YEAR() yet).
Select * from SalesOrder$ Where [Ship Date] BETWEEN '2017-01-01' AND '2017-12-31' AND segment = 'Corporate';

--13. List orders where customer_name IS NOT NULL and postal_code IS NULL (data-quality style check)
Select * from SalesOrder$ Where [Customer Name] IS NOT NULL  AND [Postal Code] IS NULL

--14. Write a query to flag "high-risk discount" orders: discount > 0.3 AND profit < 0 AND sales > 200 — a pattern finance teams use to catch margin-eroding promos.

SELECT *,
       CASE
           WHEN discount > 0.3
                AND profit < 0
                AND sales > 200
           THEN 'High Risk'
           ELSE 'Normal'
       END AS risk_flag
FROM SalesOrder$

---15. Using only WHERE (no JOIN yet), find all distinct order_ids from orders that also appear as a literal list you paste in
--— practice WHERE order_id IN (...) with 5 real order IDs from your data.
select distinct [Order ID] from SalesOrder$ where [Order ID] in ('CA-2016-164511' ,'US-2017-168116', 'US-2017-168116','CA-2014-157784'
,'CA-2015-119291')

---16. Combine AND/OR correctly: find orders where (category = 'Furniture' AND profit < 0) OR 
--(category = 'Technology' AND discount > 0.4). Explain why parentheses matter here.
select  * from SalesOrder$ where (category = 'Furniture' AND profit < 0) OR 
(category = 'Technology' AND discount > 0.4)


-------------. LIKE / Pattern Matching (10 Qs)--------------------------------------------------------------------
---17. Find all customers whose name starts with 'A'.
select * from SalesOrder$ where [Customer Name] like 'A%'

---18. Find all products whose name contains the word 'Chair'.
select * from SalesOrder$ where [Customer Name] like '%Chair%'

--19. Find all cities that end with 'ville'.
select * from SalesOrder$ where city like '%ville'

---20. Find all order_ids that start with 'CA-'.
select * from SalesOrder$ where [Order ID] like 'CA-%'

--21. Find all order_ids that start with 'US-2017'.
select * from SalesOrder$ where [Order ID] like 'US-2017%'

---22. Find product names containing 'Desk' but NOT containing 'Lamp'.
select * from SalesOrder$ where [Product Name] like '%Desk%' And [Product Name] NOT LIKE '%Lamp%'

--23. Find customers whose name has exactly two words where the second word starts with 'S' (hint: use LIKE '% S%').
select * from SalesOrder$ where [Customer Name] like '_s'

---24. Find all states containing an underscore-position-sensitive pattern: any state where the 2nd character is 'e' (use _e%).
select * from SalesOrder$ where state like '_e%'

--25. Using LIKE with ESCAPE, search for a literal % or _ character inside product_name if any exist (data-cleaning scenario).
      SELECT *
FROM SalesOrder$
WHERE [Product Name] LIKE '%\%%' ESCAPE '\'
   OR [Product Name] LIKE '%\_%' ESCAPE '\';   
   
---26. Combine LIKE with CASE to bucket product names into "Contains 'Premium'", "Contains 'Standard'",
--"Other" — common in catalog-tagging pipelines.
SELECT [Product Name],
       CASE
           WHEN [Product Name] LIKE '%Premium%' THEN ' Premium'
           WHEN [Product Name] LIKE '%Standard%' THEN 'Standard'
           ELSE 'Other'
       END AS Product_Tag
FROM SalesOrder$;

------------------------------------ ORDER BY Clause (9 Qs)-----------------------------------------------
--27. List all orders sorted by sales descending.
select * from SalesOrder$ order by sales desc

---28. List all customers sorted by customer_name ascending.
select * from SalesOrder$ order by [Customer Name] asc

---29. List orders sorted by order_date ascending, then sales descending.
select * from SalesOrder$ order by [Order Date] asc, Sales desc

---30 .Show the top 10 highest-profit orders using ORDER BY ... LIMIT (or TOP in SQL Server).
select top 1 * from SalesOrder$ order by profit desc;
