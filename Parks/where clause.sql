-- WHERE clause

select *
from employee_salary
where salary  <= 50000
;


select *
from employee_demographics
where birth_date > '1985_01_01'
or not  gender = 'male' 
;


select *
from employee_demographics
where (first_name = 'Leslie' and age = 44) or age > 55
;



-- like statement
-- % and _
select *
from employee_demographics
where first_name like 'a___%'
;

select *
from employee_demographics
where birth_date like '1989%'
;
 

-- And or or not -- Logical operators

