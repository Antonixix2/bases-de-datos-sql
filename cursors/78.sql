create or alter procedure CUSTOMERS_BILLS_YEAR
(@yearbill char(4))
as
begin

	declare @namecustomer varchar(80), @idcustomer int, @list varchar(max)=''

	declare cursor_customers cursor
	for select CUSTOMER.CustomerId, concat(FirstName, ' ', LastName)
		from CUSTOMER, INVOICE
		where customer.CustomerId=INVOICE.CustomerId
		and year(INVOICE.InvoiceDate)=@yearbill
	open cursor_customers

	fetch next from cursor_customers into @idcustomer, @namecustomer

	while @@FETCH_STATUS=0
	begin

		print @namecustomer
		print '------------'
		select @list=@list+CAST(INVOICE.InvoiceId as char(4))+
		CAST(SUM(UnitPrice*Quantity) as char(5))+char(10)
		from INVOICE, INVOICELINE
		where invoice.CustomerId=@idcustomer
		and invoice.InvoiceId=INVOICELINE.InvoiceId
		group by INVOICE.InvoiceId

		print @list
		set @list=''

		fetch next from cursor_customers into @idcustomer, @namecustomer
	end

	close cursor_customers
	deallocate cursor_customers

end

--exec CUSTOMERS_BILLS_YEAR '2009'