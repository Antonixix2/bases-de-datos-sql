create trigger TRIG_WONGAMES
on match
after insert
as
begin

	declare @team1 tinyint = (select Team1 from inserted)
	declare @team2 tinyint = (select Team2 from inserted)
	declare @set1 tinyint = (select WonSetTeam1 from inserted)
	declare @set2 tinyint = (select WonSetTeam2 from inserted)

	if @set1 = 3
	begin

		update TEAM
		set WonGames=WonGames+1
		where Team=@team1

	end
	else 
	begin

		update TEAM
		set WonGames=WonGames+1
		where Team=@team2

	end

end