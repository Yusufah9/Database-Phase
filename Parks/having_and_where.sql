-- Having vs where
select gender, avg(age)
from employee_demographics
where avg(age) > 40
group by gender
;


--- having

select gender, avg(age)
from employee_demographics
group by gender
having avg(age) > 40;
;

-- having and where

select occupation, avg(salary)
from employee_salary
where occupation like '%manager%'
group by occupation 
having avg(salary) > 75000
;
