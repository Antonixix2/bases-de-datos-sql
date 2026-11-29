create trigger TRIG_INSERT_EMPLOYEE
on employee_project
after insert
as
begin

	declare @empid int =(select employee_id from inserted)
	declare @projectid int =(select projectID from inserted)
	declare @lvljob int =(select leveljob from employees where employee_id=@empid)
	declare @lvlproj int = (select LevelProject from projects where projectID=@projectid)
	
	if @lvljob >=@lvlproj
	begin

		print 'employee can work here'

	end
	else
	begin

		print 'not enough level'
		rollback transaction
	end

end

select * from employees