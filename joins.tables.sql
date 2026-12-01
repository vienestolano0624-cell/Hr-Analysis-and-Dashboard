SELECT * FROM hr.analytics;
SELECT * FROM hr.department;
SELECT * FROM hr.location;

-- employees and departments
select a.employee_id, a.job_title, a.department_name, a.monthly_salary, a.attrition
from hr.analytics a
join hr.department d
on a.department_id = d.department_id;

-- employees and location 
select a.employee_id, a.job_title, a.department_name, a.monthly_salary, l.region, l.city, a.attrition
from hr.analytics a
join hr.location l
on a.location_id = l.location_id;

-- employees, department and location information
select
    e.employee_id,
    e.gender,
    e.age,
    e.job_title,
    d.department_name,
    l.city,
    l.region,
    e.monthly_salary,
    e.job_satisfaction,
    e.performance_rating,
    e.overtime,
    e.attrition
from hr.analytics e
left join hr.department d
    on e.department_id = d.department_id
left join hr.location l
    on e.location_id = l.location_id;