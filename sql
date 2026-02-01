️ SELECT – Pull data from a table
Syntax:
SELECT column1, column2 FROM table_name;
Example:
sql
SELECT name, city FROM customers;

  To get everything use:
sql
SELECT * FROM customers;


️ WHERE – Filter specific rows
Syntax:
SELECT columns FROM table_name WHERE condition;
Example:
sql
SELECT name FROM customers WHERE city = 'Delhi';

  Operators you can use:
- =, !=, >, <, >=, <=
- LIKE (pattern match)
- BETWEEN, IN, IS NULL

️ ORDER BY – Sort results
Syntax:
SELECT columns FROM table_name ORDER BY column ASC|DESC;
Example:
sql
SELECT name, age FROM employees ORDER BY age DESC;

️ LIMIT – Restrict number of results
Syntax:
SELECT columns FROM table_name LIMIT number;
Example:
sql
SELECT * FROM products LIMIT 5;

Quick Practice Task:
Write a query to:
* Get top 10 highest-paid employees in 'Marketing'
* Show name, salary, and department
* Sort salary high to low
sql
SELECT name, salary, department
FROM employees
WHERE department = 'Marketing'
ORDER BY salary DESC
LIMIT 10;


 SQL Interview Q&A 

Q1. What does the SELECT statement do in SQL?
Answer:
It retrieves data from one or more columns in a table.
sql
SELECT name, city FROM customers;


Q2. How would you fetch all the columns from a table?
Answer:
Use SELECT * to get every column.
sql
SELECT * FROM orders;


Q3. What’s the difference between WHERE and HAVING?
Answer:
- WHERE filters rows before grouping
- HAVING filters after GROUP BY
You use WHERE with raw data, HAVING with aggregated data.

Q4. Write a query to find all products with price> 500.
Answer:
sql
SELECT * FROM products WHERE price> 500;


Q5. How do you sort data by two columns?
Answer:
Use ORDER BY col1, col2.
sql
SELECT name, department FROM employees ORDER BY department ASC, name ASC;


Q6. What does LIMIT 1 do in a query?
Answer:
It returns only the first row of the result.
sql
SELECT * FROM customers ORDER BY created_at DESC LIMIT 1;


Q7. Write a query to get names of top 5 students by marks.
Answer:
sql
SELECT name, marks
FROM students
ORDER BY marks DESC
LIMIT 5;


Q8. Can you use ORDER BY without WHERE?
Answer:
Yes. ORDER BY works independently. It sorts all data unless filtered with WHERE.

  understand Filtering with SQL Operators (IN, OR, AND, NOT, BETWEEN)
Today, let's understand Filtering with SQL Operators (`IN`, `OR`, `AND`, `NOT`, `BETWEEN`)

*SQL Basics* 

Filtering helps you narrow down results based on specific conditions. 

*1️ `IN` – Match multiple values*
*Syntax:*
```sql
SELECT columns FROM table_name WHERE column IN (value1, value2,...);
```
  *Example:*

Get customers from specific cities

```sql
SELECT name, city FROM customers
WHERE city IN ('Delhi', 'Mumbai', 'Chennai');
```

*2️ `OR` – Match any of multiple conditions*
*Syntax:*
```sql
SELECT columns FROM table_name WHERE condition1 OR condition2;
```
  *Example:*

Get employees from HR or Finance

```sql
SELECT name FROM employees
WHERE department = 'HR' OR department = 'Finance';
```

*3️ `AND` – Match all conditions*
*Syntax:*
```sql
SELECT columns FROM table_name WHERE condition1 AND condition2;
```
  *Example:*

Get Sales employees earning more than 60,000

```sql
SELECT name FROM employees
WHERE department = 'Sales' AND salary> 60000;
```

*4️ `NOT` – Exclude specific values or conditions*
*Syntax:*
```sql
SELECT columns FROM table_name WHERE NOT condition;
```
  *Example:*

Get all products except Electronics

```sql
SELECT * FROM products
WHERE NOT category = 'Electronics';
```

*5️`BETWEEN` – Match a range of values (inclusive)*
*Syntax:*
```sql
SELECT columns FROM table_name WHERE column BETWEEN value1 AND value2;
```
  *Example:*

Get employees with salary between 50,000 and 100,000

```sql
SELECT name, salary FROM employees
WHERE salary BETWEEN 50000 AND 100000;
```

 *Quick Practice Task:*
Write a query to:
- Get all employees in 'IT' or 'HR'
- Who earn more than 50,000
- Show name, department, and salary
```sql
SELECT name, department, salary
FROM employees
WHERE department IN ('IT', 'HR')
AND salary> 50000;
```

*SQL Filtering Interview Q&A* 

*Q1. What’s the difference between `AND` and `OR`?*
*A:*
- `AND` requires *all* conditions to be true
- `OR` requires *at least one* condition to be true

*Q2. Can you combine `AND` and `OR` in one query?*
*A:* Yes, but use parentheses to control logic:
```sql
SELECT * FROM employees
WHERE (department = 'Sales' OR department = 'Marketing')
AND salary> 60000;
```

*Q3. What does `NOT IN` do?*
*A:* Excludes rows with values in the list:
```sql
SELECT * FROM customers
WHERE city NOT IN ('Delhi', 'Mumbai');
```

*Q4. Can `BETWEEN` be used with dates?*
*A:* Absolutely!
```sql
SELECT * FROM orders
WHERE order_date BETWEEN '2025-01-01' AND '2025-01-31';
```

*Q5. What’s the difference between `IN` and multiple `OR`s?*
*A:* `IN` is cleaner and more concise:
```sql
-- Instead of:
WHERE city = 'A' OR city = 'B' OR city = 'C'

-- Use:
WHERE city IN ('A', 'B', 'C');

 *SQL Functions* 

️1. Aggregate Functions  
These return *a single result* from a group of rows.

*COUNT()* – Counts rows  
```sql
SELECT COUNT(*) FROM employees;
```

*SUM()* – Adds values  
```sql
SELECT SUM(salary) FROM employees WHERE department = 'IT';
```

*AVG()* – Returns average  
```sql
SELECT AVG(age) FROM customers;
```

*MAX() / MIN()* – Highest or lowest value  
```sql
SELECT MAX(salary), MIN(salary) FROM employees;
```

️2. String Functions

*UPPER() / LOWER()* – Change case  
```sql
SELECT UPPER(name), LOWER(city) FROM customers;
```

*CONCAT()* – Join strings  
```sql
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM users;
```

*SUBSTRING()* – Extract part of a string  
```sql
SELECT SUBSTRING(name, 1, 3) FROM products;
```

*LENGTH()* – Length of string  
```sql
SELECT LENGTH(description) FROM products;
```

️3. Date Functions

*CURRENT_DATE / NOW()* – Current date/time  
```sql
SELECT CURRENT_DATE, NOW();
```

*DATE_ADD() / DATE_SUB()* – Add or subtract days  
```sql
SELECT DATE_ADD(hire_date, INTERVAL 30 DAY) FROM employees;
```

*DATEDIFF()* – Difference between dates  
```sql
SELECT DATEDIFF(end_date, start_date) FROM projects;
```

*YEAR() / MONTH() / DAY()* – Extract parts  
```sql
SELECT YEAR(order_date), MONTH(order_date) FROM orders;
```

️4. Mathematical Functions

*ROUND()* – Round decimals  
```sql
SELECT ROUND(price, 2) FROM products;
```

*CEIL() / FLOOR()* – Round up/down  
```sql
SELECT CEIL(4.2), FLOOR(4.8);
```

*ABS()* – Absolute value  
```sql
SELECT ABS(balance) FROM accounts;
```

️5. Conditional Function

*COALESCE()* – Returns first non-null value  
```sql
SELECT COALESCE(phone, 'Not Provided') FROM customers;
```

*CASE* – If/else logic in SQL  
```sql
SELECT name,  
  CASE  
    WHEN salary > 50000 THEN 'High'  
    WHEN salary BETWEEN 30000 AND 50000 THEN 'Medium'  
    ELSE 'Low'  
  END AS salary_band  
FROM employees;
```

 *SQL GROUP BY & HAVING*  

*What is GROUP BY?*  
`GROUP BY` is used to group rows that have the same values in one or more columns. It’s mostly used with *aggregate functions* like `SUM()`, `COUNT()`, `AVG()` to get summarized results.

*What is HAVING?*  
`HAVING` is like `WHERE`, but it works *after* grouping. It filters the grouped results. You can’t use aggregate functions in `WHERE`, so we use `HAVING` instead.

* Problem 1:*  
You want to find total sales made in each city.

```sql
SELECT city, SUM(sales) AS total_sales  
FROM customers  
GROUP BY city;
```

 This groups the sales by city and shows total per group.

* Problem 2:*  
Now, show only those cities where total sales are above ₹50,000.

```sql
SELECT city, SUM(sales) AS total_sales  
FROM customers  
GROUP BY city  
HAVING total_sales > 50000;
```

 `HAVING` filters the result *after* grouping.  

* Problem 3:*  
Find departments with more than 10 active employees.

```sql
SELECT department, COUNT(*) AS emp_count  
FROM employees  
WHERE active = 1  
GROUP BY department  
HAVING emp_count > 10;
```

 *SQL JOINS* 

JOINS let you combine data from two or more tables based on related columns.

️1. INNER JOIN*  
Returns only *matching rows* from both tables.

*Problem:* Get customers with their orders.

```sql
SELECT c.name, o.order_id  
FROM customers c  
INNER JOIN orders o ON c.id = o.customer_id;
```

 Only shows customers *who have orders*.

️2. LEFT JOIN (or LEFT OUTER JOIN)*  
Returns *all rows from the left table* + matching rows from the right table. If no match, fills with NULL.

*Problem:* Show all customers, even if they didn’t order.

```sql
SELECT c.name, o.order_id  
FROM customers c  
LEFT JOIN orders o ON c.id = o.customer_id;
```

 Includes customers *without orders*.

️3. RIGHT JOIN*  
Opposite of LEFT JOIN: keeps *all rows from the right table*.

️4. FULL OUTER JOIN*  
Returns *all rows* from both tables. Where there’s no match, it shows NULL.

```sql
SELECT c.name, o.order_id  
FROM customers c  
FULL OUTER JOIN orders o ON c.id = o.customer_id;
```

 Includes customers *with or without orders* and orders *with or without customers*.

️5. SELF JOIN*  
Table joins with itself.

*Problem:* Show employees and their managers.

```sql
SELECT e.name AS employee, m.name AS manager  
FROM employees e
JOIN employees m ON e.manager_id = m.id;
```

 *SQL CASE Statement* 

The `CASE` statement lets you apply *conditional logic* inside SQL queries — like `if/else` in programming.

️1. Basic CASE Syntax*  
```sql
SELECT name, salary,
  CASE  
    WHEN salary > 80000 THEN 'High'  
    WHEN salary BETWEEN 50000 AND 80000 THEN 'Medium'  
    ELSE 'Low'  
  END AS salary_level  
FROM employees;
```
Categorizes salaries as *High*, *Medium*, or *Low*.

️2. CASE in ORDER BY*  
Sort based on custom logic.

```sql
SELECT name, department  
FROM employees  
ORDER BY  
  CASE department  
    WHEN 'HR' THEN 1  
    WHEN 'Engineering' THEN 2  
    ELSE 3  
  END;
```
 HR shows up first, then Engineering, then others.

️3. CASE in WHERE Clause*  
Control filtering logic conditionally.

```sql
SELECT *  
FROM orders  
WHERE status =  
  CASE  
    WHEN customer_type = 'VIP' THEN 'priority'  
    ELSE 'standard'  
  END;
```

️4. Nested CASE (Advanced)*  
```sql
SELECT name, marks,  
  CASE  
    WHEN marks >= 90 THEN 'A'  
    WHEN marks >= 75 THEN  
      CASE WHEN marks >= 85 THEN 'B+' ELSE 'B' END  
    ELSE 'C'  
  END AS grade  
FROM students;
```

 *SQL Window Functions* 

Window functions perform *calculations across rows* that are related to the current row — without collapsing the result like GROUP BY.

️1. ROW_NUMBER()* – Assigns a unique row number per partition  
```sql
SELECT name, department,
  ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS rank
FROM employees;
```
Gives ranking *within each department*

️2. RANK() & DENSE_RANK()* – Ranking with gaps (RANK) or without gaps (DENSE_RANK)  
```sql
SELECT name, salary,
  RANK() OVER (ORDER BY salary DESC) AS rank
FROM employees;
```

️3. LAG() & LEAD()* – Access previous or next row value  
```sql
SELECT name, salary,
  LAG(salary) OVER (ORDER BY salary) AS prev_salary,
  LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;
```
Compare salary trends row-wise

️4. SUM(), AVG(), COUNT() OVER()* – Running totals, moving averages, etc.  
```sql
SELECT department, salary,
  SUM(salary) OVER (PARTITION BY department) AS dept_total
FROM employees;
```

️5. NTILE(n)* – Divides rows into *n equal buckets*  
```sql
SELECT name, salary,
  NTILE(4) OVER (ORDER BY salary DESC) AS quartile
FROM employees;
```







  

