--WHERE CLAUSE--
select *
from employee_salary
where salary = 50000
;
select *
from employee_demographics
where birth_date > '1985-01-01'
--AND OR NOT-- Logical Operators
select *
from employee_demographics
where birth_date > '1985-01-01'
OR NOT gender = 'male'
select *
from employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age> 55

---Like Statement 
--% and _
SELECT *
FROM employee_demographics
where first_name LIKE'a___%'
;
--GROUP BY--
SELECT gender, AVG(age)
FROM employee_demographics
GROUP By gender
;
SELECT gender,avg(age), Max(age),MIN(age),COUNT(age)
FROM employee_demographics
GROUP By gender
;
---ORDER BY

SELECT *
FROM employee_demographics
ORDER BY first_name
;
SELECT *
FROM employee_demographics
ORDER BY first_name DESC
;
SELECT *
FROM employee_demographics
ORDER BY gender,age DESC
;
