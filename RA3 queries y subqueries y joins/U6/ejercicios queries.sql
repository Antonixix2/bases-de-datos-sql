1. Display the names and surnames of the students who do not have a phone number. 
SELECT name, surname1, surname2
FROM MEMBER
WHERE type = 'alumno' AND phone_no IS NULL

2. Display the names of the teachers who work in the ‘Informática’ department. 
SELECT MEMBER.name
FROM MEMBER
JOIN TEACHER_DEPARTMENT ON MEMBER.id_member = TEACHER_DEPARTMENT.id_teacher
JOIN DEPARTMENT ON TEACHER_DEPARTMENT.id_depart = DEPARTMENT.id_depart
WHERE DEPARTMENT.name_depart = 'Informática' AND MEMBER.type = 'profesor'

3. Display the names and surnames of the students who applied for the course 2014-2015. 
SELECT MEMBER.name, MEMBER.surname1, MEMBER.surname2
FROM MEMBER
JOIN STUDENT_SUBJECT ON MEMBER.id_member = STUDENT_SUBJECT.id_student
JOIN COURSE ON STUDENT_SUBJECT.id_course = COURSE.id_course
WHERE COURSE.year_start = '2014' AND COURSE.year_end = '2015'

4. Display the names of the students who applied for the subject ‘Física para informática’ during the course 2014- 2015.
SELECT MEMBER.name.
FROM MEMBER
JOIN STUDENT_SUBJECT ON MEMBER.id_member = STUDENT_SUBJECT.id_student
JOIN SUBJECT ON STUDENT_SUBJECT.id_subject = SUBJECT.id_subject
JOIN COURSE ON STUDENT_SUBJECT.id_course = COURSE.id_course
WHERE SUBJECT.name_subject = 'Fisica para informática'
  AND COURSE.year_start = '2014' AND COURSE.year_end = '2015'

5. Display the names of the subjects of the degree ‘Grado en Biotecnología (Plan 2005)’ 
SELECT SUBJECT.name_subject
FROM SUBJECT
JOIN DEGREE ON SUBJECT.id_degree = DEGREE.id_degree
WHERE DEGREE.name_degree = 'Grado en Biotecnología (Plan 2015)'

6. Display the names of the subjects of the degree ‘Grado en Ingeniería informática (Plan 2015)’ which are compulsory. 
SELECT SUBJECT.name_subject
FROM SUBJECT
JOIN DEGREE ON SUBJECT.id_degree = DEGREE.id_degree
WHERE DEGREE.name_degree = 'Grado en Ingenieria Informática (Plan 2015)'
  AND SUBJECT.type = 'obligatoria'

7.-

select
from subject, 
where 

8.-

select count(student_subject.id_student)
from student_subject, course
where STUDENT_SUBJECT.id_course=COURSE=id_course
and COURSE.year_start = '2014' AND COURSE.year_end = '2015'
group by id_student
9.-

select count(id_teacher)
from subject
where name_subject='Biología y Geología'
group by id_teacher

10.-

select degree.name_degree
from member, student_subject, subject, name_degree
where member.id_member=student_subject.id_student
and student_subject.id_subject=subject.id_subject
and subject.id_degree=degree.id_degree
and member.name='Armando' and surname1 = 'Armando' and surname2 = 'Segura'

11.-

select count(student_subject.id_student)
from member, teacher_department, subject, student_subject
where member.id_member=teacher.id_teacher
and teacher_department.id_teacher=subject.id_teacher
and subject.id_subject=student_subject.id_subject
and member.name='Manolo' and surname1 = 'Hamill' and surname2 = 'Kozey'
group by student_subject.id_student

12.-

select
from member, student_subject, course
where member.id_member=student_subject.id_student
and student_subject.id_course=

13.-

14.-

