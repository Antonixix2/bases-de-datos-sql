create trigger TRIG_WONGAMES
on played
after insert
as
begin

	declare @idplayer int = (select PlayerID from inserted)

	update PLAYER
	set PlayedMatches=PlayedMatches+1
	where PlayerId=@idplayer

end