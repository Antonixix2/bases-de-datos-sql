1.-
select inventory.NumItem, NameItem, Stock
from inventory, item, itemSupplier
where inventory.NumItem=item.NumItem
and item.NumItem=itemSupplier.NumItem
and stock<30 and price<240
group by inventory.NumItem, NameItem, Stock
having count(NumSalesman)>=3

2.-
select NameItem, sum(OrderQty) as Total_Ordered
from item, orderDetails, orders
where item.NumItem=orderDetails.NumItem
and orderDetails.NumOrder=orders.NumOrder
and YEAR(DateOrder)='2024' and (MONTH(DateOrder)='10' or MONTH(DateOrder)='11')
group by NameItem
having sum(OrderQty)>=100

3.-
