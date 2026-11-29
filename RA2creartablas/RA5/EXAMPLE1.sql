create table employee (
idemployee smallint primary key
, name varchar(50) not null
, age tinyint not null
, address varchar(100) not null
, salary smallmoney not null
);

create table project (
idproject int primary key
, title varchar(70) not null
, date date not null
, amount money not null
, idemployee smallint not null 
, foreign key(idemployee) references employee(idemployee)
);