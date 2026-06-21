-- Ladder #2
-- 32) How many rows are in the `pets` table?
SELECT count(*)
from pets

-- 33) How many female pets are in the `pets` table?
select count(*)
from pets
where sex = 'F'

-- 34) How many female cats are in the `pets` table?
select count(*)
from pets
where sex = 'F' and species = 'cat'

-- 35) What's the mean age of pets in the `pets` table?
select round(avg(age), 1) as mean_age
from pets

-- 36) What's the mean age of dogs in the `pets` table?
select round(avg(age), 1) as mean_age
from pets
where species = 'dog'

-- 37) What's the mean age of male dogs in the `pets` table?
select round(avg(age), 1) as mean_age
from pets
where species = 'dog' and sex = 'M'


-- 38) What's the count, mean, minimum, and maximum of pet ages in the `pets` table?
SELECT count(age) as total_pets, round(avg(age),1) as avg_age, min(age) as min_age, max(age) as max_age
from pets

-- 39) Repeat the previous problem with the following stipulations:
SELECT count(age) as total_pets, round(avg(age),1) as avg_age, min(age) as min_age, max(age) as max_age
from pets

--Same answer as above!

-- 40) How many rows in `employees_null` have missing salaries?
select count(*)
from employees_null
where salary is null

-- 41) How many salespeople in `employees_null` having _nonmissing_ salaries?
select count(*)
from employees_null
where lower(job) = 'sales' and salary is not null

-- 42) What's the mean salary of employees who joined the company after 2010? Go back to the usual `employees` table for this one.
select round(avg(salary), 1) as avg_salary
from employees
where CAST(substr(startdate, 1, 4) as INTEGER) > 2010

-- 43) What's the mean salary of employees in Swiss Francs?
select round(avg(salary)/0.97, 2) as chf_salary
from employees

-- 44) Create a query that computes the mean salary in USD as well as CHF. Give the columns human-readable names (for example "Mean Salary in USD"). Also, format them with comma delimiters and currency symbols.
select printf("$%,d", avg(salary)) as avg_salary, printf("%,d Fr.", (avg(salary)/0.97)) as chf_salary
from employees

-- 45) What is the average age of `pets` by species?
select species, round(avg(age), 1)
from pets
group by species


-- 46) Repeat the previous problem but make sure the species label is also displayed! Assume this behavior is always being asked of you any time you use `GROUP BY`.
-- done already in previous q :)

-- 47) What is the count, mean, minimum, and maximum age by species in `pets`?
SELECT species, count(*) as pet_count, CAST(avg(age) AS INTEGER) as avg_age, max(age) as age_max, min(age) as age_min
from pets
group by species

-- 48) Show the mean salaries of each job title in `employees`.
select job, round(avg(salary), 2) as avg_salary
from employees
group by job

-- 49) Show the mean salaries in New Zealand dollars of each job title in `employees`.
select job, printf("%,d NZD", avg(salary)/1.65) as NZD_salary
from employees
group by job

-- 50) Show the mean, min, and max salaries of each job title in `employees`, as well as the numbers of employees in each category.
select job, round(avg(salary),1) as avg_salary, round(min(salary),1) as min_salary, round(max(salary), 1) as max_salary
from employees
group by job

-- 51) Show the mean salaries of each job title in `employees` sorted descending by salary.
select job, round(avg(salary),1) as avg_salary
from employees
group by job
order by avg_salary desc

-- 52) What are the top 5 most common first names among `employees`?
select firstname, count(*) as common_names
from employees
group by firstname
order by common_names desc
limit 5

-- 53) Show all first names which have exactly 2 occurrences in `employees`.
select firstname, count(firstname) as name_occurances 
from employees
GROUP BY 	firstname
HAVING name_occurances = 2

-- 54) Take a look at the `transactions` table to get a idea of what it contains. Note that a transaction may span multiple rows if different items are purchased as part of the same order. The employee who made the order is also given by their ID.
SELECT *
FROM transactions
limit 5

-- 55) Show the top 5 largest orders (and their respective customer) in terms of the numbers of items purchased in that order.
SELECT customer, count(orderdate) as num_items_ordered
FROM transactions
GROUP BY order_id
ORDER BY num_items_ordered DESC
LIMIT 5

-- 56) Show the total cost of each transaction.
--     * _Hint:_ The `unit_price` column is the price of _one_ item. The customer may have purchased multiple.

SELECT order_id, customer, count(orderdate) as num_items, sum(unit_price*quantity) as total_price
FROM transactions
GROUP BY order_id
ORDER BY total_price



-- 57) Show the top 5 transactions in terms of total cost.
SELECT order_id, customer, count(orderdate) as num_items, sum(unit_price*quantity) as total_price
FROM transactions
GROUP BY order_id
ORDER BY total_price DESC
LIMIT 5

-- 58) Show the top 5 customers in terms of total revenue (ie, which customers have we done the most business with in terms of money?)
SELECT customer, count(orderdate) as num_items, sum(unit_price*quantity) as total_price
FROM transactions
GROUP BY customer
ORDER BY total_price DESC
LIMIT 5

-- 59) Show the top 5 employees in terms of revenue generated (ie, which employees made the most in sales?)
SELECT employee_id, count(orderdate) as num_items, sum(unit_price*quantity) as total_price
FROM transactions
GROUP BY employee_id
ORDER BY total_price DESC
LIMIT 5

-- 60) Which customer worked with the largest number of employees?
SELECT customer, count(DISTINCT(employee_id)) as num_emp
from transactions
group by customer
order by num_emp DESC
limit 1

-- 61) Show all customers who've done more than $80,000 worth of business with us.
SELECT customer, sum(unit_price*quantity) as total_price
from transactions
group by customer
having total_price >= 80000












