--1
create table DISTRIBUTED_STADISTICS(
TypeResource varchar(40) not null
, TotalDstributed decimal(6,2) not null
, TypeQty varchar(5) not null);

insert into DISTRIBUTED_STADISTICS
select NameRes, SUM(Quantity), DISTRIBUTION.TypeQty
from RESOURCES, DISTRIBUTION
where RESOURCES.IdRes=DISTRIBUTION.IdRes
group by NameRes, DISTRIBUTION.TypeQty

--2
create table BENEFICIARY_STADISTICS(
NameBeneficiary varchar(50) not null
, Age tinyint not null
, TypeResource varchar(40) not null
, TotalRes smallint not null
, TypeQty varchar(5) not null
)

insert into BENEFICIARY_STADISTICS
select NameBene, DATEDIFF(DAY, DateOfBirth, GETDATE())/365, TypeRes, SUM(Quantity), DISTRIBUTION.TypeQty
from BENEFICIARY, DISTRIBUTION, RESOURCES
where BENEFICIARY.IdBene=DISTRIBUTION.IdBene
and DISTRIBUTION.IdRes=RESOURCES.IdRes
and DATEDIFF(DAY, DateOfBirth, GETDATE())/365>60
group by NameBene, DateOfBirth, TypeRes, DISTRIBUTION.TypeQty

--3

create table DONOR_STADISTICS(
DonorId int not null
, NameDonor varchar(100) not null
, TotalAmount money not null
, AvgAmount money not null);

insert into DONOR_STADISTICS
select DONOR.DonorID, NameDonor, SUM(Amount), AVG(Amount)
from DONOR, DONATION
where DONOR.DonorID=DONATION.DonorID
group by DONOR.DonorID, NameDonor

--4
create table SUMMARY_PROJECT(
Disaster varchar(30) not null
, NameProject varchar(100) not null
, TotalHours decimal(5,1) not null
, TotalVolunteer tinyint not null);

insert into SUMMARY_PROJECT
select concat(TypeDisaster, '-', LocationDis), NameProject, sum(HoursWork), count(NumVol)
from DISASTER, RELIEF_PROJECT, VOLUNTEER_HOURS
where DISASTER.IdDisaster=RELIEF_PROJECT.IdDisaster
and RELIEF_PROJECT.IdProject=VOLUNTEER_HOURS.IdProject
group by TypeDisaster, LocationDis, NameProject

--5
create table VOLUNTEERS_INCENTIVE(
NameVol varchar(50)
, TotalHours decimal(5,1)
, Incentive smallmoney
)

insert into VOLUNTEERS_INCENTIVE
select NameVol, SUM(HoursWork), 
case
	when SUM(HoursWork)>=90 then 100
	when SUM(HoursWork)>=60 then 70
	when SUM(HoursWork)>=10 then 30
	else 0
end
from VOLUNTEER, VOLUNTEER_HOURS
where VOLUNTEER.NumVol=VOLUNTEER_HOURS.NumVol
group by NameVol

--6

create table DONATIONS_EXPENSES(
NameCenter varchar(100)
, TotalDonations money
, TotalExpenses money);

select NameCenter, sum(Amount), 
	(select sum (Quantity*UnitPrice-Quantity*Discount/100)
	from ORDERS, ORDERS_DETAILS
	where ORDERS_DETAILS.IdOrder=ORDERS.IdOrder
	and ORDERS.CenterId=R1.CenterId
	)
from DONATION, RELIEF_CENTER as R1
where donation.CenterId=R1.CenterId
group by NameCenter

select * from ORDERS_DETAILS