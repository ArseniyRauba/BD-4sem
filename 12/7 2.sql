set transaction isolation level serializable
begin transaction 
delete AUDITORIUM where AUDITORIUM_CAPACITY = 21;
insert AUDITORIUM values ('325-1', 'ка-й', 21, '325-1');
update AUDITORIUM set AUDITORIUM_CAPACITY = 21 where AUDITORIUM_CAPACITY = 21;
select * from AUDITORIUM where AUDITORIUM_CAPACITY = 50;
--t1
commit;
select * from AUDITORIUM where AUDITORIUM_CAPACITY = 50;
--t2