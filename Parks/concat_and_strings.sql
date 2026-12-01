
-- concat and strings
select upper("sky");
select lower("Muhammd");

select first_name,
left(first_name, 4),
right(first_name, 4),
substring(first_name, 3, 2) as birth_month
birth_date, 
substring(birth_date, 6, 2),
from employee_demographics




select locate ('x' 'Alexander');

select first_name, last_name,
concat(first_name, '   ', last_name) as full_name
from employee_demographics;

