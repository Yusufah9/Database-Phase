
-- Limit & Aliasing

select *
from employee_demographics
order by age  desc
limit 2 ,  1
;

-- Aliasing

select gender, avg(age) AS avg_age
from employee_demographics
group by gender
having avg_age(age) > 40
; 
