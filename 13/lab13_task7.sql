use X_MyBase;


--1
go
create or alter procedure PINDICATORS as 
begin
declare @count int = (select count (*) from Indicators);
select * from Indicators;
return @count;
end;

declare @k1 int = 0;
exec @k1 = PINDICATORS;
print 'Task1 ' + cast(@k1 as varchar);

drop procedure PINDICATORS;

--2
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER procedure [dbo].[PINDICATORS] @p varchar(20), @c int output as 
begin
		declare @count int = (select count (*) from Indicators);
		print 'Параметры: @p =' + @p + ',@c' + cast(@c as varchar(3));
		select * from Indicators where Indicators.Важность = @p;
		set @c = @@ROWCOUNT;
		return @count;
end;
go

declare @k int = 0, @r int = 0, @p varchar(20);
exec @k = PINDICATORS @p ='Средняя', @c = @r output;
print 'Кол-во строк всего: ' + cast(@k as varchar(3));
print 'Кол-во строк с важностью: ' + @p + '= ' +cast(@r as varchar(3));

--3
create table #INDICATORS
(
	Название varchar(50) primary key,
	Значение decimal(15, 2),
	Важность varchar(50)
);
go

alter procedure [dbo].PINDICATORS @p varchar(20)as 
begin
	declare @count int = (select count (*) from Indicators);
	select * from Indicators where Indicators.Важность = @p;
end;
go

insert #INDICATORS exec [dbo].[PINDICATORS] @p = 'Средняя';
insert #INDICATORS exec [dbo].[PINDICATORS] @p = 'Высокая';

select * from #INDICATORS;

--4
go
create or alter procedure PCOMPANIES_INSERT @a varchar(50), @n varchar(50), @c varchar(20), @t varchar(50)
as 
declare @rc int = 1
begin try
	insert into Companies(Название, Банковские_Реквизиты, Телефон, Контактное_лицо)
	values (@a, @n, @c, @t)
	return @rc;
end try

begin catch
 print 'Номер ошибки: ' + cast(error_number() as varchar(6));
 print 'Сообщение: ' + error_message();
 print 'Уровень: ' + cast(error_severity() as varchar(6));
 print 'Метка: ' + cast(error_State() as varchar(8));
 print 'Номер строки: ' + cast(error_line() as varchar(8));
 if ERROR_PROCEDURE() is not null
 print 'Имя процедуры: ' + error_procedure();
 return -1;
end catch;

declare @rc1 int;
exec @rc1 = PCOMPANIES_INSERT @a = 'test', @n = 'test', @c = 'test', @t = 'test';
print 'код ошибки : ' + cast(@rc1 as varchar(3)); 

select * from Companies;

--5
go
create or alter procedure Indicator_REPORT @p char(10)
as declare @rc int = 0;
begin try
	declare @tv char(20), @t char(300) = '';
	declare sbj cursor for 
	select Indicators.Название from Indicators where Indicators.Важность = 'Средняя';
	if not exists(select Indicators.Название from Indicators where Indicators.Важность = @p)
		raiserror('ошибка', 11, 1);
	else
		open sbj;
		fetch sbj into @tv;
		print 'subjects: ';
		while @@FETCH_STATUS = 0
			begin
				set @t = rtrim(@tv) + ',' + @t;
				set @rc = @rc +1;
				fetch sbj into @tv;
			end;
		print @t;
		close sbj;
		return @rc;
	end try
	begin catch
	    print 'ошибка в параметрах' 
        if error_procedure() is not null   
		print 'имя процедуры : ' + error_procedure();
        return @rc;
   end catch; 


   declare @rc1 int;
   exec @rc1 = Indicator_REPORT @p = 'Высокая';
  -- exec @rc1 = Indicator_REPORT @p = 123;
   print 'Кол-во предметов: ' + cast(@rc1 as varchar(3));

--6
select * from Companies;

go
create or alter procedure PCOMPANIES_INSERTX @a varchar(50), @n varchar(50), @c varchar(20), @t varchar(50), @tn VARCHAR(50)
as declare @rc int = 1
begin try
	set transaction isolation level serializable;
	begin tran

	INSERT INTO Companies(Название, Банковские_Реквизиты)
    VALUES (@t, @tn);
	
	exec @rc = dbo.[PCOMPANIES_INSERT] @a, @n, @c, @t;
	    commit tran; 
    return @rc;           
end try
begin catch 
    print 'номер ошибки  : ' + cast(error_number() as varchar(6));
    print 'сообщение     : ' + error_message();
    print 'уровень       : ' + cast(error_severity()  as varchar(6));
    print 'метка         : ' + cast(error_state()   as varchar(8));
    print 'номер строки  : ' + cast(error_line()  as varchar(8));
    if error_procedure() is not  null   
                     print 'имя процедуры : ' + error_procedure();
     if @@trancount > 0 rollback tran ; 
     return -1;	  
end catch;

declare @rc1 int;
exec @rc1 = PCOMPANIES_INSERTX @a = '222-3', @n = 'test', @c = 'test', @t = 'test', @tn = 'test';
print 'код ошибки: ' + cast(@rc1 as varchar(3));	
