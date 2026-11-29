create trigger TRIG_INSERT_JOB_HISTORY
on employees
after update
as
begin

	declare @employeeid int = (select employee_id from inserted)
	declare @olddepartment int = (select department_id from deleted)
	declare @jobid int = (select job_id from inserted)
	declare @jobidold int = (select job_id from deleted)
	declare @hiredate date = (select hire_date from inserted)
	
	if @jobid <> @jobidold
	begin

		insert into job_history
		values (@employeeid, @hiredate, getdate(), @jobidold, @olddepartment)

	end
end