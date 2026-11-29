--1

select superhero_name, full_name, concat(count (Id_Attribute), ' attributes') as Total
from SUPERHERO
join HERO_ATTRIBUTE on SUPERHERO.Id_Superhero = HERO_ATTRIBUTE.Id_Hero
group by Superhero_Name, Full_Name
having count(Id_attribute) > 10
union
select superhero_name, full_name, concat(count (Id_Power), ' powers') as Total
from SUPERHERO
join HERO_POWER on SUPERHERO.Id_Superhero = HERO_POWER.Id_Hero
group by Superhero_Name, Full_Name
having count(Id_Power) > 40

--2

select Superhero_name, Gender_name as Gender, concat(Weight_kg, ' kg') as Weight, Race_name as Race, concat(Height_cm, ' cm') as Height 
from SUPERHERO
join GENDER on SUPERHERO.Gender_Id = GENDER.IdGender
left join RACE on SUPERHERO.Race_Id = RACE.Id_Race
join COLOUR on SUPERHERO.Hair_colour_Id = COLOUR.IdColour
where gender_name = 'Female' and COLOUR.Colour_Name = 'Blond' and Weight_kg < 50

union

select Superhero_name, Gender_name as Gender, concat(Weight_kg, ' kg') as Weight, Race_name as Race, concat(Height_cm, ' cm') as Height 
from SUPERHERO
join GENDER on SUPERHERO.Gender_Id = GENDER.IdGender
left join RACE on SUPERHERO.Race_Id = RACE.Id_Race
join COLOUR on SUPERHERO.Eye_colour_Id = COLOUR.IdColour
where gender_name = 'Male' and COLOUR.Colour_Name = 'Blue' and Height_cm > 220

--3

select Id_Superhero, Superhero_Name, 'Height > 200cm' as criteria
from SUPERHERO
where Height_cm>200

union

select Id_Superhero, Superhero_Name, 'At least 3 powers' as criteria
from SUPERHERO
join HERO_POWER on SUPERHERO.Id_Superhero=HERO_POWER.Id_Hero 
group by Id_Superhero, Superhero_Name
having count(Id_Power)>=3