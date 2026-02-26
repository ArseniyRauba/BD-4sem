use UNIVER

--1
select AUDITORIUM.AUDITORIUM, AUDITORIUM_TYPE.AUDITORIUM_TYPENAME
from AUDITORIUM inner join AUDITORIUM_TYPE
on AUDITORIUM.AUDITORIUM_TYPE =  AUDITORIUM_TYPE.AUDITORIUM_TYPE;

--2
select AUDITORIUM.AUDITORIUM, AUDITORIUM_TYPE.AUDITORIUM_TYPENAME
from AUDITORIUM inner join AUDITORIUM_TYPE
on AUDITORIUM.[AUDITORIUM_TYPE] =  AUDITORIUM_TYPE.AUDITORIUM_TYPE and AUDITORIUM_TYPE.AUDITORIUM_TYPENAME like '%компьютер%';

--3
select f.FACULTY_NAME, p.PULPIT_NAME,prof.PROFESSION_NAME, s.SUBJECT_NAME, st.NAME, pr.NOTE,
case
when (pr.NOTE = 6) then 'шесть'
when (pr.NOTE = 7) then 'семь'
when (pr.NOTE = 8) then 'восемь'
end as NOTE_TEXT
from PROGRESS pr inner join STUDENT st on pr.IDSTUDENT = st.IDSTUDENT
				inner join GROUPS g on st.IDGROUP = g.IDGROUP
				inner join FACULTY f on g.FACULTY = f.FACULTY
				inner join SUBJECT s on pr.SUBJECT = s.SUBJECT
				inner join PROFESSION prof on g.PROFESSION = prof.PROFESSION
				inner join PULPIT p on s.PULPIT = p.PULPIT
where pr.NOTE between 6 and 8
order by pr.NOTE;

--4
select p.PULPIT_NAME, isnull (t.TEACHER_NAME,'***') as TEACHER_NAME
from TEACHER t left outer join PULPIT p on p.PULPIT = t.PULPIT;

--5.1
select st.*, g.* 
from STUDENT st full outer join GROUPS g on st.IDGROUP = g.IDGROUP
where g.IDGROUP is null;

--5.2
select st.*, g.* 
from STUDENT st full outer join GROUPS g on st.IDGROUP = g.IDGROUP
where st.IDGROUP is null;

--5.3
select st.*, g.* 
from STUDENT st full outer join GROUPS g on st.IDGROUP = g.IDGROUP
where st.IDGROUP is not null and g.IDGROUP is not null;

--6
select AUDITORIUM.AUDITORIUM, AUDITORIUM_TYPE.AUDITORIUM_TYPENAME
from AUDITORIUM cross join AUDITORIUM_TYPE
where AUDITORIUM.AUDITORIUM_TYPE = AUDITORIUM_TYPE.AUDITORIUM_TYPE;