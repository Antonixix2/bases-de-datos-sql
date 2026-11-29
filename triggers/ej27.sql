create trigger TRIG_INSERT_EMPLOYEE
on employees
after insert
as
begin

	declare @lvljob int =(select leveljob from inserted)

	if @lvljob between 10 and 22
	begin

		print 'correct level'

	end
	else
	begin

		print 'incorrect level'
		rollback transaction

	end
end

select * from employees