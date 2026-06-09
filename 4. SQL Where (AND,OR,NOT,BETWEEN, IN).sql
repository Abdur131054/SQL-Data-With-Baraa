/* 


comparisson operator(=, <> or =!,>,>=,<,<=)
Logical Operator (AND, OR, NOT)
RANGE Operator(BETWEEN)
Membership Operator(IN,NOT IN)
Search Operator(Like)
*/

-- Retrieve all customers from Germany
select * from 
customers
where country= 'Germany';

-- Retrieve all customers with a score greater then 500
select * 
from customers
where score > 500;

-- Retrieve all customers with a score of 500 or more
select * from customers
where score >=500;

-- Retrieve all customers with a score less then 500
select * 
from customers
where score < 500;

-- Retrieve all customers with a score of 500 or less



-- Retrieve all customers who are from USA and have a score greater then 500

select *
from customers
where country='USA' and score > 500;

-- Retrieve all customers who are either from USA and have a score greater then 500

select *
from customers
where country='USA' or score > 500;

-- retrieve all customers with score not less then 500
-- without using not operator
select * from customers
where score >=500;

select * from customers
where not score < 500;

-- retrieve all customers who are not from USA
select * from customers
where not country ='USA';

-- retrieve all customers whose score falls in the range between 100 to 500
select * from customers
where score between 100 and 500;


select * from customers
where score >=100 and score <=500;

-- Tip: Explicit comparisons clearly show that both boundaries are included


-- Retrieve all customer from either Germany or USA 
select * from customers
where country in ('Germany', 'USA');

select * from customers
where country='Germany' or country='USA';
-- Use In instead of or for multiple values in same column to simplify SQL

select * from customers
where country not in ('Germany','USA'); 

-- Find all customers whose first name start with M 
select * from customers 
where first_name like 'M%';


-- Find all customers whose first name end with n
select * from customers
where first_name like '%n';

-- Find all customers whose first name contains r
select * from customers
where first_name like '%r%';

-- Find all customers whose first_name has 'r' in third position 
select * from  customers
where first_name like '__r%';