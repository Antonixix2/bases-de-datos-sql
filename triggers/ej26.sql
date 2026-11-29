create trigger TRIG_CHECK_NUM_TEACHER
on TEACHER_DEPARTMENT
after insert
as
begin

	declare @depid int = (select id_depart from inserted)

	if (select COUNT(id_teacher) from TEACHER_DEPARTMENT where id_depart=@depid)>5
	begin
		print 'no pueden haber mas de 5 profesores'
		rollback transaction
	end
end
