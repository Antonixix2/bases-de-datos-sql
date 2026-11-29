create trigger TRIG_INSERT_PRODUCT
on product
after insert
as
begin

	declare @pricep money = (select Price from inserted)
	declare @pricec money = (select Cost_price from inserted)

	if @pricep < @pricec
	begin
		print 'cost is higer than price'
		rollback transaction
	end
end
