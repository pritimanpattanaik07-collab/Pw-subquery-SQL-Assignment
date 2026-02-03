create database SubQueries;
use SubQueries;

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id VARCHAR(5),
    salary INT
);

INSERT INTO Employees (emp_id, name, department_id, salary) VALUES
(101, 'Abhishek', 'D01', 62000),
(102, 'Shubham',  'D01', 58000),
(103, 'Priya',    'D02', 67000),
(104, 'Rohit',    'D02', 64000),
(105, 'Neha',     'D03', 72000),
(106, 'Aman',     'D03', 55000),
(107, 'Ravi',     'D04', 60000),
(108, 'Sneha',    'D04', 75000),
(109, 'Kiran',    'D05', 70000),
(110, 'Tanuja',   'D05', 65000);


CREATE TABLE Departments (
    department_id VARCHAR(5) PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO Departments (department_id, department_name, location) VALUES
('D01', 'Sales', 'Mumbai'),
('D02', 'Marketing', 'Delhi'),
('D03', 'Finance', 'Pune'),
('D04', 'HR', 'Bengaluru'),
('D05', 'IT', 'Hyderabad');


CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    emp_id INT,
    sale_amount INT,
    sale_date DATE
);

INSERT INTO Sales (sale_id, emp_id, sale_amount, sale_date) VALUES
(201, 101, 4500,  '2025-01-05'),
(202, 102, 7800,  '2025-01-10'),
(203, 103, 6700,  '2025-01-14'),
(204, 104, 12000, '2025-01-20'),
(205, 105, 9800,  '2025-02-02'),
(206, 106, 10500, '2025-02-05'),
(207, 107, 3200,  '2025-02-09'),
(208, 108, 5100,  '2025-02-15'),
(209, 109, 3900,  '2025-02-20'),
(210, 110, 7200,  '2025-03-01');


-- 1 Retrieve the names of employees who earn more than the average salary of all employees.

select
name, salary
from employees
where salary > (select
avg(salary)
from employees);

-- 2 Find the employees who belong to the department with the highest average salary.

 select 
 name from employees
 where department_id in
 (select department_id
 from employees
 group by department_id
 having avg(salary) =
(select avg(salary)
from employees
group by department_id
order by avg(salary) desc
limit 1));


-- 3. List all employees who have made at least one sale.

select  e.emp_id,e.name,count(s.sale_id) as Sales_count
from employees as e
join sales as s
on e.emp_id=s.emp_id
group by e.emp_id
;


-- 4. Find the employee with the highest sale amount.

select e.emp_id , e.name
from employees as e
join sales as s
on e.emp_id=s.emp_id
where s.sale_amount=
 (select max(sale_amount)
 from sales);
 
 -- 5. Retrieve the names of employees whose salaries are higher than Shubham’s salary.
 
  select name, salary
 from employees
 where salary >
 (select max(salary)
 from employees
 where name= 'Shubham');
 
 -- 6. Find employees who work in the same department as Abhishek
 
 select e.name, d.department_name
 from employees as e
 join departments as d
 on e.department_id=d.department_id
 where d.department_name=
 (select d.department_name
 from employees as e
 join departments as d
 on e.department_id=d.department_id
 where e.name= 'Abhishek');
 
 -- 7 List departments that have at least one employee earning more than ₹60,000.
 
  select distinct d.department_name
 from employees as e
 join departments as d
 on e.department_id=d.department_id
 where e.salary>60000;

-- 8 Find the department name of the employee who made the highest sale

select d.department_name as Department_name, e.name as name_of_employees, s.sale_amount as Sales_amount
from employees as e
join departments as d
on e.department_id=d.department_id
join sales as s
on e.emp_id=s.emp_id
where s.sale_amount=
(select max(sale_amount)
from sales);

-- 9 Retrieve employees who have made sales greater than the average sale amount.

select e.name, sum(s.sale_amount)
from employees as e
join sales as s
on e.emp_id=s.emp_id
group by e.emp_id
having sum(s.sale_amount)>
(select avg(sale_amount)
from sales);


-- 10. Find the total sales made by employees who earn more than the average salary.


select e.emp_id,e.name,sum(s.sale_amount), e.salary
from employees as e
join sales as s
on e.emp_id=s.emp_id
where e.salary>
(select avg(salary)
from employees)
group by e.emp_id;

-- 11. Find employees who have not made any sales.

select e.name
from employees as e
left join sales as s
on e.emp_id=s.emp_id
where sale_id is null;

-- 12 List departments where the average salary is above ₹55,000.

select d.department_name,avg(e.salary) as department_avg_salary
from departments as d
join employees as e
on d.department_id=e.department_id
group by d.department_id, d.department_name
having avg(e.salary)>55000;


-- 13. Retrieve department names where the total sales exceed ₹10,000

select d.department_name, sum(s.sale_amount) as department_sales_amount
from employees as e
join sales as s
on e.emp_id=s.emp_id
join departments as d
on e.department_id=d.department_id
group by d.department_id,d.department_name
having sum(s.sale_amount)>10000;


-- 14 Find the employee who has made the second-highest sale.

select e.name,s.sale_amount
from employees as e
join sales as s
on e.emp_id=s.emp_id
where s.sale_amount=
(select max(sale_amount)
from sales
where sale_amount<
(select max(sale_amount)
from sales))

-- 15 Retrieve the names of employees whose salary is greater than the highest sale amount recorded

select name, salary
from employees 
where salary>
(select max(sale_amount)
from sales);

 


