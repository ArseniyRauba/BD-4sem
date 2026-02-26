 --1
    set nocount on
if  exists (select * from  SYS.OBJECTS
	        where OBJECT_ID= object_id(N'DBO.FirstTable') )	            
drop table X;           
declare @c int, @flag char = 'c';
set IMPLICIT_TRANSACTIONS  ON
create table FirstTable(ID int identity(1,1), word char(20) );
	insert FirstTable values
	('test1'),
	('test2'),
	('test3'),
	('test4'),
	('test5');
	set @c = (select count(*) from FirstTable);
	print 'количество строк в таблице: ' + cast( @c as varchar(2));
	if @flag = 'c'  commit;
	        else   rollback;
SET IMPLICIT_TRANSACTIONS  OFF
	
if  exists (select * from  SYS.OBJECTS
	        where OBJECT_ID= object_id(N'DBO.FirstTable') )
print 'таблица есть';  
    else print 'таблицы нет'

select * from FirstTable;

--2
use UNIVER;

begin try
	begin tran
		insert into PROGRESS values ('TEST', 1024, '2025-05-19', 5), ('TEST1', 1024, '2025-05-19', 5), ('TEST2', 1024, '2025-05-19', 5);
		delete PROGRESS where SUBJECT like '%TEST%';
	commit tran;
end try

begin catch
	print 'ошибка: ' + case
	when error_number() = 2627 and patindex('%PK_AUDITORIUM%', error_message()) > 0
	then 'дублирование'
	else 'неизвестная ошибка: ' + cast(error_number() as varchar(5)) + error_message()
	end;
	if @@TRANCOUNT > 0 rollback tran;
end catch;

--3
select * from PROGRESS;

declare @p char(32);
begin try
	begin tran
	delete PROGRESS where IDSTUDENT = 1003;
	set @p = 'point 1';
	save tran @p;

	insert PROGRESS values ('ОАиП', 1003, '2013-10-01', 7);
	set @p = 'point 2';
	save tran @p;

	insert PROGRESS values ('БД', 1003, '2013-10-01', 9);
	commit tran;
end try
	begin catch
		print 'ошибка: ' + case when error_number() = 2627 and patindex('%PK_PROGRESS%', error_message()) > 0
		then 'дублирование'
		else 'неизвестная ошибка: ' + cast(error_number() as varchar(5)) + error_message()
		end;
	if @@TRANCOUNT > 0
		begin
		print 'контрольная точка: ' + @p;
		rollback tran @p;
		commit tran;
	end;
end catch;

select * from PROGRESS;

--4
select * from GROUPS;
	select * from PULPIT;

set transaction isolation level READ UNCOMMITTED 

begin tran
--t1
	select @@spid, 'insert group', 'result', * from GROUPS where IDGROUP = 8;
	select @@SPID, 'update pulpit', 'result', * from PULPIT where PULPIT_NAME = 'тест111';
	commit;
--t2

--5
select * from PROGRESS;
	set transaction isolation level read committed;
	begin transaction 
	select count(*) as count_before from PROGRESS where NOTE = 1;
	--t1
	--t2
	select 'update progress', 'result', count(*) from PROGRESS where NOTE = 1;
	commit;

--6
delete TEACHER where TEACHER = 'ТТТ';

set transaction isolation level repeatable read;
begin transaction
select TEACHER_NAME from TEACHER where PULPIT = 'ОХ';
--t1
--t2
select case
when PULPIT = 'ОХ' then 'insert' else ''
end 'result', TEACHER_NAME from TEACHER  where TEACHER = 'ТТТ';

commit;
rollback;
--7
set transaction isolation level serializable
begin transaction
delete AUDITORIUM where AUDITORIUM_CAPACITY = 21;
--t1
select * from AUDITORIUM where AUDITORIUM_CAPACITY = 50;
--t2
commit;

--8
select * from AUDITORIUM;
select * from AUDITORIUM_TYPE;

begin tran
	insert AUDITORIUM_TYPE values ('ТЕСТ', 'ТЕСТОВАЯ');
	begin tran
		insert AUDITORIUM values ('123-1', 'ТЕСТ', 1, '123-1');
		commit;
		
select * from AUDITORIUM;
select * from AUDITORIUM_TYPE;
		if @@TRANCOUNT > 0 rollback;
	select
		(select count(*) from AUDITORIUM where AUDITORIUM_NAME = '123-1') 'audit',
		(select count(*) from AUDITORIUM_TYPE where AUDITORIUM_TYPENAME = 'ТЕСТОВАЯ') 'type';