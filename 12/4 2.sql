begin transaction
	select @@SPID
	insert GROUPS(FACULTY, PROFESSION, YEAR_FIRST) values ('ИДиП', '1-40 01 02', 2023);
	update PULPIT set PULPIT_NAME = 'тест111' where FACULTY = 'ИТ' and PULPIT = 'ИВД';
	--t1
	--t2
	rollback;