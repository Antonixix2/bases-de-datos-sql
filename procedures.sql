--6
create or alter procedure CUST_ORDERS_SHIPPERS
(@custid char(5))
as
begin

	select OrderID, convert(varchar, OrderDate, 3), convert(varchar, RequiredDate, 3), convert(varchar, ShippedDate, 3) , DATEDIFF(DAY, OrderDate, RequiredDate), CompanyName
	from Orders, Shippers
	where Orders.CustomerID=@custid
	and Orders.ShipVia=Shippers.ShipperID

end
exec CUST_ORDERS_SHIPPERS TOMSP

--7
create or alter procedure FIVE_MOST_EXP_PRODUCTS
as
begin

	select top (5) ProductName, UnitPrice
	from Products 
	order by UnitPrice desc

end
exec FIVE_MOST_EXP_PRODUCTS

--8
create or alter procedure SALES_CUSTOMER_COUNTRY_YEAR
(@country varchar(15), @year as char(4))
as
begin
	select CompanyName, cast(sum((UnitPrice*Quantity)*(1-Discount))as money) as Total_purchased
	from Customers, Orders, Order_Details
	where Customers.CustomerID=Orders.CustomerID
	and Orders.OrderID=Order_Details.OrderID
	and Country like '%'+@country+'%' and year(OrderDate)=@year
	group by CompanyName
end
exec SALES_CUSTOMER_COUNTRY_YEAR Spain, 1996

--9
create or alter procedure SALES_BETWEEN_DATES
(@fecha1 varchar(20), @fecha2 varchar(20))
as 
begin
	select Orders.OrderID, CONVERT(varchar, ShippedDate, 3) as shippedDate, cast(sum((UnitPrice*Quantity)*(1-Discount))as money) as Subtotal
	from Orders, shippers, Order_Details
	where Orders.ShipVia=Shippers.ShipperID
	and Orders.OrderID=Order_Details.OrderID
	and Orders.ShippedDate between @fecha1 and @fecha2
	group by Orders.OrderID, ShippedDate
end
exec SALES_BETWEEN_DATES '01/01/1997', '05/01/1997'

--10
create or alter procedure SALES_BETWEEN_YEARS
(@año1 char(4), @año2 char(4))
as 
begin
	select year(Orders.ShippedDate), cast(sum((UnitPrice*Quantity)*(1-Discount))as money) as Subtotal
	from Orders, Order_Details
	where Orders.OrderID=Order_Details.OrderID
	and year(Orders.ShippedDate) between @año1 and @año2
	group by year(Orders.ShippedDate)
	order by year(ShippedDate)
end
exec SALES_BETWEEN_YEARS 1996, 1998

--11

declare @city varchar(50)
set @city = 'Baldwin'
select CONCAT(first_name, ' ', last_name) as Emloyee, STAFF.phone
from STAFF, STORE
where STORE.store_id=STAFF.store_id
and city=@city

--12

declare @category varchar(25)
declare @model_y char(4)
set @category = 'Children'
set @model_y = '2016'

select product_name
from PRODUCT, CATEGORY
where PRODUCT.category_id=CATEGORY.category_id
and category_name like '%'+@category+'%'
and model_year=@model_y

--13

create or alter procedure EMPLOYEES_STORE
(@store varchar(50))
as 
begin
	select CONCAT(emp.first_name, ' ', emp.last_name) as Employee, CONCAT(bos.first_name, ' ', bos.last_name) as Manager
	from STAFF as emp, STORE, STAFF as bos
	where emp.store_id=STORE.store_id
	and emp.manager_id=bos.staff_id
	and store_name like '%'+@store+'%'
end
exec EMPLOYEES_STORE Rowlett

--14

create or alter procedure STOCK_CATEGORY_STORE
(@category as varchar(25), @year char(4))
as 
begin
	select product_name, brand_name, store_name, quantity
	from PRODUCT, BRAND, STORE, STOCK, CATEGORY
	where PRODUCT.brand_id=BRAND.brand_id
	and PRODUCT.product_id=STOCK.product_id
	and STOCK.store_id=STORE.store_id
	and PRODUCT.category_id=CATEGORY.category_id
	and category_name like '%'+@category+'%'
	and model_year=@year
end
exec STOCK_CATEGORY_STORE electric, 2016

--15
create or alter procedure BEST_3_EMPLOYEES
(@year as char(4))
as
begin
	select top 3 CONCAT(first_name, ' ', last_name) as Employee, COUNT(ORDERS.staff_id) as Total_Orders
	from STAFF, ORDERS
	where STAFF.staff_id=ORDERS.staff_id
	and YEAR(order_date) = @year
	group by first_name, last_name
	order by COUNT(ORDERS.staff_id) desc
end
exec BEST_3_EMPLOYEES 2017

--16
create or alter procedure TOTAL_ORDERS_STATE_YEAR
(@year char(4))
as 
begin
	declare @list varchAR(MAX)
	set @list=''
	select @list=@list+

	from 

end

--19
create or alter procedure COMPARE_TWO_NUMBERS
(@num1 tinyint, @num2 tinyint)
as
begin
	
	if @num1 > @num2
	begin
		print 'number 1 is bigger than num2'
	end
	if @num2 > @num1
	begin
		print 'number 2 is bigger than num1'
	end
	if @num1 = @num2
	begin
		print 'number 1 is equal to num2'
	end
end

--20

create or alter procedure COMPARE_TWO_LETTERS
(@letter1 char(1), @letter2 char(1))
as
begin
	if @letter1 like @letter2
	begin
		print @letter1+' is equal to '+@letter2 
	end
	else
	begin
		print 'the letters are different'
	end
end

--21
create or alter procedure COMPARE_THREE_NUMBERS
(@num1 tinyint, @num2 tinyint, @num3 tinyint)
as
begin
	
	if @num1 > @num2 and @num1 > @num3
	begin
		print 'number 1 is the biggest'
	end
	if @num2 > @num1 and @num2 > @num3
	begin
		print 'number 2 is the biggest'
	end
	if @num3 > @num1 and @num3 > @num2
	begin
		print 'number 3 is the biggest'
	end
	if @num1 = @num2 and @num1 = @num3
	begin
		print 'all numbers are equal'
	end
end

--22
create or alter procedure COLOUR_CODE
(@colour char(1))
as
begin
	if @colour like 'B'
	begin
		print 'colour is blue'
	end 
	if @colour like 'R'
	begin
		print 'colour is red'
	end 
	if @colour like 'G'
	begin
		print 'colour is green'
	end 
	else
	begin
		print 'colour does not exist'
	end
end

--23
create or alter procedure CALCULATOR
(@operation varchar(15), @num1 real, @num2 real)
as
BEGIN
    IF @operation = 'ADDITION'
        SELECT @num1 + @num2 AS Result
    ELSE IF @operation = 'SUBSTRACTION'
        SELECT @num1 - @num2 AS Result
    ELSE IF @operation = 'MULTIPLICATION'
        SELECT @num1 * @num2 AS Result
    ELSE IF @operation = 'DIVISION'
        SELECT @num1 / @num2 AS Result
END
	
EXEC CALCULATOR 'DIVISION', 5,2

--24

create or alter procedure TYPE_TAXES
(@price smallint, @quantity smallint, @type_tax tinyint)
as
BEGIN
    IF @type_tax = 1
        PRINT ' total = ' + CAST(@price * @quantity AS VARCHAR(20))

    ELSE IF @type_tax = 2
        PRINT ' total = ' + CAST((@price * @quantity) + ((@price * @quantity) * 0.10) AS VARCHAR(20))

    ELSE IF @type_tax = 3
        PRINT ' total = ' + CAST((@price * @quantity) + ((@price * @quantity) * 0.15) AS VARCHAR(20))

    ELSE
        PRINT ' total = ' + CAST((@price * @quantity) + ((@price * @quantity) * 0.20) AS VARCHAR(20))
END

EXEC TYPE_TAXES 10,30,4

--25

create or alter procedure moreclients
as
	
begin

--26
create or alter procedure EMPLOYEE_ORDERS
(@emp1 varchar(50), @emp2 varchar(50))
as
begin
	declare @emp1id int, @emp2id int, @orders1 int, @orders2 int

	SET @emp1id = (
    SELECT staff_id
    FROM staff
    WHERE first_name = @emp1);

	SET @emp2id = (
    SELECT staff_id
    FROM staff
    WHERE first_name = @emp2);

	select @orders1 =COUNT(order_id)
	from ORDERS
	where @emp1id = staff_id

	select @orders2 =COUNT(order_id)
	from ORDERS
	where @emp2id = staff_id

	if @orders1 > @orders2
	begin
		print 'The employee '+@emp1+' sold more than '+@emp2
		print @emp2+' sold '+cast(@orders2 as varchar)
		print @emp1+' sold '+cast(@orders1 as varchar)
	end
	else if @orders1 < @orders2
	begin
		print 'The employee '+@emp2+' sold more than '+@emp1
		print @emp2+' sold '+cast(@orders2 as varchar)
		print @emp1+' sold '+cast(@orders1 as varchar)
	end
end

EXEC EMPLOYEE_ORDERS 'Genna', 'Mireya'

--27

create or alter procedure COMPARE_CITIES
(@cust1 as varchar(50), @cust2 as varchar(50))
as 
begin
	declare @city1 varchar(50), @city2 varchar(50)

	select @city1 =  city
	from CUSTOMER
	where CONCAT(first_name, ' ', last_name)=@cust1 
	select @city2 =  city
	from CUSTOMER
	where CONCAT(first_name, ' ', last_name)=@cust2

	if @city1 like @city2
	begin
		print 'they live in the same city'
	end
	else
	begin
		print 'they don t live in the same city'
	end
end

EXEC COMPARE_CITIES 'Cyndi Dyer', 'Sam Lester'

--28

create or alter procedure INCENTIVE
(@emp1 varchar(50), @money int)
as
begin
	declare @empid int
	select @empid = 
	from STAFF
	where CONCAT(first_name, ' ', last_name)=@emp1


end

--29
CREATE OR ALTER PROCEDURE BILLS_HIGHER_THAN
(@total INT)
AS
BEGIN
    DECLARE @list VARCHAR(MAX)
    SET @list=''

    PRINT '    NUM ORDER        DATE        CLIENT              TOTAL BILL'
    PRINT '==============================================================='
    
    SELECT @list = @list + SPACE(4) +
        CAST(ORDERS.order_id AS CHAR(7)) +
        CAST(ORDERS.order_date AS CHAR(12)) +
        CAST(CUSTOMER.first_name + ' ' + CUSTOMER.last_name AS CHAR(20)) +
        CAST(
            CAST(SUM(quantity * list_price * (1 - discount)) AS DECIMAL(10,2))
        AS VARCHAR(20))
        + CHAR(10)
    FROM ORDERS, ORDER_ITEM, CUSTOMER
    WHERE ORDERS.order_id = ORDER_ITEM.order_id
      AND ORDERS.customer_id = CUSTOMER.customer_id
    GROUP BY ORDERS.order_id, ORDERS.order_date,
             CUSTOMER.first_name, CUSTOMER.last_name
    HAVING SUM(quantity * list_price * (1 - discount)) > @total

    PRINT @list
END

EXEC BILLS_HIGHER_THAN 25000
--30

create or alter procedure Customers_brasil
as
begin
	declare @list varchar(max)=''

	select @list=@list+
	CAST(CustomerID as char(10))
	+CAST(CompanyName as char(35))
	+CAST(Customers.ContactName as varchar)
	+char(10)
	from Customers
	where Country like 'Brazil'

	print @list
end

exec Customers_brasil

--31

--32

create or alter procedure INSERT_NEW_PROVINCE2
    @province varchar(35)
as 
begin
    if exists 
    (
        select 1
        from province
        where NameProvince = @province
    )
    begin
        print 'The province already exists'
    end
    else
    begin
        insert into province (NameProvince)
        values (@province)
    end
end

--33

--34

--35

--36

--37

--38

--39

--40

create or alter procedure BILL
(@customerid int, @orderid int, @orderdate date)
as 
begin
	declare @customername varchar(80)
	DECLARE @list varchar(max)=''

	select @customername=concat(first_name, ' ', last_name)
	from CUSTOMER
	where customer_id=@customerid

	if @customername is null
	begin
		print 'customer id does not exist'
		return
	end
	print @customername+ space(5)+ cast(@orderdate as varchar)

	print 'NAME PRODUCT								UNITS	PRICE	DISCOUN	F.PRICE	SUBTOTAL'
	PRINT '=================================================================================='
	select @list=@list+

	from ORDERS, ORDER_ITEM, PRODUCT
	where ORDERS.order_id
end

--41
create or alter procedure MINIMUM_STOCK
(@min tinyint)
as
begin
	print 'STORE					PRODCT														Units'
	print '======================================================================================='

	declare @list varchar(max)=''

	select @list=@list +
	CAST(store_name as char(25))+
	CAST(product_name as char(60))+
	CAST(quantity as varchar)+
	char(10)
	from STORE, STOCK, PRODUCT
	where STORE.store_id=STOCK.store_id
	and STOCK.product_id=PRODUCT.product_id
	and quantity <= @min

	print @list
end

EXEC MINIMUM_STOCK 3

--42

create or alter procedure NEW_STUDENT
as
begin

end

--43

--44

--45

--46

--47

--48

--49

--50

--51

--52

--53

--54

--55

create or alter procedure SPORT_EVENTS
as
begin
	declare @list varchar(max)=''

	select @list=@list+'Sport name: '+sport_name
	+char(10)
	+replicate('=',30)
	+char(10)
	+string_agg(event_name, char(10))
	+char(10)
	+char(10)
	from SPORT, EVENT
	where SPORT.sport_id=EVENT.sport_id
	group by sport_name

	print @list
end

exec SPORT_EVENTS

--prueba string_agg

create or alter procedure Category_products
as
begin
	declare @list varchar(max)=''

	select @list=@list+'Category: '+CategoryName
	+char(10)
	+REPLICATE('=',30)
	+char(10)
	+STRING_AGG(ProductName, char(10))
	+char(10)
	+char(10)
	from Categories, Products
	where Categories.CategoryID=Products.CategoryID
	group by CategoryName

	print @list

end

exec Category_products

--56

create or alter procedure PHYSICIAN_TRAINED_IN
as
begin
	declare @list varchar(max)=''

	select @list=@list+'Doctor: '+NamePhysician
	+char(10)
	+REPLICATE('-',30)
	+char(10)
	+STRING_AGG(NameTreatment, char(10))
	+char(10)
	+char(10)

	from PHYSICIAN, TRAINED_IN, TREATMENT
	where PHYSICIAN.PhysicianID=TRAINED_IN.PhysicianID
	and TRAINED_IN.CodeTreatment=TREATMENT.CodeTreatment
	group by NamePhysician

	print @list
end

exec PHYSICIAN_TRAINED_IN

--57

create or alter procedure APPOINTMENTS_MONTH_YEAR
(@month tinyint, @year char(4))
as
begin
	declare @list varchar(max)=''
	
	select @list=@list+'Date: '+cast(DateAppointment as varchar)
	+char(10)
	+replicate('-',30)
	+char(10)
	+STRING_AGG(CAST(Start AS char(5)) + ' - ' +
            CAST(Finish AS char(5)) + SPACE(10) +
            NamePatient,
            CHAR(10))
	+char(10)
	+char(10)
	from APPOINTMENT, patient
	where APPOINTMENT.PatientSSN=PATIENT.PatientSSN
	and MONTH(DateAppointment)=@month and YEAR(DateAppointment)=@year
	group by DateAppointment

	print @list
end

EXEC APPOINTMENTS_MONTH_YEAR 5, 2008

--58

--59

--60

--61

--62

--63

--64

--65

--66

--67

--68

--69

--70

create or alter procedure REGION_TOTAL_EMPLOYEES
as
begin
	declare @list varchar(max)=''
	declare @contador int=1
	declare @maxcontador int
	select @maxcontador = MAX(region_id)
	from regions
	declare @regionname varchar(25)

	while @contador<=@maxcontador
	begin
		select @regionname=region_name
		from regions
		where region_id=@contador



		set @contador=@contador+1
		print @list
		set @list=''
	end


end

--71

--72

--73

--74

--75

--76

--77