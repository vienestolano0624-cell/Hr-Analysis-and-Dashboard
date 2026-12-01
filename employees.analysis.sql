SELECT * FROM hr.analytics;
select * from hr.department;
select * from hr.location;

-- total employees
select count(*) as total_employees from hr.analytics;
 
 -- average salary by region
 select region, round(avg(monthly_salary), 2) as average_salary
 from hr.analytics
 group by region
 order by average_salary desc;
 
 -- average annual salary by department
 select department_name, round(avg(annual_salary), 2)  as avg_annual_salary
 from hr.analytics
 group by department_name
 order by avg_annual_salary;
 
 -- average salary by department
 select department_name, round(avg(monthly_salary), 2) as average_salary
 from hr.analytics
 group by department_name
 order by average_salary desc;
 
-- average age by department
select department_name, round(avg(age), 2) as average_age
from hr.analytics
group by department_name
order by average_age desc;

-- average satisfaction by employment type
select employment_type, avg(job_satisfaction) as average_satisfaction
from hr.analytics
group by employment_type
order by average_satisfaction;

-- average rating by job title
select job_title, avg(performance_rating) as average_rating
from hr.analytics
group by job_title
order by average_rating;



 
 
 
 
 
    
    
    
 





