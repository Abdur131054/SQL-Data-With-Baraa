-- inserting data into customers
insert into customers (id,first_name,country,score)
values
	(6, 'Anna', 'USA', NULL),
	(7, 'Sam', NULL, 100)

-- caution (columns and values must be in the same order)
insert into customers (id,first_name,country,score)
values
	(8, 'USA', 'Max', NULL)
-- rules: matching data types column count and constraints 

-- we can skip the column names if we insert the values for every column
insert into customers
values
(9,'Sohel', 'Bangladesh',120);
-- insert only two columns 

insert into customers(id, first_name)
values
(10,'Sohan');


select * from customers;


-- insert data from 'customers' to 'persons'

insert into persons
select 
	id,
	first_name,
	null,
	'unknown'
from customers;

-- or 
insert into persons (id, person_name, birth_date, phone)
select 
	id,
	first_name,
	null,
	'unknown'
from customers;

select * from persons;

truncate table persons;


-- Change the score of customer 6 to 0
update customers
set score =0
where  id =6

-- change the customer 10 to 0 and update the country to UK 
update customers
set score = 0,
	country='UK'
where id = 10 

-- update all customers with a null score by setting their score to 0
update customers
set score = 0
where score is null

-- delete all customers with an id greater then 5
delete from customers
where id > 5

select * from customers
where id> 5;

select * from customers;

-- delete all data from table persons
-- can delete using " delete from persons
-- but delete command is slower then truncate because lots of things happening behind the scene 
-- truncate clears the hole data without checking or logging 

truncate table persons;