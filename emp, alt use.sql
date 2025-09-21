create table employee (
employee_id serial primary key,
full_name varchar(100)not null,
department varchar(50)not null,
attendance_date date,
sallary int
);


 insert into  employee
 (full_name,department,attendance_date,sallary)
 values ('Pratik Uikey','Engineering','01-09-2025',20000),
 ('Rahul Rakade','HR','01-09-2024',25000),
 ('Abhinav varma','sales','05-04-2023',15000),
 ('Arav Sharma','Customer Service','15-01-2025',18000),
 ('Nidhi Bhanushali','Marketing','20-01-2020',10000),
 ('Vidhi Pande','Finance','22-03-2025',22000),
 ('Mina Nikel','Operator','15-01-2025',30000),
 ('Lucifer Markos','Legal','28-02-2018',18000),
 ('The Rock','R&D','31-01-2022',16000),
 ('NEha patil','IT','25-11-2025',100000);

select * from employee

-- Rename Column--
alter table employee rename column attendance_date to join_date;
alter table employee rename column full_name to employee_name;
alter table employee rename column department to Department_name;
alter table employee rename column employee_id to emp_id;
alter table employee rename column sallary to income;
 

-- change column datatype--
alter table employee alter column income type float;
alter table employee alter column department_name type varchar(100);
alter table employee alter column income type int;
alter table employee alter column employee_name type varchar(200);
alter table employee alter column income type numeric(12,2);



-- add new column --
alter table employee add column status boolean;
alter table employee add column improvement varchar(20);
alter table employee add column expences int;
alter table employee add column project int;
alter table employee add column currant_project varchar;


-- drop column -- 
alter table employee drop column status;
alter table employee drop column improvement;
alter table employee drop column expences;
alter table employee drop column project;
alter table employee drop column currant_project;


--composite (employee_name, department_name,join_date)--
ALTER TABLE employee
ADD CONSTRAINT employee_name_department_name_join_date_unique
UNIQUE (employee_name, department_name,join_date);


--old table_name to new table name--
alter table employee rename to staff;
alter table staff rename to worker;
alter table worker rename to employee;
alter table employee rename to staff;
alter table staff rename to employee;


select * from employee
