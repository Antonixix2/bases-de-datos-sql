--270
select Physician.Name as Physician, Patient.Name as patient, Medication.Name as Medication
from Physician
join Patient on Physician.PhysicianID=Patient.PCP
join Appointment on Patient.PatientSSN=Appointment.PatientSSN
join Prescribes on Appointment.AppointmentID=Prescribes.AppointmentID
join Medication on Prescribes.CodeMed=Medication.CodeMed

--271 para hacer

--272
select Name, COUNT(AppointmentID) as Total_appointments
from Physician
left join Appointment on Physician.PhysicianID=Appointment.PhysicianID
group by Name

--273 acabar
select Physician.Name
from Physician
join Undergoes on Physician.PhysicianID=Undergoes.PhysicianID
join Stay on Undergoes.StayID=Stay.StayID
join Patient on 

--274 para acabar
select Physician.Name as Physician, Procedures.Name as Procedurea, date
from Physician
left join Undergoes on Physician.PhysicianID=Undergoes.PhysicianID
join Procedures on Undergoes.CodeProcedure=Procedures.CodeProcedure