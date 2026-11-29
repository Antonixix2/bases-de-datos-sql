--10
begin transaction
select * from EMPLOYEE
update EMPLOYEE
set Salary=Salary*1.1
where DepartmentID in 
	(select DepartmentID
	from EMPLOYEE
	group by DepartmentID
	having AVG(Salary)<2000)
select * from EMPLOYEE
rollback;

--11
begin transaction
select * from PRODUCT
update PRODUCT
set UnitPrice=UnitPrice*(1+Rate)
from PRODUCT, SUPPLIER, COUNTRY, INFLATION
where PRODUCT.SupplierID=SUPPLIER.SupplierID
and SUPPLIER.CountryName=COUNTRY.CountryName
and COUNTRY.CountryName=INFLATION.CountryName
and YearInf=2024
and Rate>0.05
select * from PRODUCT
rollback;

--12
begin transaction
select* from ORDERS
update ORDERS
set Status=
case
	when DATEDIFF(DAY, OrderDate, GETDATE())/365>1 then 'Archived'
	when (OrderID in
			(select ORDERS.OrderID
			from ORDERS, ORDER_DETAILS
			where ORDERS.OrderID=ORDER_DETAILS.OrderID
			group by ORDERS.OrderID
			having sum(UnitPrice*Quantity*(1-discount))>1000))then 'Priority'
	else 'Regular'
end
select * from ORDERS
rollback;

--13

BEGIN TRANSACTION;

UPDATE CUSTOMER
SET CompanyName = CONCAT('VIP-', CompanyName)
WHERE CustomerID IN (
    SELECT CustomerID
    FROM ORDERS
    GROUP BY CustomerID
    HAVING COUNT(OrderID) > 10
);

ROLLBACK;

--14
begin transaction
update CUSTOMER
set IsActive = 0
where CustomerID in
	(select CustomerID
	from ORDERS
	where DATEDIFF(DAY, OrderDate, GETDATE())>365
	)
rollback;

--16
begin transaction
select * from PRODUCT
update PRODUCT
set UnitPrice=UnitPrice*0.80
from product
where ProductID in (
	select ProductID
	from ORDERS, ORDER_DETAILS
	where ORDERS.OrderID=ORDER_DETAILS.OrderID
	and OrderDate>=DATEADD(MONTH,-6, GETDATE())
	group by ProductID
	having sum (Quantity)<50)
select * from PRODUCT
rollback

--17
begin transaction
delete 
from ORDER_DETAILS
where OrderID in 
	(select OrderID
	from ORDERS
	where ShippedDate is null and datediff(day,RequiredDate, GETDATE())<=10)

delete
from orders
where OrderID in 
	(select OrderID
	from ORDERS
	where ShippedDate is null and datediff(day,RequiredDate, GETDATE())<=10)

rollback

--18

begin transaction

delete 
from PRODUCT
where ProductID not in
	(select distinct ProductID
	from ORDER_DETAILS)

rollback

--19

begin transaction
select * from CATEGORY
delete 
from CATEGORY
where CategoryID not in
	(select distinct CategoryID
	from PRODUCT)
	select * from CATEGORY
rollback

--20

begin transaction
select * from SHIPPER
delete 
from SHIPPER
where ShipperID not in
	(select distinct ShipVia
	from ORDERS)
	select * from SHIPPER
rollback

--21 
begin transaction
select * from WRITER
delete
from WRITER
where WriterId not in
	(select WriterId
	from EPISODE)
select * from WRITER
rollback

--22
create table DOCTORS_AWARDED(
DoctorName varchar(50)
, Age tinyint
, Season tinyint
, EpisodeNumber tinyint
, Title varchar(255)
, WriterName varchar(50)
)

insert into DOCTORS_AWARDED
select DoctorName, DATEDIFF(DAY, BirthDate,GETDATE())/365, Season, EpisodeNumber, Title, WriterName
from DOCTOR, EPISODE, WRITER
where doctor.DoctorId=EPISODE.DoctorId
and EPISODE.WriterId=WRITER.WriterId
and EpisodeId in
	(select EpisodeId
	from AWARD)

--23

create table MERCHANDISING_TOTALS(
Season tinyint
, EpisodeNumber tinyint
, Title varchar(255)
, TotalMoney money
)

insert into MERCHANDISING_TOTALS
select Season, EpisodeNumber, Title, sum(Price*SoldUnits)
from EPISODE, MERCHANDISING
where episode.EpisodeId=MERCHANDISING.EpisodeId
group by Season, EpisodeNumber, Title

--24
begin transaction
select * from MERCHANDISING
update MERCHANDISING
set Price= price*0.9
from MERCHANDISING, EPISODE
where MERCHANDISING.EpisodeId=EPISODE.EpisodeId
and SoldUnits<500
select * from MERCHANDISING
rollback