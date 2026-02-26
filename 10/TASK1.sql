use UNIVER;

--1
exec sp_helpindex'AUDITORIUM';
exec sp_helpindex'AUDITORIUM_TYPE'
exec sp_helpindex'FACULTY';
exec sp_helpindex'GROUPS';
exec sp_helpindex'PROFESSION';
exec sp_helpindex'PROGRESS';
exec sp_helpindex'PULPIT';
exec sp_helpindex'STUDENT';
exec sp_helpindex'SUBJECT';
exec sp_helpindex'TEACHER';

drop table #TempTable1;
create table #TempTable1
(id int IDENTITY(1,1) primary key, 
word varchar(50),
numb int
);

declare @count int = 0;
declare @num int = 0;
while(@count != 50000)
begin
set @count = @count + 1;
set @num = @num + 5;
insert into #TempTable1(word, numb)
values ('wordwordword', @num);
end;

select * from #TempTable1 where numb between 17000 and 40000;

checkpoint;
DBCC DROPCLEANBUFFERS;

create clustered index #TempTable_CL on #TempTable1(numb asc);
