create trigger TRIG_UPDATE_STATUS
on orders
after update
as
begin

	declare @expdate date =(select Expected_date from inserted)
	declare @deliverydate date =(select Delivery_date from inserted)
	declare @codeorder int =(select Code_order from inserted)
	declare @olddate date =(select Delivery_date from deleted)

	if @olddate is null and @deliverydate is not null
	begin
		update orders
		set Status='Entregado'
		where Code_order=@codeorder

		if @expdate > @deliverydate
		begin
	
			update orders
			set Coments='La entrega llego antes de lo esperado'
			where Code_order=@codeorder

		end
	end
end