create or alter procedure CUSTOMER_METHODS
(@metodo varchar(50), @minimo int)
as
begin
	
	declare @id int, @name varchar(40), @list varchar(max)=''

	declare customer_cursor cursor
	for select CONCAT(First_Name, ' ', Last_Name), CUSTOMER.Customer_ID
		from CUSTOMER, CUST_ORDER, ORDER_LINE, SHIPPING_METHOD
		where CUSTOMER.Customer_ID=CUST_ORDER.Customer_ID
		and Method_Name = @metodo
		and CUST_ORDER.Order_ID=ORDER_LINE.Order_ID
		and SHIPPING_METHOD.Method_ID=CUST_ORDER.Shipping_Method_ID
		group by CUSTOMER.First_Name, CUSTOMER.Last_Name, CUSTOMER.Customer_ID
		having sum(Price) > @minimo
	
	open customer_cursor

	fetch next from customer_cursor into @name, @id

	while @@FETCH_STATUS=0
	begin
		select @list=@list+
		'CUSTOMER: '+@name+'          '
		+'TOTAL BILLS: '+cast(sum(Price)as varchar)
		from CUSTOMER, CUST_ORDER, ORDER_LINE
		where CUSTOMER.Customer_ID=CUST_ORDER.Customer_ID
		and CUST_ORDER.Order_ID=ORDER_LINE.Order_ID
		and CUSTOMER.Customer_ID=@id
		group by CUSTOMER.First_Name, CUSTOMER.Last_Name

		print  @list
		set @list=''
		
	fetch next from customer_cursor into @name, @id
	end
	close customer_cursor
	deallocate customer_cursor
end

--EXEC CUSTOMER_METHODS 'INTERNATIONAL', 120
