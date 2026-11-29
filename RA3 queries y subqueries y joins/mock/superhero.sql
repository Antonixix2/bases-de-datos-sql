-- 1. Write a SQL query to display the superheroes who have more than 10 attributes or have more than 40 superpowers. 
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

-- 2. Write a SQL query to display the superheroes who are females with blond hair and their weight is lower than 50 kg or the superheroes who are males with blue eyes and are taller than 220 cm. Include the superheroes who do not have a race.

select Superhero_name, Gender_name as Gender, Weight_kg as Weight, Race_name as Race, Height_cm as Height 
from SUPERHERO
join GENDER on SUPERHERO.Gender_Id = GENDER.IdGender
left join RACE on SUPERHERO.Race_Id = RACE.Id_Race
join COLOUR on SUPERHERO.Hair_colour_Id = COLOUR.IdColour
where gender_name = 'Female' and COLOUR.Colour_Name = 'Blond' and Weight_kg < 50
union
select Superhero_name, Gender_name as Gender, Weight_kg as Weight, Race_name as Race, Height_cm as Height 
from SUPERHERO
join GENDER on SUPERHERO.Gender_Id = GENDER.IdGender
left join RACE on SUPERHERO.Race_Id = RACE.Id_Race
join COLOUR on SUPERHERO.Eye_colour_Id = COLOUR.IdColour
where gender_name = 'Male' and COLOUR.Colour_Name = 'Blue' and Height_cm > 220

-- 3. Write a SQL query to display the attributes and the total heroes who have a value attribute higher than 95.

select Attribute_name, count(Id_Hero) as Total_Heroes
from SUPERHERO
join HERO_ATTRIBUTE on SUPERHERO.Id_Superhero = HERO_ATTRIBUTE.Id_Hero
join ATTRIBUTE on HERO_ATTRIBUTE.Id_Attribute = ATTRIBUTE.IdAttribute
where Attribute_Value > 95
group by Attribute_Name

-- 4. Write a SQL query to display name, eye colour, hair colour and skin colour of the superheroes who have superpowers. The ones whose do not have a specific colour for eye, hair or skin will not be displayed. Sort the result set in alphabetical order by eye colour, then hair colour and skin colour.

select Superhero_Name, ce.Colour_Name as Eye_Colour, ch.Colour_Name as Hair_Colour,cs.Colour_Name as Skin_Colour
from SUPERHERO
join COLOUR ce on SUPERHERO.Eye_colour_Id = ce.IdColour
join COLOUR cs on SUPERHERO.Skin_colour_Id = cs.IdColour
join COLOUR ch on SUPERHERO.Hair_colour_Id = ch.IdColour

-- 5. Write a SQL query to display the superpower names and the total heroes whose alignment is Good, are Human and they are males. Sort the result set in alphabetical order by power.

select power_name, count(id_superhero) as Total_heroes
from SUPERHERO
join HERO_POWER on HERO_POWER.Id_Hero = SUPERHERO.Id_Superhero
join SUPERPOWER on HERO_POWER.Id_Power = SUPERPOWER.Id_Power
join ALIGNMENT on ALIGNMENT.IdAlignment = SUPERHERO.Alignment_Id
join RACE on RACE.Id_Race = SUPERHERO.Race_Id
join GENDER on GENDER.IdGender = SUPERHERO.Gender_Id
where Alignment_Name = 'Good' and Gender_Name = 'Male' and Race_Name = 'Human'
group by Power_Name

-- 6. Write a SQL query to display the superheroes whose height is smaller than 150 cm and they have blue eyes. Include the heroes who do not have a race. 

select Superhero_name, full_name, race_name, height_cm, alignment_name, Colour_name as 'Eye Colour'
from SUPERHERO
left join RACE on RACE.Id_Race = SUPERHERO.Race_Id
join ALIGNMENT on ALIGNMENT.IdAlignment = SUPERHERO.Alignment_Id
join COLOUR on SUPERHERO.Eye_colour_Id = COLOUR.IdColour
where Height_cm < 150 and Colour_Name = 'Blue'

-- 7. Write a SQL query to display name, eye colour, hair colour and skin colour of the superheroes who have superpowers. The ones whose do not have a specific colour for hair will be displayed as well. Sort the result set in alphabetical order by eye colour, then hair colour and skin colour.

select Superhero_Name, ce.Colour_Name as Eye_Colour, ch.Colour_Name as Hair_Colour,cs.Colour_Name as Skin_Colour
from SUPERHERO
join COLOUR ce on SUPERHERO.Eye_colour_Id = ce.IdColour
join COLOUR cs on SUPERHERO.Skin_colour_Id = cs.IdColour
left join COLOUR ch on SUPERHERO.Hair_colour_Id = ch.IdColour
order by Eye_Colour, Hair_Colour, Skin_Colour 

-- 8. Write a SQL query to display all the superheroes who are females and cyborgs including those without any publisher. Sort the result set in alphabetical order by the name of the publisher.

select Superhero_name, Full_name, Gender_name, Publisher_name, Race_name
from SUPERHERO
join GENDER on GENDER.IdGender = SUPERHERO.Gender_Id
left join PUBLISHER on PUBLISHER.Id_Publisher = SUPERHERO.Publisher_Id
join RACE on RACE.Id_Race = SUPERHERO.Race_Id
where Race_name = 'Cyborg' and Gender_name = 'Female'

-- 9. Write a SQL query to display all the superheroes who are taller than 3 meters (300 cm), and more than 5 attributes including those that do not have skin colour. Sort the result set in descending order by height.

select distinct Superhero_name, Gender_name, Colour_name as Skin_Colour, Height_cm
from SUPERHERO
join GENDER on GENDER.IdGender = SUPERHERO.Gender_Id
join RACE on RACE.Id_Race = SUPERHERO.Race_Id
join HERO_ATTRIBUTE on SUPERHERO.Id_Superhero = HERO_ATTRIBUTE.Id_Hero
join ATTRIBUTE on HERO_ATTRIBUTE.Id_Attribute = ATTRIBUTE.IdAttribute
left join COLOUR on SUPERHERO.Skin_colour_Id = COLOUR.IdColour
where Height_cm > 300 
group by Superhero_Name, Gender_Name, Colour_Name, Height_cm
having count(IdAttribute) > 5
order by Height_cm desc

-- Write a SQL query to display all the superheroes whose are males, their publisher is Marvel Comics, and their alignment is Neutral. Include the superheroes who do not have any attribute.

select distinct Superhero_name, Attribute_Name
from SUPERHERO
join GENDER on GENDER.IdGender = SUPERHERO.Gender_Id
join HERO_ATTRIBUTE on SUPERHERO.Id_Superhero = HERO_ATTRIBUTE.Id_Hero
left join ATTRIBUTE on HERO_ATTRIBUTE.Id_Attribute = ATTRIBUTE.IdAttribute
join PUBLISHER on SUPERHERO.Publisher_Id = PUBLISHER.Id_Publisher
join ALIGNMENT on SUPERHERO.Alignment_Id = ALIGNMENT.IdAlignment
where Gender_Name = 'male' and Publisher_Name = 'Marvel Comics' and Alignment_Name = 'Neutral'
group by Superhero_name, Attribute_Name