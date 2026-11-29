create trigger TRIG_UPDATE_SALARY
on dependents
after insert
as
begin

	declare @relationship varchar(25) = (select relationship from inserted)
	declare @empid int = (select employee_id from inserted)

	if @relationship='child'
	begin

		update employees
		set salary=salary+200
		where @empid=employee_id
	end

end