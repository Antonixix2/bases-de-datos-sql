create or alter procedure BILLS_MONTH
(@mes tinyint, @año char(4))
as
begin
	declare @id char(5), @date date, @nameemployee varchar(50), @nameclient varchar(50), @list varchar(max)=''

	declare cursor_orders cursor
	for select ORDERS.OrderID, OrderDate, NameEmployee, NameClient
		from ORDERS, EMPLOYEE, CLIENT
		where ORDERS.EmployeeID=EMPLOYEE.EmployeeID
		and ORDERS.ClientID=CLIENT.ClientID
		and year(OrderDate)=@año 
		and MONTH(OrderDate)=@mes

	open cursor_orders
	fetch next from cursor_orders into @id, @date, @nameemployee, @nameclient

	while @@FETCH_STATUS=0
	begin
		
		print 'Order: '+@id+'			Date: '+cast(@date as varchar)
		print 'Employee: '+@nameemployee
		print 'Client: '+@nameclient
		print ''
		print 'PRODUCT		CATEGORY	QUANTITY	PRICE'
		print '------------------------------------------'

		select @list=@list+
		CAST(NameProduct as char(30))
		
		from ORDER_DETAILS, PRODUCT
		

		print @list
		set @list=''
		fetch next from cursor_orders into @id, @date, @nameemployee, @nameclient

	end

	close cursor_orders
	deallocate cursor_orders
end

--exec BILLS_MONTH 3, 2025