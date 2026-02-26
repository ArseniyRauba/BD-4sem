use X_MyBase;

--2
begin try
	begin tran
		insert into Indicators values ('TEST', 2517, 'TEST'), ('TEST1', 2517, 'TEST1'), ('TEST2', 2517, 'TEST2');
		delete Indicators where Название like '%TEST%';
	commit tran;
end try

begin catch
	print 'ошибка: ' + case
	when error_number() = 2627 and patindex('%PK_Indicators%', error_message()) > 0
	then 'дублирование'
	else 'неизвестная ошибка: ' + cast(error_number() as varchar(5)) + error_message()
	end;
	if @@TRANCOUNT > 0 rollback tran;
end catch;

--3
select * from Indicators;

declare @p char(32);
begin try
	begin tran
	delete Indicators where Значение = 300000.50;
	set @p = 'point 1';
	save tran @p;

	insert Indicators values ('Энергозатраты', 300000.50, 'Низкая');
	set @p = 'point 2';
	save tran @p;

	insert Indicators values ('Энергозатраты', 300000.50, 'Низкая');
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

--4
select * from Companies;

	--2--
	set transaction isolation level read uncommitted;

	begin transaction
	--3--
	select @@SPID, 'update pulpit', 'result', * from Companies where Контактное_лицо = 'Иван Петров';
	commit;
	--1--
	begin transaction
	select @@SPID
	update Companies set Контактное_лицо = 'Иван Петров' where Контактное_лицо = 'Виктор Романов';
	rollback;

--8
select * from Indicators;
select * from Indicator_Values;

begin tran
	insert Indicators values ('TEST', 2517, 'TEST');
	begin tran
		insert Indicator_Values values (10,	'2024-01-10', 'test', 'test');
		commit;
		
--select * from Product_receipt;
--select * from Product;
		if @@TRANCOUNT > 0 rollback;
	select
		(select count(*) from Indicator_Values where Название_Предприятия = 'test') 'Test',
		(select count(*) from Indicators where Название = 'TEST') 'test';