--225
select CONCAT(au_fname, ' ', au_lname)as Author, city
from authors
where city=(
	select city
	from publishers
	where pub_name='Algodata Infosystems')
--226

--232 falta acabar
select stores.stor_id, stor_name
from stores, sales
where stores.stor_id=sales.stor_id
and year(ord_date)='1993'
and 50<
	(select SUM(qty)
	from stores, sales
	where stores.stor_id=sales.stor_id
	and YEAR(ord_date)='1993')
group by stores.stor_id, stor_name

--236
