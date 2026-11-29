create trigger TRIG_INSERT_EMPLOYEE
on employee
after insert
as
begin

	declare @datebirth date=(select BirthDate from inserted)
	declare @age tinyint =(select DATEDIFF(day, @datebirth, getdate()))/365

	if @age < 25
	begin

		print 'employee younger than 25'

		rollback transaction
	end

end

select * from EMPLOYEE