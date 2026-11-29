create trigger TRIG_UPDATE_BILL
on phonecall
after insert
as
begin

	declare @dni char(13) = (select DNI from inserted)
	declare @date date = (select DateCall from inserted)
	declare @month tinyint = (select month(DateCall) from inserted)
	declare @year int = (select year(DateCall) from inserted)
	declare @seconds int=(select Seconds from inserted)
	declare @codeplan int=(select CodePlan from Customer where DNI=@dni)
	declare @amount money =(select @seconds*PricePerSecond+ConnectionFee from PricingPlan where Code=@codeplan)

	if @dni in (select DNI from Bill where MonthCall=@month and YearCall=@year)
	begin

		update bill
		set Amount=Amount+@amount
		where DNI=@dni and MonthCall=@month and YearCall=@year

	end
	else
	begin

		insert into Bill
		values (@dni, @month, @year, @amount)

	end
end