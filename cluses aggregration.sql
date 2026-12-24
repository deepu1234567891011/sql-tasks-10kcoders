CREATE DATABASE company_db;
USE company_db;

CREATE TABLE Employe (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    age INT,
    city VARCHAR(30),
    joining_date DATE
);

INSERT INTO Employe VALUES
(1, 'Ravi', 'IT', 60000, 28, 'hyd', '2022-01-10'),
(2, 'Sneha', 'HR', 45000, 26, 'hyd', '2023-03-15'),
(3, 'Kiran', 'IT', 75000, 32, 'bangalore', '2021-06-20'),
(4, 'Anitha', 'Finance', 55000, 30, 'chennai', '2022-08-01'),
(5, 'Vikram', 'IT', 50000, 25, 'hyd', '2024-02-12'),
(6, 'Priya', 'HR', 48000, 27, 'bangalore', '2023-07-18'),
(7, 'Arjun', 'Finance', 80000, 35, 'hyd', '2020-11-05'),
(8, 'Divya', 'IT', 90000, 34, 'chennai', '2019-09-25'),
(9, 'Rahul', 'Sales', 40000, 24, 'hyd', '2024-05-30'),
(10, 'Meena', 'Sales', 42000, 29, 'bangalore', '2023-01-14');

SELECT * FROM Employe;
--- -task1--  
select emp_name,department,salary,city  from Employe where city='hyd'
--- -task2--  
select emp_name,department,salary from Employe 
where department='IT'and salary>55000
--task3--
 select emp_name,department,salary from Employe 
 where department='HR'or department='Sales'
 --task4--
select emp_name,department,salary from Employe 
order by salary desc;
--task5--
 select emp_name,department,salary from Employe 
 order by salary desc limit 3;
--task6--  
SELECT DISTINCT department FROM Employe; 
--task7--
SELECT department, COUNT(*) AS Count_department
FROM Employe
GROUP BY department
HAVING COUNT(*) > 1;
--task8--
select department,avg(salary)As AVG_SALARY
from Employe group by department
--task9--
select department,sum(salary)AS total_salary from Employe
group by department  having sum(salary)>100000
--task10--
SELECT city, COUNT(*) AS emp_count, MIN(salary) AS min_salary, 
MAX(salary) AS max_salary
FROM Employe
GROUP BY city;  
--task11--  
select department ,count(*)AS dep_count from Employe
group by department having count(*)>2;
--task12--
select department ,avg(salary)As avg_salary from Employe
group by department order by avg(salary) desc;  
--task13--  
select emp_name,department,salary from Employe
 order by salary desc  limit 3;
 
 SELECT emp_name, department, salary
FROM Employe
ORDER BY salary DESC
LIMIT 3;



