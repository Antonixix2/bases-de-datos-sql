1.-

select job_title as Job, concat(cast(avg(salary) as smallmoney), ' €') as Average_salary
from jobs, employees
where employees.job_id=jobs.job_id
group by job_title
having AVG(salary) >= 10000
order by AVG(salary) desc

2.-

select year(hire_date) as Year_hire, count(employee_id) as Total_employees
from employees
group by year(hire_date)
having COUNT (employee_id) >= 10

3.-

4.-

select CONCAT (first_name, ' ', last_name) as Employee
from employees, job_history
where employees.employee_id=job_history.employee_id
group by first_name, last_name
having count(job_history.employee_id) > 1

5.-

select jobs.job_id, job_title
from jobs, job_history
where jobs.job_id=job_history.job_id
and datediff(DAY, start_date, end_date) > 100
group by jobs.job_id, job_title
having count(employee_id) > 2