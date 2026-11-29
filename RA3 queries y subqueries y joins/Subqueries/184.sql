--184
select product.Range
from product
where Code_product not in
	(select product.Code_product
	from product, order_detail, orders
	where product.Code_product=order_detail.Code_product
	and order_detail.Code_order=orders.Code_order
	and YEAR(Order_date)=2009)
group by product.Range

--185
select Code_office, City, Country
from office
where code_office not in
	(select distinct Code_office
	from product, order_detail, orders, client, employee
	where product.Code_product=order_detail.Code_product
		and order_detail.Code_order=orders.Code_order
		and orders.Code_client=client.Code_client
		and client.Code_employee_sales=employee.Code_employee
		and product.Range='Frutales')

--186
select top 1 Name_client
from client
order by Credit_limit desc

select Name_client
from client
where Credit_limit=
	(select MAX(Credit_limit)
	from client)

--187
select Name
from product
where Price=
	(select max(Price)
	from product)

--188
select Name
from product
where Quantity_stock=
	(select MIN(Quantity_stock)
	from product)

--189
select Name_client
from client
where client.Code_client not in
	(select Cod_client
	from payment)
	and Code_client in
	(select Code_client
	from orders)

--190
