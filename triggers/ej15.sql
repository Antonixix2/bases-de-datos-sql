create trigger TRIG_INSERT_EMPLOYEE
on employees
after insert
as
begin

	declare @employeeid int = (select employee_id from inserted)
	declare @job int = (select job_id from inserted)
	declare @managerid int = (select manager_id from inserted)
	declare @salary decimal(8,2) = (select salary from inserted)
	declare @departmentid int = (select department_id from inserted)
	declare @managerdepartment int = (select department_id from employees where employee_id=@managerid)
	declare @minsalary decimal(8,0) = (select from )

	if @managerdepartment=@departmentid
	begin
		if 
		begin

		end
		else
		begin

		end
	end
	else
	begin
		print 'wrong department'
	end

end