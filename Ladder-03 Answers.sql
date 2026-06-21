-- Ladder-03
-- 62) Which employee made which sale? Join the `employees` table onto the `transactions` table by `employee_id`. You only need to include the employee's first/last name from `employees`.
select emp.id, emp.firstname, emp.lastname, trans.*
from transactions trans 
Inner join employees emp 
		on trans.employee_id = emp.id
		
		
-- 63) What is the name of the employee who made the most in sales? Find this answer by doing a join as in the previous problem. Your resulting query will be difficult for someone else to read.

SELECT 
	trans.employee_id, emp.firstname, emp.lastname, 
	count(trans.orderdate) as num_items, 
	printf("$%,d", sum(trans.unit_price * trans.quantity)) as total_price
FROM transactions trans 
	join employees emp 
	on  trans.employee_id = emp.id
	
GROUP BY employee_id
ORDER BY SUM(trans.unit_price * trans.quantity) DESC
LIMIT 1

-- 64) Solve the previous problem by joining `employees` onto the `trans_by_employee` view
SELECT emp.id, emp.firstname, emp.lastname, transemp.total_cost
from employees as emp 
	join trans_by_employee as transemp
	on emp.id = transemp.employee_id

group by employee_id
order by total_cost DESC
limit 1 

--Both answers yeild Anna Fischer!

-- 65) Next, the company will try to give bonuses based on performance. Show all employees who've made more in sales than 1.5 times their salary.
select 
	emp.id, emp.firstname, emp.lastname,
	transemp.total_cost,
	CASE
		when transemp.total_cost > (emp.salary * 1.5) then "Bonus!"
		else NULL
		end as Bonus
from employees as emp 
	join trans_by_employee as transemp
	on emp.id = transemp.employee_id

where Bonus = 'Bonus!'

--66) Do we have potentially erroneous rows? Find all transactions which occurred _before_ the employee was even hired! (Make sure each transaction only occupies one row).
SELECT
	emp.id, emp.firstname, emp.lastname, emp.startdate,
	trans.orderdate, count(DISTINCT(trans.order_id)) as order_num
from transactions as trans 
	join employees as emp 
	on trans.employee_id = emp.id
group by trans.employee_id
having trans.orderdate < emp.startdate



--67) Among all transactions that occurred from 2015 to 2019, create a table that is the monthly revenue of our company versus the total trading volume of Yum! in that month. Format the columns nicely. (Hint: look at the views) That is, a sample row of your result might look like this:
select 
	trans.orderdate, 
	strftime("%Y", trans.orderdate) as year, 
	strftime("%m", trans.orderdate) as month,
	printf("$%,d", yum.tot_volume) as yum_trade_volume,
	printf("$%,d", sum(trans.unit_price * trans.quantity)) as company_rev
from transactions as trans
    LEFT JOIN yum_by_month yum
        ON strftime("%Y", trans.orderdate) = yum.year
        AND strftime("%m", trans.orderdate) = yum.month

WHERE year BETWEEN "2015" AND "2019"
group by year, month










