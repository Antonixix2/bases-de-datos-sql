create trigger TRIG_UPDATE_CONTRACT_INCOME
on contract
after insert
as
begin

	declare @numparty int =(select NumParty from inserted)
	declare @dateparty date = (select DateParty from party where NumParty=@numparty)
	declare @starttime time = (select StartTime from inserted)
	declare @endtime time = (select EndTime from inserted)
	declare @numservice int = (select NumService from inserted)
	declare @price smallmoney=(select Price from SERVICE where NumService=@numservice)
	declare @item int=(select Item from inserted)

	update CONTRACT
	set TotalTime=DATEDIFF(MINUTE, @starttime, @endtime)
	where NumParty=@numparty

	if @numparty in (select NumParty from INCOME)
	begin

		update INCOME
		set TotalIncome=TotalIncome+@price+@item
		where NumParty=@numparty

	end
	else
	begin

		insert into INCOME values
		(@numparty, @dateparty, @price+@item)

	end
end