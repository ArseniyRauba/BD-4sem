use X_MyBase;
--1
declare @str char(100), @final char(500) = '';
declare names cursor for select Название
							from Indicators
							where Важность like 'Средняя';
open names
fetch names into @str;
print 'Индикаторы';
while @@FETCH_STATUS = 0
	begin
		set @final = rtrim(@str) + ', '+@final;
		fetch names into @str;
	end;
print @final;
close names;
go

--2
declare names cursor local for select Название
							from Indicators
							where Важность like 'Средняя';

declare @str char(100), @final char(500) = '';
open names
fetch names into @str;
print 'Индикаторы1';
while @@FETCH_STATUS = 0
	begin
		set @final = rtrim(@str) + ', '+@final;
		fetch names into @str;
	end;
print @final;
go

declare @str1 char(100), @final1 char(500) = '';
open names
fetch names into @str1;
print 'Индикаторы2';
while @@FETCH_STATUS = 0
	begin
		set @final1 = rtrim(@str1) + ', '+ @final1;
		fetch names into @str1;
	end;
print @final1;
close names;
go

declare namesGL cursor global for select Название
							from Indicators
							where Важность like 'Средняя';

declare @str char(100), @final char(500) = '';
open namesGL
fetch namesGL into @str;
print 'Индикаторы1';
while @@FETCH_STATUS = 0
	begin
		set @final = rtrim(@str) + ', '+@final;
		fetch namesGL into @str;
	end;
print @final;
go

declare @str1 char(100), @final1 char(500) = '';
open namesGL
fetch namesGL into @str1;
print 'Индикаторы2';
while @@FETCH_STATUS = 0
	begin
		set @final1 = rtrim(@str1) + ', '+ @final1;
		fetch namesGL into @str1;
	end;
print @final1;
go

--3
declare names cursor local static for select Название
							from Indicators
							where Важность like 'Средняя';

declare @str char(100), @final char(500) = '';
open names
fetch names into @str;
insert Indicators(Название,Значение,Важность) values ('Name', '3500', 'Средняя');
print 'Индикаторы1';
while @@FETCH_STATUS = 0
	begin
		set @final = rtrim(@str) + ', '+@final;
		fetch names into @str;
	end;
print @final;
go

declare namesDynamic cursor local dynamic for select Название
							from Indicators
							where Важность like 'Средняя';
declare @str1 char(100), @final1 char(500) = '';
open namesDynamic
fetch namesDynamic into @str1;
insert Indicators(Название,Значение,Важность) values ('Name', '3500', 'Средняя');
print 'Индикаторы2';
while @@FETCH_STATUS = 0
	begin
		set @final1 = rtrim(@str1) + ', '+ @final1;
		fetch namesDynamic into @str1;
	end;
print @final1;
close namesDynamic;
go

--4
declare @row_num int, @indicator_name char(100);
declare scroll_cursor cursor local dynamic scroll
for 
    select 
        row_number() over (order by Название) as row_num,
        Название
    from Indicators
    where Важность like 'Средняя';

open scroll_cursor;
fetch first from scroll_cursor into @row_num, @indicator_name;
print 'первая строка      : ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);

fetch next from scroll_cursor into @row_num, @indicator_name;
print 'следующая строка   : ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);

fetch last from scroll_cursor into @row_num, @indicator_name;
print 'последняя строка   : ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);

fetch prior from scroll_cursor into @row_num, @indicator_name;
print 'предыдущая строка  : ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);

fetch absolute 2 from scroll_cursor into @row_num, @indicator_name;
print 'абсолютная 2 строка: ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);

fetch absolute -3 from scroll_cursor into @row_num, @indicator_name;
print '3-я строка от конца: ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);

fetch relative 2 from scroll_cursor into @row_num, @indicator_name;
print '2 строки вперед    : ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);

fetch relative -1 from scroll_cursor into @row_num, @indicator_name;
print '1 строка назад     : ' + cast(@row_num as varchar(3)) + ' ' + rtrim(@indicator_name);
close scroll_cursor;
deallocate scroll_cursor;

--5
declare values_cursor cursor 
for 
    select Название
    from Indicators
    where Значение > 500000
    for update;

declare @indicator_name1 varchar(100);
declare @update_count int = 0;

open values_cursor;
fetch next from values_cursor into @indicator_name1;
while @@fetch_status = 0
begin
    update Indicators
    set Значение = Значение * 1.1
    where current of values_cursor;    
    set @update_count = @update_count + 1;
    print 'Обновлен показатель: ' + @indicator_name1 + ' (увеличен на 10%)';
    fetch next from values_cursor into @indicator_name1;
end;

print 'Всего обновлено показателей: ' + cast(@update_count as varchar);
close values_cursor;
deallocate values_cursor;
go

declare values_del_cursor cursor 
for 
    select Название
    from Indicators
    where Значение > 500000
    for update;
declare @delete_count int = 0;

open values_del_cursor;
fetch next from values_del_cursor into @indicator_name1;
while @@fetch_status = 0
begin
    delete from Indicators
    where current of values_del_cursor;  
    set @delete_count = @delete_count + 1;
    print 'Удален показатель: ' + @indicator_name1;   
    fetch next from values_del_cursor into @indicator_name1;
end;

print 'Всего удалено показателей: ' + cast(@delete_count as varchar);
close values_del_cursor;
deallocate values_del_cursor;

--6
update Indicators
set Значение = Значение * 1.1
where Значение > 500000;
print 'Все показатели >500000 увеличены на 10% (без курсора)';
go

delete from Indicators
where Значение > 500000;
print 'Все показатели >500000 удалены (без курсора)';