create or alter procedure AUTHOR_BOOKS
as
begin
	declare @id int, @name varchar(40)

	declare author_cursor cursor
	for select Author_ID, Author_Name
		from AUTHOR
	open author_cursor

	fetch next from author_cursor into @id, @name

	while @@FETCH_STATUS=0
	begin
		
		print

	end

end