-- 1. Display the books that were published by the same publisher, in the same language, and whose price is lower than the prices at which the book Interesting Times: The Play was sold. Sort the result set in alphabetical order by title

select title, publisher_name
from PUBLISHER, BOOK, ORDER_DETAILS
where PUBLISHER.Publisher_id = BOOK.Publisher_id 
and BOOK.Book_id = order_details.Book_id
and price < all
	(select top 1 Price
	from PUBLISHER, BOOK, ORDER_DETAILS
	where PUBLISHER.Publisher_id = BOOK.Publisher_id 
	and BOOK.Book_id = order_details.Book_id
	and Title = 'Interesting Times: The Play')
and Language_id =
	(select top 1 Language_id
	from PUBLISHER, BOOK, ORDER_DETAILS
	where PUBLISHER.Publisher_id = BOOK.Publisher_id 
	and BOOK.Book_id = order_details.Book_id
	and Title = 'Interesting Times: The Play')
and Publisher_name =
	(select top 1 Publisher_name
	from PUBLISHER, BOOK, ORDER_DETAILS
	where PUBLISHER.Publisher_id = BOOK.Publisher_id 
	and BOOK.Book_id = order_details.Book_id
	and Title = 'Interesting Times: The Play')
order by Title asc

-- 2. Display the customers who currently live in the same city where Fletch Canfield currently lives (Flech lived in another city in the past). Exclude Flech Canfield

select first_name, last_name, email
from CUSTOMER
join CUST_ADD_STATUS on CUST_ADD_STATUS.Customer_id = CUSTOMER.Customer_id
join CUST_ADDRESS on CUST_ADD_STATUS.Address_id = CUST_ADDRESS.Address_id
join ADDRESS_STATUS on CUST_ADD_STATUS.Status_id = ADDRESS_STATUS.Status_id
where city = 
	(select city
	from CUSTOMER
	join CUST_ADD_STATUS on CUST_ADD_STATUS.Customer_id = CUSTOMER.Customer_id
	join CUST_ADDRESS on CUST_ADD_STATUS.Address_id = CUST_ADDRESS.Address_id	
	join ADDRESS_STATUS on CUST_ADD_STATUS.Status_id = ADDRESS_STATUS.Status_id
	where first_name = 'Fletch' and Address_status = 'Active')
	and not (customer.first_name='Fletch' and customer.last_name='Canfield')
	and Address_status = 'Active'

-- 3. A loyalty voucher of 5Ç is to be awarded for each order placed during 2023 to customers who, in 2022, placed 10 or more orders, with each order exceeding 100Ç. Sort the result-set by total voucher descending



-- 4. Display the authors who published their books with the publisher Verso and have not sold any books in 2022 or 2023. Sort the result-set in alphabetical order by author

select author_name, count(*) as total_books
from AUTHOR
join BOOK_AUTHOR on BOOK_AUTHOR.Author_id = AUTHOR.Author_id
join BOOK on BOOK_AUTHOR.Book_id = BOOK.Book_id
join PUBLISHER on PUBLISHER.Publisher_id = BOOK.Publisher_id
where PUBLISHER.Publisher_name = 'verso'
and BOOK.Book_id not in 
(select book_id
from ORDER_DETAILS
join ORDERS on ORDERS.Order_id = ORDER_DETAILS.Order_id
where year(Order_date) between 2022 and 2023)
group by Author_name

-- 5.



-- 6. Display the authors whose books have been published by the same publishers and in the same language as the books published by Bill Clinton. Exclude Bill Clinton.  Sort the result set in alphabetical order by author name

select author_name as AUTHOR, A.title as TITLE, publisher_name as PUBLISHER
from author, book_author, book as A, publisher
where A.book_id=book_author.book_id and
author.author_id=book_author.author_id and
publisher.publisher_id=A.publisher_id and
A.publisher_id in
       (select distinct publisher_id
       from book_author, author, book as B
       where B.book_id=book_author.book_id and
       author.author_id=book_author.author_id and
       author.author_name='Bill Clinton' and
       B.language_id =A.language_id)
and author_name!='Bill Clinton'
order by author_name

-- 7. Display the authors that sold more books in 2021 than anybody else in 2020. Sort the result-set by total_books in descending order

select author_name, count(ORDER_DETAILS.order_id) as total_books
from AUTHOR
join BOOK_AUTHOR on AUTHOR.Author_id = BOOK_AUTHOR.Author_id
join BOOK on BOOK_AUTHOR.Book_id = BOOK.Book_id
join ORDER_DETAILS on ORDER_DETAILS.Book_id = BOOK.Book_id
join ORDERS on ORDER_DETAILS.Order_id = ORDERS.Order_id
where year(Order_date) = 2021
group by Author_name
having count(ORDER_DETAILS.order_id) > (select top 1 count(ORDER_DETAILS.order_id) as total_books
from AUTHOR
join BOOK_AUTHOR on AUTHOR.Author_id = BOOK_AUTHOR.Author_id
join BOOK on BOOK_AUTHOR.Book_id = BOOK.Book_id
join ORDER_DETAILS on ORDER_DETAILS.Book_id = BOOK.Book_id
join ORDERS on ORDER_DETAILS.Order_id = ORDERS.Order_id
where year(Order_date) = 2020
group by Author_name
order by total_books desc)
order by total_books desc

-- 8. Display the books that were published by the same publisher that published Monster. Sort the result-set by year in descending order, and for books published in the same year, alphabetically by title. Exclude Monster

select title, num_pages, year(publication_date) as Year_publication, language_name
from book,book_language
where book.language_id=book_language.language_id and
publisher_id=
       (select publisher_id
       from book
       where title='Monster')
and title<>'Monster'
order by year(publication_date) desc, title asc

-- 9. Display the publisher whose average price is higher than the average price of all publishers

select publisher_name, concat(cast(avg(price) as decimal(5,2)), ' Ç') as Average_price
from publisher, book, ORDER_DETAILS
where publisher.publisher_id=book.publisher_id and
book.book_id=ORDER_DETAILS.book_id
group by publisher_name
having avg(price)>=all
       (select avg(price)
       from  ORDER_DETAILS, book
       where book.book_id=ORDER_DETAILS.book_id
       group by publisher_id)