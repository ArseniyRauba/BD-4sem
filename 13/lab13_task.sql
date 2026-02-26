use UNIVER;


--1
go
create or alter procedure PSUBJECT as 
begin
declare @count int = (select count (*) from SUBJECT);
select * from SUBJECT;
return @count;
end;

declare @k1 int = 0;
exec @k1 = PSUBJECT;
print 'Task1 ' + cast(@k1 as varchar);

drop procedure PSUBJECT;

--2
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
ALTER procedure [dbo].[PSUBJECT] @p varchar(20), @c int output as 
begin
		declare @count int = (select count (*) from SUBJECT);
		print 'Параметры: @p =' + @p + ',@c' + cast(@c as varchar(3));
		select * from SUBJECT where SUBJECT.PULPIT = @p;
		set @c = @@ROWCOUNT;
		return @count;
end;
go

declare @k int = 0, @r int = 0, @p varchar(20);
exec @k = PSUBJECT @p ='ИСиТ', @c = @r output;
print 'Кол-во строк всего: ' + cast(@k as varchar(3));
print 'Кол-во строк с кафедрой: ' + @p + '= ' +cast(@r as varchar(3));

--3
create table #SUBJECT
(
	SUBJECT varchar(10) primary key,
	SUBJECT_NAME varchar(50),
	PULPIT varchar(10)
);
go

ALTER procedure [dbo].[PSUBJECT] @p varchar(20)as 
begin
	declare @count int = (select count (*) from SUBJECT);
	select * from SUBJECT where SUBJECT.PULPIT = @p;
end;
go

insert #SUBJECT exec [dbo].[PSUBJECT] @p = 'ТЛ';
insert #SUBJECT exec [dbo].[PSUBJECT] @p = 'ЛУ';

select * from #SUBJECT;

--4
go
create or alter procedure PAUDITORIUM_INSERT @a char(20), @n varchar(50), @c int = 0, @t char(10)
as 
declare @rc int = 1
begin try
	insert into AUDITORIUM(AUDITORIUM, AUDITORIUM_NAME, AUDITORIUM_CAPACITY, AUDITORIUM_TYPE)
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
exec @rc1 = PAUDITORIUM_INSERT @a = '111-1', @n = 'ЛБ-К', @c = 50, @t = '111-1';
print 'код ошибки : ' + cast(@rc1 as varchar(3)); 

select * from AUDITORIUM;

--5
go
create or alter procedure SUBJECT_REPORT @p char(10)
as declare @rc int = 0;
begin try
	declare @tv char(20), @t char(300) = '';
	declare sbj cursor for 
	select SUBJECT.SUBJECT from SUBJECT where SUBJECT.PULPIT = @p;
	if not exists(select SUBJECT.SUBJECT from SUBJECT where SUBJECT.PULPIT = @p)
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
   exec @rc1 = SUBJECT_REPORT @p = 'ИСиТ';
  -- exec @rc1 = SUBJECT_REPORT @p = 123;
   print 'Кол-во предметов: ' + cast(@rc1 as varchar(3));

--6
select * from AUDITORIUM;

go
create or alter procedure PAUDITORIUM_INSERTX @a char(20), @n varchar(50), @c int = 0, @t char(10), @tn VARCHAR(50)
as declare @rc int = 1
begin try
	set transaction isolation level serializable;
	begin tran

	INSERT INTO AUDITORIUM_TYPE (AUDITORIUM_TYPE, AUDITORIUM_TYPENAME)
    VALUES (@t, @tn);
	
	exec @rc = dbo.[PAUDITORIUM_INSERT] @a, @n, @c, @t;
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

go
declare @rc1 int;
exec @rc1 = PAUDITORIUM_INSERTX @a = '222-3', @n = 'ЛБ-К', @c = 25, @t = '222-3', @tn = 'Лабораторная';
print 'код ошибки: ' + cast(@rc1 as varchar(3));	
