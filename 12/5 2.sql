begin transaction
--t1
update	PROGRESS set NOTE = 1 where IDSTUDENT = 1001;
commit;	
--t2