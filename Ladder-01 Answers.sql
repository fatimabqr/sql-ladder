-- Ladder - 01

-- Question #3
-- Query only the names and ages of the pets in the `pets` table.
select name, age
from pets

-- Question #4
-- Query the pets in the `pets` table, sorted youngest to oldest.
select name, age
from pets
order by age 

-- Question #5
-- Query the pets in the `pets` table alphabetically.
select name, age
from pets
order by name

-- Question #6
-- Query all the male pets in the `pets` table.
select *
from pets 
where sex = 'M'

-- Question #7
-- Query all the cats in the `pets` table.
Select *
from pets
where species = 'cat'


-- Question #8
-- Query all the pets in the `pets` table that are at least 5rs old.
Select *
from pets
where age >= 5

-- Question #9
-- Query all the male dogs in the `pets` table. Do not include the sex or species column, since you already know them.
Select name, age 
from pets 
where sex ='M' and species = 'dog'

-- Question #10
-- Get all the names of the dogs in the `pets` table that are younger than 5 years old.
Select name 
from pets
where age < 5


-- Question #11
-- Query all the pets in the `pets` table that are either male dogs or female cats.
Select *
from pets 
where sex in ('M', 'F')

-- Question #12
-- Query the five oldest pets in the `pets` table.
Select *
from pets
order by age 
limit 5

-- Question #13
-- Get the names and ages of all the female cats in the `pets` table sorted by age, descending.
Select name, age
from pets
where sex = 'F' and species = 'cat'
order by age DESC

-- 14) Get all pets from `pets` whose names start with P.
Select *
from pets
where name like 'p%'

-- 15) Select all employees from `employees_null` where the salary is missing.
select *
from employees_null
where salary is NULL

-- 16) Select all employees from `employees_null` where the salary is below $35,000 or missing.
select *
from employees_null
where salary between 0 and 35000 or salary is null

-- Employee with id number 101 has a salary of -1. The value has been exluded using the between function.

-- 17) Select all employees from `employees_null` where the job title is missing. What do you see?
select *
from employees_null
where job is null

-- Employee with id number 101 has no title and a negative salary, so it might be a resuult of missing documentation or error in the input of the data 

-- 18) Who is the newest employee in `employees`? The most senior?
select *
from employees
order by startdate DESC
limit 1

select *
from employees
order by startdate
limit 2

--Employee with id 19, Roger is the latest employee and Mary, with id 32 is the most senior

-- 19) Select all employees from `employees` named Thomas.
SELECT *
from employees
where firstname like 'thomas'

-- 20) Select all employees from `employees` named Thomas or Shannon.
select *
from employees
where firstname in ('Thomas', 'Shannon')

-- 21) Select all employees from `employees` named Robert, Lisa, or any name that begins with a J. In addition, only show employees who are _not_ in sales. This will be a little bit of a longer query.
--     * _Hint:_ There will only be 6 rows in the result.
select *
from employees
where 
	(firstname in ('Robert', 'Lisa') 
	or firstname like 'j%')
	and job != 'Sales'

	
-- 	22) Query the top 5 rows of the `employees` table to get a glimpse of these new data.
select *
from employees
limit 5

 
-- 23) Query the `employees` table, but convert their salaries to Euros. 
--     * _Hint:_ 1 Euro = 1.1 USD.
--     * _Hint2:_ If you think the output is ugly, try out the `ROUND()` function.

select *, round(salary/1.1, 2) as euro_salary
from employees

-- 24) Repeat the previous problem, but rename the column `salary_eu`.
select *, round(salary/1.1, 2) as salary_eu
from employees

-- 25) Query the `employees` table, but combine the `firstname` and `lastname` columns to be "Firstname, Lastname" format. Call this column `fullname`. For example, the first row should contain `Thompson, Christine` as `fullname`. Also, display the rounded `salary_eu` instead of `salary`.
--     * _Hint:_ The string concatenation operator is `||`
select *, firstname|| ' ' || lastname as full_name , round(salary/1.1, 2) as salary_eu
from employees

-- 26) Query the `employees` table, but replace `startdate` with `startyear` using the `SUBSTR()` function. Also include `fullname` and `salary_eu`.
select *, firstname|| ' ' || lastname as full_name , round(salary/1.1, 2) as salary_eu, substr(startdate, 1, 4)
from employees

-- 27) Repeat the above problem, but instead of using `SUBSTR()`, use `STRFTIME()`.
select *, firstname|| ' ' || lastname as full_name , round(salary/1.1, 2) as salary_eu, strftime("%Y", "startdate") as start_year
from employees

-- 28) Query the `employees` table, replacing `firstname`/`lastname` with `fullname` and `startdate` with `startyear`. Print out the salary in USD again, except format it with a dollar sign, comma separators, and no decimal. For example, the first row should read `$123,696`. This column should still be named `salary`.
select 
	printf("$%,.2f", salary),
	firstname|| ' ' || lastname as full_name ,
	round(salary/1.1, 2) as salary_eu, 
	strftime("%Y", "startdate") as start_year
from employees

-- 29) Last year, only salespeople were eligible for bonuses. Create a column `bonus` that is "Yes" if you're eligible for a bonus, otherwise "No".
select *, CASE
	when job = 'Sales' then "Yes"
	else "No"
	end as Bonuses
from employees

-- 30) This year, only sales people with a salary of $100,000 or higher are eligible for bonuses. Create a `bonus` column like in the last problem for salespeople with salaries at least $100,000.
SELECT *, CASE
	WHEN job = 'Sales' and salary >= 100000 THEN "Yes"
	ELSE "NO"
	end as new_bonus
from employees

-- 31) Next year, the bonus structure will be a little more complicated. You'll create a `target_comp` column which represents an employee's target total compensation after their bonus. Here is the company's bonus structure:
select *, CASE
	 WHEN job = 'Sales' and salary >= 100000 then salary*1.1
	 WHEN job = 'Sales' and salary <= 100000 then salary*1.05
	 WHEN job = 'Administrator' then salary*1.05
	 else salary
	 END AS target_comp
from employees