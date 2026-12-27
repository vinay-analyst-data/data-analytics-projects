-- HAVING VS WHERE

SELECT occupation, AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000
;

-- LIMIT & ALIASING

SELECT *
FROM employee_demographics 
ORDER BY age DESC
LIMIT 3
;
SELECT *
FROM employee_demographics 
ORDER BY age DESC
LIMIT 2 , 1
;
-- Aliasing
SELECT gender, AVG (age)
FROM employee_demographics
GROUP BY gender
;
SELECT gender, AVG (age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age> 40
;
-- joins
select *
FROM employee_demographics;

select *
FROM employee_salary ;

select *
FROM employee_demographics  AS D
INNER JOIN employee_salary  AS S
ON D. employee_id = S.employee_id
;
select D.employee_id,age,occupation
FROM employee_demographics  AS D
INNER JOIN employee_salary  AS S
ON D. employee_id = S.employee_id
;

-- Outer Joins
select *
FROM employee_demographics  AS D
left JOIN employee_salary  AS S
ON D. employee_id = S.employee_id
; 

select *
FROM employee_demographics  AS D
right Join employee_salary  AS S
ON D. employee_id = S.employee_id
; 
-- Self Join
select *
from employee_salary AS emp1
join employee_salary AS emp2
   on emp1.employee_id = emp2.employee_id
   ;

select *
from employee_salary emp1
join employee_salary emp2
   on emp1.employee_id + 1 = emp2.employee_id
   ;

SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_name,
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary emp1
JOIN employee_salary emp2
   ON emp1.employee_id + 1 = emp2.employee_id 
   ;
   
   -- Joining multiple tables together
   SELECT *
   FROM employee_demographics AS dem
   INNER JOIN employee_salary AS sal
      ON dem.employee_id = sal.employee_id
   INNER JOIN parks_departments pd
   ON sal.dept_id = pd.department_id
   ;
   
   -- Unions
SELECT age, gender
FROM employee_demographics 
UNION
SELECT first_name, last_name
FROM employee_salary
;
SELECT first_name, last_name
FROM employee_demographics 
UNION ALL
SELECT first_name, last_name
FROM employee_salary
;
SELECT first_name, last_name, 'Old' AS Label
FROM employee_demographics 
WHERE age > 50;

SELECT first_name, last_name, 'Old Man' AS Label
FROM employee_demographics 
WHERE age > 40 AND gender = 'MAle'
UNION 
SELECT first_name, last_name, 'Old Lady' AS Label
FROM employee_demographics 
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly Paid Employee' AS Label
FROM employee_salary
WHERE salary > 70000
;

SELECT first_name, last_name, 'Old Man' AS Label
FROM employee_demographics 
WHERE age > 40 AND gender = 'MAle'
UNION 
SELECT first_name, last_name, 'Old Lady' AS Label
FROM employee_demographics 
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly Paid Employee' AS Label
FROM employee_salary
WHERE salary > 70000
ORDER BY first_name, last_name
;

-- String Functions

SELECT LENGTH ('skyfall');

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2;

SELECT UPPER('sky');
SELECT LOWER('SKY');

SELECT first_name, UPPER(first_name)
FROM employee_demographics;

SELECT TRIM('        sky         ') ;
SELECT LTRIM('        sky         ') ;
SELECT RTRIM('        sky         ') ;

SELECT first_name, LEFT(first_name, 4)
FROM employee_demographics;

SELECT first_name,  RIGHT(first_name, 4)
FROM employee_demographics ;

SELECT first_name,
LEFT(first_name, 4),
RIGHT(first_name, 4),
SUBSTRING(first_name,3,2),
birth_date,
SUBSTRING(birth_date,6,2) AS birth_month
FROM employee_demographics 
;

SELECT first_name, REPLACE(first_name, 'a','z') AS replce_name
FROM employee_demographics;

SELECT LOCATE('x', 'Alexander');

SELECT first_name, LOCATE('An' , first_name)
FROM employee_demographics;

SELECT first_name, last_name,
CONCAT(first_name,' ',last_name) AS full_name
FROM employee_demographics;


