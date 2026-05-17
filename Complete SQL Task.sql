create database campany;

CREATE TABLE employes (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    job_role VARCHAR(50),
    salary INT,
    bonus INT,
    city VARCHAR(50),
    join_date DATE,
    experience INT,
    performance_score INT
);

INSERT INTO employes VALUES
(1,'Amit',28,'Male','IT','Developer',55000,5000,'Mumbai','2022-01-10',3,8),
(2,'Riya',26,'Female','HR','Recruiter',45000,4000,'Pune','2021-03-15',2,7),
(3,'John',32,'Male','Finance','Analyst',60000,6000,'Delhi','2020-07-20',6,9),
(4,'Sneha',29,'Female','IT','Tester',52000,4500,'Mumbai','2022-05-11',4,6),
(5,'Rahul',30,'Male','Sales','Executive',48000,3000,'Bangalore','2023-02-18',5,7),
(6,'Priya',27,'Female','HR','Manager',47000,3500,'Pune','2021-09-23',3,8),
(7,'Karan',35,'Male','Finance','Manager',65000,7000,'Delhi','2020-11-30',8,9),
(8,'Neha',24,'Female','IT','Support',53000,3000,'Mumbai','2022-08-05',2,6),
(9,'Arjun',31,'Male','Sales','Manager',49000,4000,'Bangalore','2023-04-01',6,7),
(10,'Pooja',28,'Female','HR','Executive',46000,3500,'Pune','2021-06-17',4,8),
(11,'Vikas',29,'Male','IT','Developer',58000,5000,'Mumbai','2022-03-10',4,7),
(12,'Anjali',33,'Female','Finance','Analyst',62000,6000,'Delhi','2020-12-25',7,9),
(13,'Rohit',27,'Male','Sales','Executive',50000,3500,'Bangalore','2023-01-15',3,6),
(14,'Meena',25,'Female','HR','Recruiter',44000,3000,'Pune','2021-02-20',2,7),
(15,'Suresh',34,'Male','IT','Manager',56000,5500,'Mumbai','2022-07-07',7,8),
(16,'Kavita',31,'Female','Finance','Manager',63000,6500,'Delhi','2020-10-10',6,9),
(17,'Deepak',28,'Male','Sales','Executive',51000,3000,'Bangalore','2023-03-22',4,6),
(18,'Nisha',26,'Female','HR','Executive',45000,3200,'Pune','2021-08-19',3,7),
(19,'Manoj',30,'Male','IT','Tester',57000,4000,'Mumbai','2022-04-14',5,8),
(20,'Simran',29,'Female','Finance','Analyst',64000,6000,'Delhi','2020-09-05',5,9),
(21,'Lokesh',36,'Male','IT','Manager',76000,7000,'Mumbai','2022-09-09',10,9),
(22,'Tanvi',34,'Female','Finance','Manager',81000,8000,'Delhi','2020-10-10',9,10),
(23,'Kishore',32,'Male','Sales','Manager',70000,5000,'Bangalore','2023-04-04',7,8),
(24,'Anita',30,'Female','HR','Manager',64000,4500,'Pune','2021-11-11',6,7),
(25,'Mahesh',37,'Male','IT','Architect',77000,7500,'Mumbai','2022-03-03',11,9),
(26,'Dolly',33,'Female','Finance','Analyst',82000,8000,'Delhi','2020-12-12',8,10),
(27,'Rohit',29,'Male','Sales','Executive',71000,4000,'Bangalore','2023-05-05',5,8),
(28,'Pooja',27,'Female','HR','Executive',65000,3500,'Pune','2021-06-06',4,7),
(29,'Vikas',35,'Male','IT','Manager',78000,7000,'Mumbai','2022-07-07',9,9),
(30,'Neha',31,'Female','Finance','Manager',83000,8000,'Delhi','2020-08-08',7,10);

--select all data
select * from employes;


--select multple columns;
select name, department, salary, city from employes;


--Find employees with salary > 50000
select * from employes where salary > 50000;


--Find employees from 'Analyst' department
select * from employes where job_role ='Analyst' and city ='Delhi';	

--OR (to check for one of the conditions to be true)
SELECT * FROM employes WHERE salary > 80000 OR city = 'Mumbai';


--Show employees with salary between 30000 and 70000
select * from employes where salary between 50000 and 70000;


--in (matches any Value in the list)
SELECT * FROM employes WHERE city IN ('Delhi', 'Mumbai');


--NOT (to negate the given condition)
SELECT * FROM employes WHERE city NOT IN ('Delhi', 'Mumbai');


--Find employees whose name starts with 'A'
select * from employes where name like 'A%';


--Find employees whose name ends with 'n
select * from employes where name like '%n';


--Limit Clause ( Sets an Upper Limit on number of *tuples) rows to be returned
SELECT TOP 3 * FROM employes;

SELECT TOP 3 * FROM employes WHERE salary >75000;



--Order BY Clause (to sort in ascending order ASC & DESC)
SELECT * FROM employes order by name ASC;

SELECT * FROM employes order by city DESC;

SELECT TOP 3 * FROM employes order by city ASC;

SELECT TOP 3 * FROM employes order by city DESC;



--Aggregate Functions (Aggregate Funtions perform a calulation a on set of values, and return a single value.)
--Count() *Max() *Min() *Max() *Avg() *Sum()

SELECT MAX(salary) from employes;

SELECT MIN(salary) from employes;

SELECT SUM(salary) from employes;

SELECT COUNT(salary) from employes;

SELECT AVG(salary) from employes;



--Count total employees
select count(name) as Count_total_employees from employes;


--Find maximum salary
select max(salary) from employes;


--Find minimum salary
select min(salary) from employes;


--Find average salary
select avg(salary) from employes;


--Its show only Unique Values Remove Duplicates
SELECT DISTINCT city from employes;


--where clause to define some conditions
select * from employes where salary > 80000;


--Sort employees by salary (ascending)
select name, salary
from employes
order by salary asc;


--Sort employees by salary (descending)
select name, salary
from employes
order by salary desc;


--Show unique departments
select distinct name from employes;


--Group By Clause (Groups roows that have the same values into summary rows. it colletcs data from multiple records the result by one or more column)
--* Generally we use group by with some aggregation function. count number of studentss in each city
SELECT city, COUNT(name) 
from employes
group by city;



SELECT city,name, COUNT(name) AS Count_Of_Names
from employes 
group by city,name;



SELECT city,salary, COUNT(name) AS Count_Of_salary
from employes 
group by city,salary
order by avg(salary) ASC;


SELECT salary
FROM employes
GROUP BY salary
ORDER BY salary;





--Having Clause (similar to where i.e. applies some condition on rows used when we want to apply any condition after grouping.)
--count number iof students in each city where max salary cross 0.

SELECT count(name), city
FROM employes
GROUP BY city;


SELECT count(name), city
FROM employes
GROUP BY city
HAVING MAX(salary) > 60000;


SELECT city
FROM employes
GROUP BY city
HAVING MAX(salary) >= 80000
ORDER BY city DESC;

SELECT city,salary, COUNT(name) AS Count_Of_salary	
from employes 
group by city,salary
order by salary ASC;


--Find employees not from IT department
select * from employes where department <>'IT';

--Rank employees by salary
select name, 
rank() over(order by salary desc) as rank 
from employes;

--Find duplicate cities
select city, 
count(*) from employes 
group by city 
having count(*) > 1; 

--Get employee with lowest salary in each department
select department,
min(salary) from employes
group by department;

--Find employees whose salary is greater than their department average
select * from employes
where salary > (select avg(salary)
from employes 
where department = e.department);

--Get employees with odd emp_id
select * from employes 
where emp_id % 2 != 0;

--Find third highest salary
select salary from (select salary, 
DENSE_RANK() over (order by salary desc) as rnk from employes) 
 t 
where rnk = 3;

--Get department with highest average salary
select top 1 department,
avg(salary) avg_sal from employes 
group by department 
order by avg_sal desc;

--Find employees whose salary is equal to max salary
select * from employes
where salary = (select MAX(salary) from employes);

--Count employees city-wise but only where count > 2
select city, count(*) from employes 
group by city 
having count(*) > 2;


--Case Statement
SELECT
name,
salary,
CASE
WHEN salary >= 75000 THEN 'High Salary'
WHEN salary >= 55000 THEN 'Mid Salary'
WHEN salary >= 45000 THEN 'Low Salary'
ELSE 'Entry Level'
END AS salary_category
FROM employes;







---Joins--


CREATE TABLE employe1 (
    emp_id   INT PRIMARY KEY,
    name     VARCHAR(50),
    age      INT,
    salary   INT,
    dept_id  INT      
);

INSERT INTO employe1 VALUES
(1,  'Amit',  28, 55000, 1),   
(2,  'Riya',  26, 45000, 2),  
(3,  'John',  32, 60000, 3),  
(4,  'Sneha', 29, 52000, 1),   
(5,  'Rahul', 30, 48000, 4),
(6,  'Priya', 27, 47000, 2),  
(7,  'Karan', 35, 65000, 3),  
(8,  'Neha',  24, 53000, 1),  
(9,  'Arjun', 31, 49000, 4),   
(10, 'Pooja', 28, 46000, 2),
(11, 'Vikas', 29, 58000, 99);


CREATE TABLE department1 (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50),
    city      VARCHAR(50),
    manager   VARCHAR(50)
);

INSERT INTO department1 VALUES
(1, 'IT',      'Mumbai',    'Amit'),
(2, 'HR',      'Pune',      'Priya'),
(3, 'Finance', 'Delhi',     'Karan'),
(4, 'Sales',   'Bangalore', 'Arjun'),
(5, 'Legal',   'Hyderabad', 'Ramesh');



--INNER JOIN — Only Matching Rows
SELECT e.emp_id, e.name, e.salary,
       d.dept_name, d.city
FROM employe1 e
INNER JOIN department1 d
    ON e.dept_id = d.dept_id;



--LEFT JOIN — All Employees + Matching Dept
SELECT e.emp_id, e.name, e.salary,
       d.dept_name, d.city
FROM employe1 e
LEFT JOIN department1 d
    ON e.dept_id = d.dept_id;



--RIGHT JOIN — All Departments + Matching Employees
SELECT e.emp_id, e.name, e.salary,
       d.dept_name, d.city
FROM employe1 e
RIGHT JOIN department1 d
    ON e.dept_id = d.dept_id;



-- FULL JOIN — Everything from Both Tables
SELECT e.emp_id, e.name, e.salary,
       d.dept_name, d.city
FROM employe1 e
LEFT JOIN department1 d ON e.dept_id = d.dept_id

UNION

SELECT e.emp_id, e.name, e.salary,
       d.dept_name, d.city
FROM employe1 e
RIGHT JOIN department1 d ON e.dept_id = d.dept_id;




-- CROSS JOIN — Every Employee × Every Department
SELECT e.name, d.dept_name
FROM employe1 e
CROSS JOIN departments d;



--SELF JOIN — Employees of Same Age
SELECT
    a.name  AS employee_1,
    b.name  AS employee_2,
    a.age   AS same_age
FROM employe1 a
JOIN employe1 b
    ON a.age = b.age
   AND a.emp_id < b.emp_id;





























