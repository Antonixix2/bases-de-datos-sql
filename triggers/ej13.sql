create trigger TRIG_UPDATE_ORDER_ORDERITEM
on orderitem
after insert
as
begin

	declare @orderid int = (select OrderId from inserted)
	declare @productd int = (select ProductId from inserted)

	declare @priceproduct decimal(12,2) =(select UnitPrice
	from PRODUCT
	where Id=@productd)

	declare @quantity int=(select Quantity from inserted)

	update ORDERITEM
	set UnitPrice = @priceproduct
	where OrderId=@orderid and ProductId=@productd

	update ORDERS
	set totalamount = totalamount+(@priceproduct*@quantity)
	where Id=@orderid

end