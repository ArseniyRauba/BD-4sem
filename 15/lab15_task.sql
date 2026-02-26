use UNIVER;


--1
--create table TR_AUDIT
--(
--	ID int identity,
--	STMT varchar(20) check (STMT in ('INS', 'DEL', 'UPD')),
--	TRNAME varchar(50),
--	CC varchar(300)
--)
go

create or alter trigger TR_TEACHER_INS on TEACHER after insert
as declare @a1 varchar(5), @a2 varchar(50), @a3 varchar(1), @a4 varchar(5), @in varchar(300);
print 'INSERT:'
set @a1 = (select [TEACHER] from inserted);
set @a2 = (select [TEACHER_NAME] from inserted);
set @a3 = (select [GENDER] from inserted);
set @a4 = (select [PULPIT] from inserted);
set @in = @a1 + '; ' + @a2 + '; ' + @a3 + '; ' + @a4;
insert into TR_AUDIT(STMT, TRNAME, CC) values('INS', 'TRIG_TR_AUDIT', @in);
return;
go

insert into TEACHER values('test1', 'test test test' , 'м','ИСиТ');
select * from TR_AUDIT;
go

--2
create or alter trigger TR_TEACHER_DEL on TEACHER after delete
as declare @a1 varchar(5), @a2 varchar(50), @a3 varchar(1), @a4 varchar(5), @in varchar(300);
print 'INSERT:'
set @a1 = (select [TEACHER] from deleted);
set @a2 = (select [TEACHER_NAME] from deleted);
set @a3 = (select [GENDER] from deleted);	
set @a4 = (select [PULPIT] from deleted);
set @in = @a1 + '; ' + @a2 + '; ' + @a3 + '; ' + @a4;
insert into TR_AUDIT(STMT, TRNAME, CC) values('DEL', 'TRIG_TR_AUDIT', @in);
return;
go

delete from TEACHER where TEACHER = 'test'
select * from TR_AUDIT;
go

--3
create or alter trigger TR_TEACHER_UPD on TEACHER after update
as declare @a1 varchar(5), @a2 varchar(50), @a3 varchar(1), @a4 varchar(5), @in varchar(300);
print 'INSERT:'
set @a1 = (select [TEACHER] from inserted);
set @a2 = (select [TEACHER_NAME] from inserted);
set @a3 = (select [GENDER] from inserted);
set @a4 = (select [PULPIT] from inserted);
set @in = @a1 + '; ' + @a2 + '; ' + @a3 + '; ' + @a4;
insert into TR_AUDIT(STMT, TRNAME, CC) values('UPD', 'TRIG_TR_AUDIT', @in);
return;
go

update TEACHER set TEACHER = 'testtest' where TEACHER = 'test1';
select * from TR_AUDIT;
go

--4
create or alter trigger TR_TEAHER on TEACHER after insert, delete, update
as declare @a1 varchar(5), @a2 varchar(50), @a3 varchar(1), @a4 varchar(5), @in varchar(300);
declare @ins int = (select count(*) from inserted),
              @del int = (select count(*) from deleted); 
if  @ins > 0 and  @del = 0  
begin 
     print 'Событие: INSERT';
     set @a1 = (select [TEACHER] from inserted);  
     set @a2 = (select [TEACHER_NAME] from inserted);
     set @a3 = (select [GENDER] from inserted);
	 set @a4 = (select [PULPIT] from inserted);
     set @in = @a1 + '; ' + @a2 + '; ' + @a3 + '; ' + @a4;
     insert into TR_AUDIT(STMT, TRNAME, CC)  values('INS', 'TRIG_TR_AUDIT', @in);
end; 
else		  	 
if @ins = 0 and  @del > 0  
begin
    print 'Событие: DELETE';
    set @a1 = (select [TEACHER] from inserted);  
    set @a2 = (select [TEACHER_NAME] from inserted);
    set @a3 = (select [GENDER] from inserted);
	set @a4 = (select [PULPIT] from inserted);
    set @in = @a1 + '; ' + @a2 + '; ' + @a3 + '; ' + @a4;
    insert into TR_AUDIT(STMT, TRNAME, CC)  values('DEL', 'TRIG_TR_AUDIT', @in);
end; 
else	  
if @ins > 0 and  @del > 0  
begin 
    print 'Событие: UPDATE'; 
    set @a1 = (select [Teacher] from inserted);
	set @a2 = (select [Teacher_name] from inserted);
	set @a3 = (select [GENDER] from inserted);
	set @a4 = (select [PULPIT] from inserted);
    set @in = @a1 + '; ' + @a2 + '; ' + @a3 + '; ' + @a4;
    set @a1 = (select [Teacher] from deleted);
	set @a2 = (select [Teacher_name] from deleted);
	set @a3 = (select [GENDER] from deleted);
	set @a4 = (select [PULPIT] from deleted);
    set @in = @a1 + '; ' + @a2 + '; ' + @a3 + '; ' + @a4;
    insert into TR_AUDIT(STMT, TRNAME, CC) values('UPD','TRIG_TR_AUDIT', @in);
end;  
return;  
go

insert into TEACHER values('ex4', 'ex4' , 'м','ИСиТ');
update TEACHER set TEACHER = 'test' where TEACHER = 'ex4';
delete from TEACHER where TEACHER = 'test';

select * from TR_AUDIT;
go

--5
select * from AUDITORIUM;

alter table AUDITORIUM add constraint AUDITORIUM_CAPACITY_CHECK check (AUDITORIUM_CAPACITY >= 20)
go
update AUDITORIUM set AUDITORIUM_CAPACITY = 10 where AUDITORIUM = '222-2'
go

--6
create or alter trigger TR_TEACHER_DEL1 on TEACHER after UPDATE  
       as print 'AUD_AFTER_UPDATE_A';
 return;  
go 
create or alter trigger TR_TEACHER_DEL2 on TEACHER after UPDATE  
       as print 'AUD_AFTER_UPDATE_B';
return;  
go  
create or alter trigger TR_TEACHER_DEL3 on TEACHER after UPDATE  
       as print 'AUD_AFTER_UPDATE_C';
 return;  
go    

--select t.name, e.type_desc 
--         from sys.triggers  t join  sys.trigger_events e  
--                  on t.object_id = e.object_id  
--                            where OBJECT_NAME(t.parent_id) = 'TEACHER' and 
--								e.type_desc = 'UPDATE' ;

exec  SP_SETTRIGGERORDER @triggername = 'TR_TEACHER_DEL3', 
	                        @order = 'First', @stmttype = 'UPDATE';

exec  SP_SETTRIGGERORDER @triggername = 'TR_TEACHER_DEL2', 
	                        @order = 'Last', @stmttype = 'UPDATE';

UPDATE TEACHER SET TEACHER_NAME = TEACHER_NAME WHERE TEACHER = 'testtest';
 select * from TEACHER
 go

 --7
 create or alter trigger ex7
 on AUDITORIUM after insert, delete, update
 as declare @c int = (select sum(AUDITORIUM_CAPACITY) from AUDITORIUM);
 if(@c>152)
 begin
 raiserror('>152', 10, 1);
 rollback;
 end;
 return;
 go

 update AUDITORIUM set AUDITORIUM_CAPACITY = 200 where AUDITORIUM = '222-2';
 go

 --8
 create trigger TR_FACULTY on FACULTY instead of delete
 as raiserror('Удаление запрещено', 10,1);
 go
delete from FACULTY where FACULTY = 'ИДиП';

--delete all trigg
DECLARE @name NVARCHAR(128), @sql NVARCHAR(MAX);

DECLARE trigger_cursor CURSOR FOR
SELECT name FROM sys.triggers;

OPEN trigger_cursor;
FETCH NEXT FROM trigger_cursor INTO @name;

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @sql = 'DROP TRIGGER ' + QUOTENAME(@name) + ';';
    EXEC sp_executesql @sql;
    FETCH NEXT FROM trigger_cursor INTO @name;
END

CLOSE trigger_cursor;
DEALLOCATE trigger_cursor;

select * from sys.triggers;
go

--9
create  trigger DDL_UNIVER on database 
                        for CREATE_TABLE, DROP_TABLE  
as begin
  declare @t varchar(50) =  EVENTDATA().value('(/EVENT_INSTANCE/EventType)[1]', 'varchar(50)');
  declare @t1 varchar(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectName)[1]', 'varchar(50)');
  declare @t2 varchar(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectType)[1]', 'varchar(50)'); 

    print 'Тип события: '+@t;
    print 'Имя объекта: '+@t1;
    print 'Тип объекта: '+@t2;
    raiserror( N'операции с таблицами запрещены', 16, 1);  
    rollback;    
end;

create table test(
id int
);
go

drop table AUDITORIUM;
go