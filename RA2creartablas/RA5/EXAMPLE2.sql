create table COURSE (
	idcourse tinyint primary key
	, nameCourse varchar(50) not null
	, Levelcourse char(1) not null
	, check (Levelcourse>=1 and  Levelcourse<=5)
	--,check (Levelcourse in ('1', '2', '3', '4', '5')) 
);

create table STUDENT (
	idstudent smallint primary key
	, name varchar(60) not null
	, address varchar(100) not null
	, idcourse tinyint not null
	, foreign key(idcourse) references COURSE(idcourse)
);

insert into COURSE values
(1, 'Databases', 1);

insert into COURSE values
(2, 'Programing', 3),
(3, 'Web Design', 4);

select * from COURSE