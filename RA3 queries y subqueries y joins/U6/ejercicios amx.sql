--Exercise 64

select department_name
, concat (last_name, ', ', first_name) as Manager
, floor (DATEDIFF (day, hire_date, getdate())/365.25) as Years_Working
from departments, employees
where departments.manager_id = employees.employee_id
order by Years_Working DESC

--Exercise 65

select department_name, concat (cast(AVG(salary)as decimal (9,2)), '  ') as Average_Salary
from departments, employees
where departments.department_id = employees.department_id
group by department_name

--Exercise 66

select CONCAT (BOSS.first_name, ', ' , BOSS.last_name) as BOSS
, COUNT (EMP.employee_id) as Total_Employees
from employees EMP, employees BOSS
where EMP.manager_id = BOSS.employee_id
Group by BOSS.first_name, BOSS.last_name
HAVING COUNT (EMP.employee_id) > 6
order by Total_Employees desc

--Exercise 67

select YEAR(hire_date) as Year_Hire, COUNT (employee_id) as Total_Employees
from employees
where (year(hire_date) in ('2017', '2018', '2019'))
group by year(hire_date)

--Exercise 68

select job_title, datediff(day, hire_date, floor (GETDATE())/365.25) as Years_Working
from  jobs, employees
where employees.job_id = jobs.job_id and employees.first_name = 'Neena' and employees.last_name = 'Kochhar'

--Exercise 69

select first_name, last_name, job_title, start_date, end_date, datediff(day, start_date, end_date)/365 as Years_Working
from  jobs, employees, job_history
where employees.employee_id = job_history.employee_id
  and job_history.job_id = jobs.job_id
  and employees.first_name = 'Neena'
  and employees.last_name = 'Kochhar'
group by first_name, last_name, job_title, start_date, end_date

--Exercise 70

select job_id, job_title, min_salary, max_salary
from jobs
where min_salary > 10000