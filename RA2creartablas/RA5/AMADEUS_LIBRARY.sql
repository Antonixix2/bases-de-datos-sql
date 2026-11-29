create table COUNTRY(
	idcountry char(3) primary key
	,namecountry varchar(30) not null
);

create table PUBLISHER (
	idpublisher smallint identity primary key
	, namepublisher varchar(50) not null
	, idcountry char(3) not null
	, foreign key(idcountry) references COUNTRY (idcountry)
);

insert into COUNTRY values
(711, 'Ireland'),
(722, 'France'),
(724, 'Spain'),
(733, 'Portugal')
;

select * from COUNTRY

insert into PUBLISHER values
('Anaya', 724),
('RBA', 724),
('Urano', 724),
('Dedalus Press', 711),
('Mercier Press',711),
('Editorial Chiado',733),
('Editorial Fayard',722),
('Doki-Doki',722)
;

select * from PUBLISHER

select * 
from PUBLISHER
where idcountry='724'

create table MEMBER (
	DNI char(11) primary key
	, NameMember varchar(30) not null
	, Surname1 varchar(30) not null
	, Surname2 varchar(30) not null
	, Phone char(9) not null
	, DateOfBirth date not null
	, EntryDate date not null
	, check (DNI like('[0-9][0-9].[0-9][0-9][0-9].[0-9][0-9][0-9][A-Z]'))
	, check (Phone like('[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'))
	, check (EntryDate>'01/09/2005')
);

select * from MEMBER

insert into MEMBER values
('21.459.236L', 'Mateo', 'Flores', 'Medina', '654789364', '1982-09-12', '2012-11-11')
, ('21.489.123P', 'Maria', 'Romero', 'Pérez', '606254578', '1978-06-23', '2010-09-01') 
, ('22.895.663L', 'Victoria', 'Femández', 'López', '666784578', '1978-05-21', '2015-09-01') 
, ('25.123.562J', 'Luisa', 'Rosa', 'Hurtado', '654787878', '1979-06-05', '2010-02-11') 
, ('25.125.987H', 'Antonio', 'Pérez', 'Medina', '601253636', '1990-01-15', '2013-08-01') 

select * from MEMBER