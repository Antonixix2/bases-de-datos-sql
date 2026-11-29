create trigger TRIG_RANKING
on match
after insert
as 
begin

	declare @day date = (select DayMatch from inserted)
	declare @idlocal tinyint = (select HomeTeam from inserted)
	declare @idvisit tinyint = (select AwayTeam from inserted)
	declare @gollocal tinyint = (select HomeGoal from inserted)
	declare @golvisit tinyint = (select AwayGoal from inserted)

	if @gollocal>@golvisit
	begin
		
		insert into STANDING
		values (@day, @idlocal, 3)

		insert into STANDING
		values (@day, @idvisit, 0)

	end

	if @gollocal<@golvisit
	begin
		
		insert into STANDING
		values (@day, @idlocal, 0)

		insert into STANDING
		values (@day, @idvisit, 3)

	end

	if @gollocal=@golvisit
	begin
		
		insert into STANDING
		values (@day, @idlocal, 1)

		insert into STANDING
		values (@day, @idvisit, 1)

	end

end

insert into MATCH values(getdate(), 6, 7, 3, 2)

select * from STANDING