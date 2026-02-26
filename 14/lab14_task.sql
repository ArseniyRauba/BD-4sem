use UNIVER;

--1
go
create or alter function COUNT_STUDENTS(@faculty varchar(20)) returns int as
begin
declare @rc int = 0;
set @rc = (select count(s.NAME)
			from FACULTY f inner join GROUPS g on f.FACULTY = g.FACULTY inner join STUDENT s on g.IDGROUP = s.IDGROUP 
			where f.FACULTY = @faculty);
return @rc;
end;
go

declare @faculty varchar(20) = 'ИДиП';
declare @ex1 int = dbo.COUNT_STUDENTS(@faculty);
print 'количество студентов на факультете ' + @faculty + ': '+ cast(@ex1 as varchar(2));

go
alter function COUNT_STUDENTS(@faculty varchar(20), @prof varchar(20) = null) returns int as
begin 
declare @rc int = 0;
set @rc = (select count(s.NAME)
			from PROFESSION p inner join FACULTY f on p.FACULTY = f.FACULTY inner join GROUPS g on f.FACULTY = g.FACULTY inner join STUDENT s on g.IDGROUP = s.IDGROUP 
			where f.FACULTY = @faculty and p.QUALIFICATION like @prof);
return @rc;
end;
go

select dbo.COUNT_STUDENTS('ИЭФ','экономист') as count_students;

--2
go
create function FSUBJECTS(@ varchar(20)) returns varchar(300) as
begin
declare @tv varchar(100);
declare @t varchar(300) = 'Дисциплины: ';
declare Pcursor cursor local static 
for select s.SUBJECT FROM SUBJECT s
        JOIN PULPIT p ON s.PULPIT = p.PULPIT where p.FACULTY = @p;
open Pcursor;
fetch Pcursor into @tv;
while @@FETCH_STATUS = 0
begin
	set @t = @t + ', ' + rtrim(@tv);
	fetch Pcursor into @tv;
end;
 CLOSE Pcursor;
    DEALLOCATE Pcursor;
return @t;
end;
go

select FACULTY, dbo.FSUBJECTS(FACULTY) as [Дисциплины по факультету]
from FACULTY;

--3
go
create function FFACPUL (@fac varchar(20), @pul varchar(20)) returns table
as return
select f.FACULTY, p.PULPIT 
from FACULTY f join PULPIT p on f.FACULTY = p.FACULTY
where f.FACULTY = isnull(@fac, f.FACULTY) and p.PULPIT = isnull(@pul, p.PULPIT);
go

select * from dbo.FFACPUL(NULL, NULL);
select * from dbo.FFACPUL('ЛХФ', NULL);
select * from dbo.FFACPUL(NULL, 'ИВД');

--4
go
create function FCTEACHER(@pul varchar(20)) returns int
as
begin
declare @rc int = (select count(t.TEACHER_NAME)
from PULPIT p join TEACHER t on p.PULPIT = t.PULPIT
where p.PULPIT = isnull(@pul, p.PULPIT));
return @rc;
end;
go

select PULPIT, dbo.FCTEACHER(PULPIT) as [Количество преподавателей] from PULPIT;
go

--6
          create function FACULTY_REPORT(@c int) returns @fr table
	                        ( [Факультет] varchar(50), [Количество кафедр] int, [Количество групп]  int, 
	                                                                 [Количество студентов] int, [Количество специальностей] int )
	as begin 
                 declare cc CURSOR static for 
	       select FACULTY from FACULTY 
                                                    where dbo.COUNT_STUDENTS(FACULTY, default) > @c; 
	       declare @f varchar(30);
	       open cc;  
                 fetch cc into @f;
	       while @@fetch_status = 0
	       begin
	            insert @fr values( @f,  (select count(PULPIT) from PULPIT where FACULTY = @f),
	            (select count(IDGROUP) from GROUPS where FACULTY = @f),   dbo.COUNT_STUDENTS(@f, default),
	            (select count(PROFESSION) from PROFESSION where FACULTY = @f)   ); 
	            fetch cc into @f;  
	       end;   
                 return; 
	end;

go
------------
create or alter function COUNT_GROUP (@group varchar(20)) returns int 
as begin declare @rc int = 0;
	set @rc = (select COUNT(g.IDGROUP) from STUDENT s join GROUPS g on s.IDGROUP = g.IDGROUP join FACULTY f on g.FACULTY = f.FACULTY join PROFESSION p on f.FACULTY = p.FACULTY where f.FACULTY = @group);
	return @rc;
end;
go
go
create or alter function COUNT_PROFESSION (@faculty varchar(20)) returns int 
as begin declare @rc int = 0;
	set @rc = (select COUNT(p.PROFESSION) from STUDENT s join GROUPS g on s.IDGROUP = g.IDGROUP join FACULTY f on g.FACULTY = f.FACULTY join PROFESSION p on f.FACULTY = p.FACULTY where f.FACULTY = @faculty);
	return @rc;
end;
go
create or alter function COUNT_PULPIT (@pulpit varchar(20)) returns int 
as begin declare @rc int = 0;
	set @rc = (select COUNT(p.PROFESSION) from STUDENT s join GROUPS g on s.IDGROUP = g.IDGROUP join FACULTY f on g.FACULTY = f.FACULTY join PROFESSION p on f.FACULTY = p.FACULTY join PULPIT pul on pul.FACULTY = f.FACULTY where f.FACULTY = @pulpit);
	return @rc;
end;
go
create or alter function COUNT_STUDENTS (@pulpit varchar(20)) returns int
as begin declare @rc int = 0
	set @rc = (select count(IDSTUDENT) from STUDENT s join GROUPS g on s.IDGROUP = g.IDGROUP join FACULTY f on g.FACULTY = f.FACULTY join PROFESSION p on f.FACULTY = p.FACULTY join PULPIT pul on pul.FACULTY = f.FACULTY where f.FACULTY = @pulpit);
	return @rc;
end;
go
create or alter function FACULTY_REPORT(@c int) returns @fr table
	                        ( [Факультет] varchar(50), [Количество кафедр] int, [Количество групп]  int, 
	                                                                 [Количество студентов] int, [Количество специальностей] int )
	as begin 
                 declare cc CURSOR static for 
	       select FACULTY from FACULTY 
		   where dbo.COUNT_STUDENTS(FACULTY) > @c; 
	       declare @f varchar(30);
	       open cc;  
                 fetch cc into @f;
	       while @@fetch_status = 0
	       begin
	            insert @fr values( @f,  
				dbo.COUNT_PULPIT(@f),
				dbo.COUNT_GROUP(@f),
				dbo.COUNT_PROFESSION(@f),
				dbo.COUNT_PROFESSION(@f));
	            fetch cc into @f;  
	       end;
		   close cc;
		   deallocate cc;
                 return; 
	end;

go

SELECT * FROM dbo.FACULTY_REPORT(0);