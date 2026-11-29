51.-
select name, surname1, surname2, date_birth, DATEDIFF(DAY, date_birth, GETDATE())/365 as Age
from MEMBER
where type='alumno' and DATEDIFF(DAY, date_birth, GETDATE())/365<22

52.-
select city, COUNT(id_member) as Number_teachers
from MEMBER
where type='profesor'
group by city

53.-
select name_degree, COUNT(id_subject) as Total_Subjects
from DEGREE, SUBJECT
where degree.id_degree=SUBJECT.id_degree
group by name_degree

54.-
select name_depart, count (id_teacher) as Total_teachers
from TEACHER_DEPARTMENT, DEPARTMENT
where TEACHER_DEPARTMENT.id_depart=DEPARTMENT.id_depart
group by name_depart
having COUNT(id_teacher)>2

55.-
select name_subject, COUNT(id_student) as total_students
from MEMBER, STUDENT_SUBJECT, SUBJECT
where member.id_member=STUDENT_SUBJECT.id_student
and STUDENT_SUBJECT.id_subject=subject.id_subject
and MEMBER.type='alumno'
group by name_subject
order by total_students desc

56.-
select name, surname1, surname2, name_depart
from MEMBER, TEACHER_DEPARTMENT, DEPARTMENT, SUBJECT
where MEMBER.id_member=TEACHER_DEPARTMENT.id_teacher
and DEPARTMENT.id_depart=TEACHER_DEPARTMENT.id_depart
and SUBJECT.id_teacher=TEACHER_DEPARTMENT.id_teacher
group by name, surname1, surname2, name_depart
having COUNT(name_subject)>2
order by name desc

57.-
select name_degree, sum(credits) as Total_credits
from DEGREE, SUBJECT
where degree.id_degree=SUBJECT.id_degree
group by name_degree

58.-
select CONCAT(year_start, year_end) as Course, COUNT(id_student) as Total_students
from COURSE, STUDENT_SUBJECT
where COURSE.id_course=STUDENT_SUBJECT.id_course
group by year_start, year_end

59.-
select SUM(credits)*30 as Money_to_pay
from MEMBER,STUDENT_SUBJECT, SUBJECT 
where MEMBER.id_member=STUDENT_SUBJECT.id_student
and SUBJECT.id_subject=STUDENT_SUBJECT.id_subject
and name='Inma' and surname1='Lakin'

60.-
select COUNT(STUDENT_SUBJECT.id_student) as Total_students
from MEMBER, TEACHER_DEPARTMENT, SUBJECT, STUDENT_SUBJECT, COURSE
where MEMBER.id_member=TEACHER_DEPARTMENT.id_teacher
and TEACHER_DEPARTMENT.id_teacher=SUBJECT.id_teacher
and SUBJECT.id_subject=STUDENT_SUBJECT.id_subject
and STUDENT_SUBJECT.id_course=course.id_course
and name='Zoe' and surname1='Ramirez'
and year_start='2014' and year_end='2015'

61.-
select name, surname1, SUM(credits)*30 as Money_to_pay
from MEMBER,STUDENT_SUBJECT, SUBJECT 
where MEMBER.id_member=STUDENT_SUBJECT.id_student
and SUBJECT.id_subject=STUDENT_SUBJECT.id_subject
group by name, surname1
having SUM(credits)*30>1500

62.-


63.-




