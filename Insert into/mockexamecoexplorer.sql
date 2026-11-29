create table LOG_YEAR_ACCOMMODATION_RATING(
YearBooking char(4)
, NameAccom varchar(50)
, AvgRating decimal(2,1)
)

insert into LOG_YEAR_ACCOMMODATION_RATING
select YEAR(DateBooking), NameAccom, AVG(Rating)
from BOOKING, ACCOMMODATION, REVIEW_ACC
where BOOKING.AccommodationID=ACCOMMODATION.AccommodationID
and BOOKING.BookingID=REVIEW_ACC.BookingID
and year(DateBooking)=2024
group by year(DateBooking), NameAccom

--2

create table LOG_YEAR_TOUR_RATING(
YearBooking char(4)
, NameTour varchar(50)
, AvgRating decimal(2,1)
)

insert into LOG_YEAR_TOUR_RATING
select YEAR(DateBooking), NameTour, avg(Rating)
from BOOKING, TOUR, REVIEW_TOUR
where TOUR.TourID=REVIEW_TOUR.TourID
and BOOKING.BookingID=REVIEW_TOUR.BookingID
and YEAR(DateBooking)=2024
group by year(DateBooking), NameTour

--3

begin transaction
select * from ACCOMMODATION
UPDATE ACCOMMODATION
SET PricePerNight = PricePerNight * 1.10
WHERE AccommodationID IN (
    SELECT TOP 3 AccommodationID
    FROM BOOKING
    where AccommodationID is not null
    and year(DateBooking)=2024
    GROUP BY AccommodationID
    ORDER BY COUNT(BookingID) DESC
);
select * from ACCOMMODATION
ROLLBACK;

--4
begin transaction
select * from ACCOMMODATION
UPDATE ACCOMMODATION
SET PricePerNight = PricePerNight * 0.85
WHERE AccommodationID IN (
    SELECT TOP 3 AccommodationID
    FROM BOOKING
    where AccommodationID is not null
    and year(DateBooking)=2024
    GROUP BY AccommodationID
    ORDER BY COUNT(BookingID) asc
);
select * from ACCOMMODATION
ROLLBACK;

--5
begin transaction

update TOUR
set Season1=0, Season2=0, Season3=0, Season4=0
where TourID in
    (select top 1 TourID, COUNT(BookingID)
from TOUR, BOOKING
where (TOUR.TourID=BOOKING.TourID1 or TOUR.TourID=BOOKING.TourID2)
and YEAR(DateBooking)=2024
group by TourID
order by COUNT(BOOKING.BookingID) asc)

rollback

--6
begin transaction

update GUIDE
set HourlyRate=HourlyRate*1.12
where GuideID in 
    (select GuideID
    from TOUR, REVIEW_TOUR
    where TOUR.TourID=REVIEW_TOUR.TourID
    group by guideid
    having AVG(Rating)>3
    )

rollback

--7 falta el primer delete
begin transaction
select * from CUSTOMER
delete 
from BOOKING
where CustomerID in

delete 
from CUSTOMER
where CustomerID not in 
    (select distinct CustomerID
    from BOOKING)


rollback
select * from CUSTOMER

--8 falta acabar

begin transaction

declare @customerid int 
set @customerid = (select CustomerId from CUSTOMER where CUSTOMER.NameCustomer='Pepe Juan')

declare @accomodationid int

if (@customerid) is null

rollback
