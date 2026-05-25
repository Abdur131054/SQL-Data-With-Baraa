-- Retrieve all customer Data
SELECT * 
FROM customers;
-- select all customer's first_name, country and score
select 
	first_name,
	country,
	score
FROM customers;

select 
	first_name,
	score,
	country
FROM customers;

-- retrieve customers with a score not equal to zero
select *
from customers
where score !=0;

-- retrieve customer from germany

select * 
from customers
where country = 'Germany';

/* retrieve all the customers and sort the result 
by the highest score first */
select * 
from customers
order by score desc;

/* retrieve all customers and
sort the result by the country and then by the highest score */

select * 
from customers
order by country ASC, score desc;

-- find the total score in each country
select 
country,
sum(score) as total_score
from customers
group by country;

-- find the total score and total number of customers for each country
select 
country,
sum(score) total_score,
count(id) total_customers
from customers
group by country

-- Having filter the aggregated data
-- Where used to filter before aggregation and having filter after aggregation 
/* find the average score for each country 
considering only customers with a score not equal to 0 and
return only those countries with an average score gretaer then 430 */
select 
country,
avg(score)
from customers
where score !=0
group by country
having avg(score)>430;


-- distinct remove duplicates /repeated values
-- each values appears only once at result

-- return unique list of all countries 
select distinct
country
from customers;
-- bad havit with distinct( don't use distinct unless it's necessary)
-- its slow down the query

-- top(limit) restrict the number of rows returned
-- retrieve top 3 customes
select top 3 * 
from customers;

-- retrieve top 3 customers with the highest score
select top 3* 
from customers
order by score desc

-- nretrieve the lowest 2 customers based on the score
select top 2* 
from customers
order by score asc

-- get the two most recent orders 
select top 2*
from orders
order by order_date desc




