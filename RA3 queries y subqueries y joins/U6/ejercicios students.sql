-- 1 Write a SQL query to display all the information of the students ordered by Surname1 alphabetically.
select *
from table_student
order by Surname1

-- 2 Write a SQL query to display all the information of the students whose name starts with A
select *
from table_student
where name like 'A%'

-- 3 Write a SQL query to display all the information of the students who live in San Vicente
select *
from table_student
where City = 'San Vicente'

-- 4 Write a SQL query to display all the information of students who live in Alicante and the students who live in Elche.
select *
from table_student
where City = 'Alicante' or City = 'Elche'

-- 5 Write a SQL query to display all the information of the students whose one of their surnames is González
select *
from table_student
where Surname1 = 'González' or Surname2 = 'González'

-- 6 Write a SQL query to find the students who were born before 31/12/1980. Return DNI, Name, Surname1 and Surname2.
select DNI, Name, Surname1, Surname2
from table_student
where DateOfBirth < '31/12/1980'

-- 7 Write a SQL query to find the students whose name is composed by four letters. Return Name and Surname1
select Name, Surname1
from table_student
where len(name) <= 4

-- 8 Write a SQL query to find the students whose DNI finishes by R. Return DNI, Name, Surname1 and Phone number.
select DNI, Name, Surname1, Phone
from table_student
where DNI like '%%.%%%.%%%R'

-- 9 Write a SQL query to find the students whose name are neither Pepe nor Antonio. Return Name, Surname1 and Phone number.
select Name, Surname1, Phone
from table_student
where name not in ('Pepe', 'Antonio')

-- 10 Write a SQL query to find the students who were born in 1974, 1975, 1976, 1977 y 1978. Return Name, Surname1, Surname2 and City.
select Name, Surname1, Surname2, City
from table_student
where DateOfBirth between '1974-01-01' and '1978-12-31'

-- 11 Write a SQL query to find the students who live in Elche and their phone starts with 66. Return Name, Surname1, City and Phone number
select Name, Surname1, City, Phone
from table_student
where City = 'Elche' and Phone like '66%'

-- 12 Write a SQL query to display the total number of students. 
select count(Name) as TotalStudents
from table_student
 
-- 13 Write a SQL query to display the number of students whose name is José. 
select name, count(*) as Joses
from table_student
where name = 'José'
group by name

-- 14 Write a SQL query to display the number of students per city.
select City, count(*) as TotalPerCity
from table_student
group by City
order by TotalPerCity desc

-- 15 Write a SQL query to display the current date and time. The name of the column will be TODAY.

select GETDATE() as TODAY

-- 16 Write a SQL query to display the current time. The name of the columns will be HOUR and MINUTES

select datepart(hour, getdate()) as HOUR, datepart(minute, getdate()) as MINUTE

-- 17 Write a SQL query to display the current year. The name of the column will be THIS_YEAR

select year(getdate()) as YEAR

-- 18 Write a SQL query to display the number of days between today and 01/01/2021

select datediff(day, '2021-01-01', getdate()) as days_diff

-- 19 Write a SQL query to display the number of days the students have lived. The name of the column will be DAYLIFE.

select name, datediff(day, DateOfBirth, getdate()) as DiasVIvo
from table_student


-- 20 Write a SQL query to calculate the Age of the students (you need divide the days they lived by 365.25 and round the result). Return Surname1, DateOfBirth and Age. 

select name, (datediff(day, DateOfBirth, getdate())/365.25) as Age
from table_student

-- 21 Write a SQL query to display Name, Surname1 and Surname2 of all the students in one column. The name of the column will be STUDENTS_FULL_NAME

select concat(name, ' ', surname1, ' ', surname2) as FullName
from table_student

-- 22 Write a SQL query to display Surname1, Surname2 and Name of all the students in one column. The name of the column will be STUDENTS_FULL_NAME

select concat(surname1, ' ', surname2, ',', name) as FullName
from table_student

-- 23 Write a SQL query to display Name, Surname1 in one column and City in capital letters.

select concat(name, ' ', surname1) as Student,UPPER (City) as City
from table_student

24.-

insert into table_student values
('43.452.125P', 'Filadelfo', 'Marco', 'Polo', 'C/San Lucas, 5', 'Alcantarilla', '677451289', '07/01/1996', 'Murcia'),
('63.259.222Y', 'Antonia', 'García', 'Pérez', 'C/ Virgen de las Nieves, 8', 'Abanilla', '666895522', '08/12/1998', 'Murcia')

25.-

alter table table_student
add prueba varchar(60) null

26.-

UPDATE table_student
SET prueba = 'funciona'
WHERE Province = 'C.Valenciana';

27.-

UPDATE table_student
SET Address = 'C/Mayor, 777'
WHERE Address = 'C/Mayor, 6';

28.-

UPDATE table_student
SET Name = 'Pepe'
WHERE Name = 'José';

29.-

 table_student
SET prueba = 'Murcia'
WHERE City = 'Abanilla' or City = 'Alcantarilla'

30.-

select Province, COUNT(DNI) as Total_province
from table_student
group by Province

