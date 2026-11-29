create table VEHICLE (
plate char (9) primary key not null
, type_vehicle varchar (9) not null
, price_day smallmoney
, check (Plate like('[A-Z]-[0-9][0-9][0-9][0-9]-[A-Z][A-Z]'))
, check (type_vehicle in ('Car' , 'Truck' , 'Motorbike'))
);

create table CUSTOMER (
passport varchar (9) primary key not null
, name varchar (50) not null
, age tinyint not null
, check (Passport like ('[A-Z][A-Z][A-Z][0-9][0-9][0-9][0-9][0-9][0-9]'))
, check (Age>=18)
);

create table RENTING (
plate char (9)  not null
, passport varchar (9)  not null
, primary key (plate,passport)
, numdays tinyint not null
, foreign key (plate) references VEHICLE (plate)
, foreign key (passport) references CUSTOMER (passport)
, check (Plate like('[A-Z]-[0-9][0-9][0-9][0-9]-[A-Z][A-Z]'))
, check (Passport like ('[A-Z][A-Z][A-Z][0-9][0-9][0-9][0-9][0-9][0-9]'))
)