create or alter procedure ARTIST_ALBUMS
as
begin
	
	declare @name varchar(50), @id int, @list varchar(max)=''

	declare cursor_artist cursor
	for select Name, ArtistId
		from ARTIST
	open cursor_artist

	fetch next from cursor_artist into @name, @id

	while @@FETCH_STATUS=0
	begin

		print @name
		print replicate ('-', 30)

		select @list=@list+
		cast(Title as char(40))+
		'TRACKS: '+cast(COUNT(TrackId)as varchar)+char(10)

		from ALBUM, TRACK
		where ALBUM.ArtistId=@id
		and album.AlbumId=TRACK.AlbumId
		group by Title 

		print @list
		set @list=''

		fetch next from cursor_artist into @name, @id
	end
	close cursor_artist
	deallocate cursor_artist
end

--exec ARTIST_ALBUMS