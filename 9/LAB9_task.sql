--1
print '--1--'
declare 
@first char = 'a',
@second varchar = 'b',
@third datetime,
@fourth time,
@fifth int,
@sixth smallint,
@seventh tinyint,
@eighth numeric(12,5);

select @third = GETDATE(), 
		@fourth = CONVERT(time, GETDATE()), 
		@fifth = 15;

set @sixth = 1;
set @seventh = 0;
set @eighth = 52.52;

select @third, @fourth, @fifth;
print cast(@sixth as varchar(10));
print cast(@seventh as varchar(10));
print cast(@eighth as varchar(10));

--2
use UNIVER;

print '--2--'
declare @Вместимость int = (select sum(AUDITORIUM_CAPACITY) from AUDITORIUM), 
@Количество int, @Avg int, @КоличествоМеньше int, @Процент numeric(5,2)

if @Вместимость > 200
begin
select @Количество = count(*) from AUDITORIUM;
select @Avg = AVG(CAST(AUDITORIUM_CAPACITY AS numeric(8,2))) FROM AUDITORIUM;
select @КоличествоМеньше = COUNT(*) FROM AUDITORIUM WHERE AUDITORIUM_CAPACITY < @Avg;
set @Процент = CAST(@КоличествоМеньше as numeric(5,2)) / @Количество * 100;
SELECT 
        @Количество AS 'Количество аудиторий',
        @Avg AS 'Средняя вместимость',
        @КоличествоМеньше AS 'Количество меньше средней',
        @Процент AS 'Процент аудиторий меньше средней';end
else begin
print 'Общая вместимость аудиторий: ' + cast(@Вместимость as varchar(10));
end

--3
print '--3--'
print '@@ROWCOUNT: ' + CAST(@@ROWCOUNT as varchar(20))
print '@@VERSION: ' + @@VERSION
print '@@SPID: ' + CAST(@@SPID as varchar(10))
print '@@ERROR: ' + CAST(@@ERROR as varchar(10))
print '@@SERVERNAME: ' + @@SERVERNAME
print '@@TRANCOUNT: ' + CAST(@@TRANCOUNT as varchar(10))
print '@@FETCH_STATUS: ' + CAST(@@FETCH_STATUS as varchar(10))
print '@@NESTLEVEL: ' + CAST(@@NESTLEVEL as varchar(10))

--4
print '--4--'
declare @z float, @t float = 3, @x float = 5;
if(@t > @x) set @z = power(sin(@t),2);
else if(@t < @x) set @z = 4*(@t+@x);
else if(@t = @x) set @z = 1 - power(exp(4.96981),(@x-2))
print @z;

select 
    NAME as FIO,
    left(NAME, charindex(' ', NAME) - 1) + ' ' + 
    substring(NAME, charindex(' ', NAME) + 1, 1) + '.' + ' ' + 
    substring(NAME, charindex(' ', NAME, charindex(' ', NAME) + 1) + 1, 1) + '.' as shortFIO
from STUDENT;

declare @birth int = (
select avg(STUDENT.IDSTUDENT)
from STUDENT
where MONTH(STUDENT.BDAY) = MONTH(DATEADD(MONTH,1,GETDATE()))
);

declare @ekz int = (
select DATEPART(WEEKDAY, PROGRESS.PDATE) as DayOfWeek
from PROGRESS
where PROGRESS.SUBJECT like 'СУБД' and PROGRESS.IDSTUDENT = 1016
);

--5
print '--5--'

use X_MyBase
declare @avgValue float = (
select avg(Значение)
from Indicators);

if(@avgValue >= 300000)
begin 
	print 'Среднее значение показателя > 3000000'
	print 'Среднее значение: ' + cast(@avgValue as varchar(15));
end
else print 'Среднее значение показателя < 3000000' +'Среднее значение: ' + cast(@avgValue as varchar(15));

--6
print '--6--'
use UNIVER;
select * from PROGRESS;

select case
	when p.NOTE > 9 then '1.6'
	when p.NOTE between 8 and 9 then '1.4'
	when p.NOTE between 6 and 8 then '1.2'
	when p.NOTE between 5 and 6 then '1.0'
	else 'без стипендии'
	end Оценка, p.IDSTUDENT
from PROGRESS p
where p.SUBJECT like 'ОАиП'

--7
print '--7--'
create table #EXPLRE
( id int unique,
  name varchar(15),
  age int
);

declare @i int = 0;
while @i < 10
	begin
insert #EXPLRE(id, name, age)
	values (cast(floor(15*rand()/2) as int), replicate('имя',2), cast((10.0 / (rand() + 0.01) + 5) as int));

set @i = @i +1;
	end

select * from #EXPLRE;

--8
print'--8--'
declare @a int = 15;
print @a+1;
print @a+15;
return;
print '@a = ' + cast(@a as varchar);

--9
print '--9--'
begin try
	declare @b int = 5 / 0 ; 
end try
begin catch
	print 'Номер ошибки: ' + cast(error_number() as varchar);	
	print 'Сообщение ошибки: ' + cast(error_message	() as varchar(100));	
	print 'Строка ошибки: ' + cast(error_line() as varchar);	
	print 'Номер процедуры: ' + cast(error_procedure() as varchar);	
	print 'Severity: ' + cast(error_severity() as varchar);	
	print 'Статус ошибки: ' + cast(error_state() as varchar);	
end catch

