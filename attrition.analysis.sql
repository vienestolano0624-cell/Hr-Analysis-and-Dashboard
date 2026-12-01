SELECT * FROM hr.analytics;
SELECT * FROM hr.department;
SELECT * FROM hr.location;

-- attrition count
    select attrition, count(*) as total_employees
    from hr.analytics 
    group by attrition;
    
-- attrition rate by department
    select department_name, count(*) as total_employees, sum(attrition = 'Yes') as employees_left, round(sum(attrition = 'Yes') * 100 / Count(*), 2) as attrition_rate
    from hr.analytics
    group by department_name
    order by attrition_rate desc;

-- job satisfaction and attrition
  select job_satisfaction, count(*) as total_employees, sum(attrition = 'Yes') as employees_left
  from hr.analytics
  group by job_satisfaction 
  order by employees_left;
  
  -- attrition base on overtime
 select overtime, count(*) as total_employees,
 sum(attrition = "Yes") as employees_left,
 round(sum(attrition = 'Yes') * 100 / count(*), 2) as attrition_rate
 from hr.analytics 
 group by overtime;
 
 -- satisfaction and attrition
 select job_satisfaction, count(*) as total_employees, sum(attrition = 'Yes') as employees_left
 from hr.analytics
 group by job_satisfaction
 order by employees_left;
 
 -- avergae rating by department
 select department_name, round(avg(performance_rating),2) as avg_rating
 from hr.analytics
 group by department_name
 order by avg_rating;