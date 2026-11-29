create or alter procedure PRODUCT_IN_STOCK
(@categoria varchar(20))
as
begin
	declare @id char(10), @name varchar(30), @precio smallmoney, @list varchar(max)=''

	declare cursor_product cursor
	for select ProductID, NameProduct, Price
		from PRODUCT
		where Category=@categoria
	open cursor_product
	fetch next from cursor_product into @id, @name, @precio

	while @@FETCH_STATUS=0
	begin
		
		print @name+'          '+cast(@precio as varchar)
		print 'COMPONENTS: '
		
		select @list=@list+
		'     '
		+CAST(NamePart as char(30))
		+CAST(USE_PART.Quantity as char(5))
		+concat(CAST(RetailPrice as varchar), ' €')+char(10)
		from USE_PART, PART
		where USE_PART.ProductID=@id
		and USE_PART.PartID=PART.PartID
		
		print @list
		set @list=''
		fetch next from cursor_product into @id, @name, @precio
		print'--------------------------'
	end
	close cursor_product
	deallocate cursor_product
end

--exec PRODUCT_IN_STOCK 'All-in-one'