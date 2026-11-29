select EMPLOYEE.Name, EMPLOYEE.Surnames, COUNT(IdLine) as TotalAppointments
from EMPLOYEE, DOCTOR, LINE_HISTORY 
where EMPLOYEE.LicenseNumber=DOCTOR.LicenseNumber
and DOCTOR.LicenseNumber=LINE_HISTORY.LicenseNumber
group by EMPLOYEE.Name, EMPLOYEE.Surnames

select EMPLOYEE.Name, EMPLOYEE.Surnames, COUNT(IdLine) as TotalAppointments 
from EMPLOYEE
join DOCTOR on EMPLOYEE.LicenseNumber=DOCTOR.LicenseNumber
join LINE_HISTORY on doctor.LicenseNumber=LINE_HISTORY.LicenseNumber
group by EMPLOYEE.Name, EMPLOYEE.Surnames

select PATIENT.SIP, Name, Surnames, BloodType
from PATIENT, HISTORY
where patient.SIP=HISTORY.SIP
and (Province = 'Madrid' or Province='Alicante')
and Allergies='SULFAMIDAS'
and IdHistory not in 
	(select IdHistory
	from LINE_HISTORY)
order by Allergies

select TypeTest, EstimatedCost
from TEST
where EstimatedCost > 
	(select AVG(EstimatedCost)
	from TEST)

select IdHistory, Name, Surnames, DATEDIFF(DAY, DateBirth, GETDATE())/365 as AGE
from PATIENT, HISTORY
where patient.SIP=HISTORY.SIP
and City Like '%ALICANTE%'
and Gender='H'
and DATEDIFF(DAY, DateBirth, GETDATE())/365 > 60
and IdHistory not in 
	(select IdHistory
	from LINE_HISTORY)

select PATIENT.SIP, Name, Surnames, DATEDIFF(DAY, DateBirth, GETDATE())/365 as AGE
from PATIENT, HISTORY
where patient.SIP=HISTORY.SIP
and DATEDIFF(DAY, DateBirth, GETDATE())/365 >= 20
and DATEDIFF(DAY, DateBirth, GETDATE())/365 <= 25
and Vaccines=(
	select Vaccines
	from PATIENT, HISTORY
	where patient.SIP=HISTORY.SIP
	and (Name='VICTORIA' and Surnames='RUIZ RAMIREZ'))
and Province=(
	select Province
	from PATIENT, HISTORY
	where patient.SIP=HISTORY.SIP
	and (Name='VICTORIA' and Surnames='RUIZ RAMIREZ'))
and Allergies=(
	select Allergies
	from PATIENT, HISTORY
	where patient.SIP=HISTORY.SIP
	and (Name='VICTORIA' and Surnames='RUIZ RAMIREZ'))
order by DATEDIFF(DAY, DateBirth, GETDATE())/365

select Name, Surnames, E1.IdArea, Type, COUNT(SHIFT.IdShift) as Totalshifts
from employee as E1, NURSE, AREA, DESIGNATED, SHIFT
where E1.LicenseNumber=NURSE.LicenseNumber
and E1.IdArea=AREA.IdArea
and E1.LicenseNumber=DESIGNATED.LicenseNumber
and DESIGNATED.IdShift=SHIFT.IdShift
group by Name, Surnames, E1.IdArea, Type
having COUNT(SHIFT.IdShift)>=all
	(select count(*)
	from DESIGNATED, EMPLOYEE as E2
	where DESIGNATED.LicenseNumber=E2.LicenseNumber
	and E1.IdArea=E2.IdArea
	group by E2.LicenseNumber)
order by type