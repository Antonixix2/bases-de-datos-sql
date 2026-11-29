use gym_membership

create table MEMBER (
IdMember smallint identity primary key
,NameMember varchar(60) not null
,TypeMember varchar (7) not null
,DateOfBird date not null 
,check (TypeMember in ('Basic', 'Premium', 'VIP'))
)

create table CLASS (
IdClass tinyint identity primary key
,ClassName varchar (10) not null
,MaxCapacity tinyint not null
,DayClass varchar (9) not null
,TimeClass time not null
,check (ClassName in ('Zumba', 'Spinning', 'Cardio box', 'Body pump', 'GAP'))
,check (MaxCapacity <=15)
,check (DayClass in ('Monday', 'Wednesday', 'Friday'))
) 

create table MEMBER_CLASS (
IdMember smallint not null
,IdClass tinyint not null
,DateClass date not null
,primary key (IdMember, IdClass, DateClass)
,foreign key (IdMember) references MEMBER (IdMember)
,foreign key (IdClass) references CLASS (IdClass)
)

