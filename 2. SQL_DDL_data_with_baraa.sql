/* craete a new table name persons
with columns: id, person_name, birth_date, phone */
create table persons
(
	id int not null,
	person_name varchar (50) not null,
	birth_date date,
	phone varchar (15) not null
	constraint pk_persons primary key (id)
);

select * from persons;
-- add a new column email to the persons table
alter table persons
add email varchar (50) not null ;

select * from persons;

-- adding new columns are appended at the end of the table by default

-- remove the colum phone from the persons table 
alter table persons 
drop column phone;

-- drop table persons
drop table persons;