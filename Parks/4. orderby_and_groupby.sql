-- Group By




select gender, avg(age)
from employee_demographics
group by gender
;



select occupation, salary
from employee_salary
group by occupation, salary
;


select gender, avg(age), max(age), min(age), count(age)
from employee_demographics
group by gender
;

-- order by

select *
from employee_demographics
order by first_name desc; 

select *
from employee_demographics
order by first_name asc; 


select gender, avg(age) 
from employee_demographics
group by gender
;


select occupation
from employee_salary
group by occupation, salary
;


select gender, avg(age), max(age), min(age), count(age)
from employee_de mographics
group by gender
;

-- order by

select *
from employee_demographics
order by gender, age desc ;

-- do not do this
select *
from employee_demographics
order by 5, 4;
 


