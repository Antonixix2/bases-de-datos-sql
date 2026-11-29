31.-
select NameSubject, HoursSubject
from SUBJECT
where LanguageSubject='E'

32.-
select TypeProgram, count (*) as TOTAL_PROGRAMS
from PROGRAM
group by TypeProgram

33.-
select City, COUNT(*) as Total_Students
from STUDENT
group by City

34.-
select NameDep, Name
from DEPARTMENT, TEACHER
where DEPARTMENT.DNIHead=TEACHER.DNI

35.-
select Name, Surname1, Surname2
from TEACHER, TEACHER_SUBJECT, SUBJECT
where TEACHER.DNI=TEACHER_SUBJECT.DNITeacher 
and TEACHER_SUBJECT.NumSubject=SUBJECT.NumSubject
and YearCourse='2019' and NameSubject='Bases de datos'

36.-
select DayAbsence, Excuse
from STUDENT, STUDENT_ABSENCE
where student.DNI=STUDENT_ABSENCE.DNIStudent
and NameStudent = 'Ángel' and Surname1 = 'Luque'
and YEAR(DayAbsence)='2019'

37.-
select NameSubject, AVG(Mark) as MARK_AVERAGE
from SUBJECT, STUDENT_SUBJECT
where STUDENT_SUBJECT.NumSubject=SUBJECT.NumSubject
and YearCourse='2019' 
group by NameSubject

38.-
select Name, Surname1, Surname2, NameDep
from TEACHER, DEPARTMENT
where TEACHER.NumDep=DEPARTMENT.NumDep
order by Surname1

39.-
select NameDep as Name_Department, count(*) as TOTAL_TEACHER
from DEPARTMENT, TEACHER
where DEPARTMENT.NumDep=TEACHER.NumDep
group by NameDep

40.-
select Name, Surname1, Surname2, Mark
from TEACHER
where mark is not null
order by Mark desc

41.-
select DayAbsence, NameSubject
from STUDENT, STUDENT_ABSENCE, SUBJECT
where STUDENT.DNI=STUDENT_ABSENCE.DNIStudent
and STUDENT_ABSENCE.numsubject=SUBJECT.NumSubject
and Excuse = 'N' and STUDENT.NameStudent='Pedro'
and Surname1='Marín'

42.-
select NameSubject, AVG(Mark) as AVERAGE_MARKS
from STUDENT_SUBJECT, SUBJECT, PROGRAM
where STUDENT_SUBJECT.NumSubject=SUBJECT.NumSubject
and SUBJECT.NumProgram=PROGRAM.NumProgram
and Acronim='DAW' and YearCourse='2019'
group by NameSubject

43.-
select NameStudent, Surname1, Surname2, YearCourse
from STUDENT, STUDENT_SUBJECT, SUBJECT, PROGRAM
where STUDENT.DNI=STUDENT_SUBJECT.DNIStudent
and STUDENT_SUBJECT.NumSubject=SUBJECT.NumSubject
and SUBJECT.NumProgram=PROGRAM.NumProgram
and City='Madrid' and Acronim='DAW'
group by NameStudent, Surname1, Surname2, YearCourse

44.-
select NameSubject
from SUBJECT, PROGRAM
where SUBJECT.NumProgram=PROGRAM.NumProgram
and PROGRAM.Name='Desarrollo de aplicaciones multiplataforma'

45.-
select NameStudent, Surname1, YearCourse, AVG(Mark) as AVERAGE_MARK
from STUDENT, STUDENT_SUBJECT
where STUDENT.DNI=STUDENT_SUBJECT.DNIStudent
and NameStudent='Pedro' and Surname1='Marín'
group by NameStudent, Surname1, YearCourse

46.-
select NameStudent, Surname1
from STUDENT, STUDENT_SUBJECT, SUBJECT
where STUDENT.DNI=STUDENT_SUBJECT.DNIStudent
and STUDENT_SUBJECT.NumSubject=SUBJECT.NumSubject
and NameSubject='Bases de datos'
and YearCourse='2020'
and Mark < 5

47.-
select Name, SUM(HoursSubject) as TOTAL_HOURS
from PROGRAM, SUBJECT
where program.NumProgram=SUBJECT.NumProgram
group by Name

48.-
select NameStudent, Surname1, Surname2, NameSubject
from STUDENT, STUDENT_SUBJECT, SUBJECT
where STUDENT.DNI=STUDENT_SUBJECT.DNIStudent
and STUDENT_SUBJECT.NumSubject=SUBJECT.NumSubject
and LanguageSubject='E'
and YearCourse='2019'

49.-
select Name, Surname1, NameSubject
from TEACHER, TEACHER_SUBJECT, SUBJECT
where TEACHER.DNI=TEACHER_SUBJECT.DNITeacher
and TEACHER_SUBJECT.NumSubject=SUBJECT.NumSubject
and YearCourse='2017'

50.-
select NameStudent, Surname1, YEAR(DayAbsence) as YEAR_COURSE, count(DayAbsence)as num_absences
from STUDENT, STUDENT_ABSENCE
where STUDENT.DNI=STUDENT_ABSENCE.DNIStudent
group by NameStudent, Surname1, YEAR(DayAbsence)
order by Surname1, YEAR_COURSE
