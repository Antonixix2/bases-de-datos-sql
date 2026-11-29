use pet_adoption_center


create table ADOPTER(
DNI char (11) primary key
,NameAdopter varchar (70)not null
,Phone varchar(9)not null
,Email varchar (100)not null
,check (DNI like ('[0-9][0-9].[0-9][0-9][0-9].[0-9][0-9][0-9][A-Z]'))
,check (Phone like ('[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'))
,check (Email like ('_%@_%._%'))
)


create table PET(
IdPet smallint identity primary key
,NamePet varchar(20) not null
,Species varchar (6) not null
,Age tinyint not null
,DateAdopt date 
,DNI char (11)
,foreign key (DNI) references ADOPTER (DNI)
,check (DNI like ('[0-9][0-9].[0-9][0-9][0-9].[0-9][0-9][0-9][A-Z]'))
,check (Species in ('Cat', 'Dog', 'Rabbit'))
,check (Age>=1 and Age<=20)
,foreign key (DNI) references ADOPTER (DNI)
)
