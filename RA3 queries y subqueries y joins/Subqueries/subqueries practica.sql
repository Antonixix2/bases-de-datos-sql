select CompanyName
from Customers
where City=(
	select City
	from Customers
	where CompanyName='Consolidated Holdings')

select ProductName
from Products
where CategoryID=
	(select CategoryID
	from Products
	where ProductName='Aniseed Syrup')
and ProductName!='Aniseed Syrup'

select distinct CompanyName
from Products, Suppliers
where Suppliers.SupplierID=Products.SupplierID
and CategoryID in
	(select distinct CategoryID
	from Suppliers, Products
	where Suppliers.SupplierID=Products.SupplierID
	and CompanyName='Exotic Liquids')
and CompanyName!='Exotic Liquids'