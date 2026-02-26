use X_MyBase;


--1
create table TR_INDICATORS
(
	ID int identity,
	STMT varchar(20) check (STMT in ('INS', 'DEL', 'UPD')),
	TRNAME varchar(50),
	CC varchar(300)
)
go

create or alter trigger TR_INDICATORS_INS on Indicators after insert
as declare @a1 varchar(50), @a2 varchar(50), @a3 varchar(50), @in varchar(300);
print 'INSERT:'
set @a1 = (select [Название] from inserted);
set @a2 = (select [Значение] from inserted);
set @a3 = (select [Важность] from inserted);
set @in = @a1 + '; ' + @a2 + '; ' + @a3;
insert into TR_INDICATORS(STMT, TRNAME, CC) values('INS', 'TRIG_TR_INDICATORS', @in);
return;
go

insert into Indicators values('test', 5, 'test');
insert into Indicators values('test1', 5, 'test1');
select * from TR_INDICATORS;
go

--2
create or alter trigger TR_INDICATORS_DEL on Indicators after delete
as declare @a1 varchar(50), @a2 varchar(50), @a3 varchar(50), @in varchar(300);
print 'DELETE:'
set @a1 = (select [Название] from inserted);
set @a2 = (select [Значение] from inserted);
set @a3 = (select [Важность] from inserted);
set @in = @a1 + '; ' + @a2 + '; ' + @a3;
insert into TR_INDICATORS(STMT, TRNAME, CC) values('DEL', 'TRIG_TR_INDICATORS', @in);
return;
go

delete from Indicators where Название= 'test'
select * from TR_INDICATORS;
go

--3
create or alter trigger TR_INDICATORS_UPD on Indicators after update
as declare @a1 varchar(50), @a2 varchar(50), @a3 varchar(50), @in varchar(300);
print 'UPDATE:'
set @a1 = (select [Название] from inserted);
set @a2 = (select [Значение] from inserted);
set @a3 = (select [Важность] from inserted);
set @in = @a1 + '; ' + @a2 + '; ' + @a3;
insert into TR_INDICATORS(STMT, TRNAME, CC) values('UPD', 'TRIG_TR_INDICATORS', @in);
return;
go

update Indicators set Название = 'testtest' where Название = 'test1';
select * from TR_INDICATORS;
go

--4
create or alter trigger TR_INDICATORS_UPD on Indicators after insert, delete, update
as declare @a1 varchar(50), @a2 varchar(50), @a3 varchar(50), @in varchar(300);
declare @ins int = (select count(*) from inserted),
              @del int = (select count(*) from deleted); 
if  @ins > 0 and  @del = 0  
begin 
     print 'Событие: INSERT';
    set @a1 = (select [Название] from inserted);
	set @a2 = (select [Значение] from inserted);
	set @a3 = (select [Важность] from inserted);
	set @in = @a1 + '; ' + @a2 + '; ' + @a3;
     insert into TR_INDICATORS(STMT, TRNAME, CC)  values('INS', 'TRIG_TR_INDICATORS', @in);
end; 
else		  	 
if @ins = 0 and  @del > 0  
begin
    print 'Событие: DELETE';
    set @a1 = (select [Название] from deleted);
	set @a2 = (select [Значение] from deleted);
	set @a3 = (select [Важность] from deleted);
	set @in = @a1 + '; ' + @a2 + '; ' + @a3;
     insert into TR_INDICATORS(STMT, TRNAME, CC)  values('DEL', 'TRIG_TR_INDICATORS', @in);
end; 
else	  
if @ins > 0 and  @del > 0  
begin 
    print 'Событие: UPDATE'; 
    set @a1 = (select [Название] from inserted);
	set @a2 = (select [Значение] from inserted);
	set @a3 = (select [Важность] from inserted);
	set @in = @a1 + '; ' + @a2 + '; ' + @a3;
    set @a1 = (select [Название] from deleted);
	set @a2 = (select [Значение] from deleted);
	set @a3 = (select [Важность] from deleted);
	set @in = @a1 + '; ' + @a2 + '; ' + @a3;
    set @in = @a1 + '; ' + @a2 + '; ' + @a3;
     insert into TR_INDICATORS(STMT, TRNAME, CC)  values('UPD', 'TRIG_TR_INDICATORS', @in);
end;  
return;  
go

insert into Indicators values('ex4', 5, 'ex4');
update Indicators set Название = 'test12' where Название = 'test1';
delete from Indicators where Название = 'test12';

select * from TR_INDICATORS;
go

--5
alter table Indicators add constraint Indicators_CHECK check (Значение >= 100000)
go
update Indicators set Значение = 10 where Значение = 300000.50
go

--6 
create trigger TR_INDICATORS_DEL1 on Indicators after UPDATE  
as print 'AUD_AFTER_UPDATE_A';
return;  
go 
create trigger TR_INDICATORS_DEL2 on Indicators after UPDATE  
as print 'AUD_AFTER_UPDATE_B';
return;  
go  
create trigger TR_INDICATORS_DEL3 on Indicators after UPDATE  
as print 'AUD_AFTER_UPDATE_C';
return;  
go    

exec SP_SETTRIGGERORDER @triggername = 'TR_INDICATORS_DEL3', 
                        @order = 'First', @stmttype = 'UPDATE';

exec SP_SETTRIGGERORDER @triggername = 'TR_INDICATORS_DEL2', 
                        @order = 'Last', @stmttype = 'UPDATE';

UPDATE Indicators SET Название = Название WHERE Название = 'testtest';
select * from Indicators;
go

--7
create trigger ex7
on TR_INDICATORS after insert, delete, update
as declare @c int = (select count(*) from TR_INDICATORS);
if(@c > 5)
begin
    raiserror('More than 5 records in TR_INDICATORS', 10, 1);
    rollback;
end;
return;
go

insert into TR_INDICATORS(STMT, TRNAME, CC) values('INS', 'TEST', 'TEST');
go

--8
create trigger TR_TR_INDICATORS on TR_INDICATORS instead of delete
as raiserror('Deletion from TR_INDICATORS is prohibited', 10,1);
go

delete from TR_INDICATORS where ID = 1;
go

--9
create trigger DDL_UNIVER on database 
for CREATE_TABLE, DROP_TABLE  
as begin
    declare @t varchar(50) = EVENTDATA().value('(/EVENT_INSTANCE/EventType)[1]', 'varchar(50)');
    declare @t1 varchar(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectName)[1]', 'varchar(50)');
    declare @t2 varchar(50) = EVENTDATA().value('(/EVENT_INSTANCE/ObjectType)[1]', 'varchar(50)'); 

    print 'Тип события: '+@t;
    print 'Имя объекта: '+@t1;
    print 'Тип объекта: '+@t2;
    raiserror(N'Operations with tables are prohibited', 16, 1);  
    rollback;    
end;
go

create table test(
    id int
);
go

drop table TR_INDICATORS;
go

drop trigger DDL_UNIVER on database;
go