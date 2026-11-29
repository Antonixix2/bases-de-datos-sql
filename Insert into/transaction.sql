--25

begin transaction
declare @customerid int
if (select CustomerId from CUSTOMER where CUSTOMER.NameCustomer='John Smith') is null
	begin
	print 'Customer not exist'
	rollback transaction
	end
else 
	begin 
	set @customerid = (select CustomerId from CUSTOMER where CUSTOMER.NameCustomer='John Smith')
	end

declare @salespersonid int
if (select salesmanid from SALESMAN where NameSalesMan='Alice Carter') is NULL
	begin
	print 'salesman not exist'
	rollback transaction
	end
else
	begin
	set @salespersonid=(select salesmanid from SALESMAN where NameSalesMan='Alice Carter')
	end

insert into ORDERS (PurchaseAmt, DateOrder, CustomerId,SalesManId) values
(350, GETDATE(), @customerid, @salespersonid);


IF @@ERROR = 0
BEGIN
 COMMIT TRANSACTION;
print 'The customer and the order completed successfully'
END
ELSE
BEGIN
 ROLLBACK TRANSACTION;
print 'Transaction failed'
END;

--26
begin transaction
declare @customerid int
if (select CustomerId from CUSTOMER where NameCustomer='Pedro Ruiz') is null
	begin
		print 'Customer is null'
	end
else 
	begin
		set @customerid= (select CustomerId from CUSTOMER where NameCustomer='Pedro Ruiz')
	end

delete 
from ORDERS
where CustomerId=@customerid

delete 
from CUSTOMER
where CustomerId=@customerid

IF @@ERROR = 0
BEGIN
 COMMIT TRANSACTION;
print 'Delete completed'
END
ELSE
BEGIN
 ROLLBACK TRANSACTION;
print 'Transaction failed'
END;

--27 ,2 opciones

begin transaction

declare @customerid int
if (select CustomerID from CUSTOMER where (FirstName='John' and LastName='Doe')) is null
	begin
		print'CustomerId is null'
	end
else 
	begin
		set @customerid=(select CustomerID from CUSTOMER where (FirstName='John' and LastName='Doe'))
	end

update BANK_ACCOUNT
set Balance=Balance-300
from BANK_ACCOUNT
where CustomerID=@customerid
and IsPrimaryAccount=0
and balance-300>=0
select * from BANK_ACCOUNT
rollback

select * from BANK_ACCOUNT

--28

begin transaction

declare @enviaid int
set @enviaid=
	(select CustomerID 
	from CUSTOMER 
	where FirstName='John' and LastName='Doe')

declare @recibeid int
set @recibeid=
	(select CustomerID 
	from CUSTOMER 
	where FirstName='Jane' and LastName='Smith')

if (@enviaid) is null
	begin
		print'The sender does not exist'
		rollback transaction
		return
	end

if (@recibeid) is null
	begin
		print'The reciver does not exist'
		rollback transaction
		return
	end

if (select Balance-500
	from BANK_ACCOUNT
	where CustomerID=@enviaid
	and IsPrimaryAccount=1) > 0
	begin
	update BANK_ACCOUNT
	set Balance=Balance-500
	where CustomerID=@enviaid
	and IsPrimaryAccount=1

	update BANK_ACCOUNT
	set Balance=Balance+500
	where CustomerID=@recibeid
	and IsPrimaryAccount=1
	end
else 
	begin
	print'Not enough money for the transaction'
	end
select * from BANK_ACCOUNT
rollback
select * from BANK_ACCOUNT

--29

