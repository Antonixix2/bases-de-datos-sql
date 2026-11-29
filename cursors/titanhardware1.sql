create or alter procedure WORK_EMPLOYEE_MONTH
(@mes tinyint, @año char(4))
as
begin
	declare @id char(5), @name varchar(100), @list varchar(max)=''

	declare cursor_employee cursor
	for select distinct EMPLOYEE.EmployeeID, NameEmployee
		from EMPLOYEE, WORK_ORDERS
		where EMPLOYEE.EmployeeID=WORK_ORDERS.EmployeeID
		and year(DateAssembly)=@año 
		and MONTH(DateAssembly)=@mes

	open cursor_employee
	fetch next from cursor_employee into @id, @name

	while @@FETCH_STATUS=0
	begin
		print 'Employee: '+@name
		print '		Product		Units Assembled'
		print '================================'

		select @list=@list+
		CAST(Category as char(30))
		+CAST(sum(WORK_ORDERS.Quantity) as varchar)+char(10)
		from WORK_ORDERS, PRODUCT
		where WORK_ORDERS.ProductID=PRODUCT.ProductID
		and WORK_ORDERS.EmployeeID=@id
		and year(DateAssembly)=@año 
		and MONTH(DateAssembly)=@mes
		group by PRODUCT.Category

		print @list
		set @list=''
		fetch next from cursor_employee into @id, @name
	end

	close cursor_employee
	deallocate cursor_employee
end

--exec WORK_EMPLOYEE_MONTH 3,2025