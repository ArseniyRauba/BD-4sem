use X_MyBase;

--1
go
create function COUNT_INDICATORS(@importance varchar(20)) returns int as
begin
declare @rc int = 0;
set @rc = (select count(i.Название)
			from Indicator_Values iv join Indicators i on iv.Название_Показателя = i.Название
			where i.Важность = @importance);
return @rc;
end;
go

declare @importance varchar(20) = 'Средняя';
declare @ex1 int = dbo.COUNT_INDICATORS(@importance);
print 'количество индикаторов ' + @importance + ': '+ cast(@ex1 as varchar(2));

go
alter function COUNT_INDICATORS(@importance varchar(20), @name varchar(20) = null) returns int as
begin 
declare @rc int = 0;
set @rc = (select count(i.Название)
			from Indicator_Values iv join Indicators i on iv.Название_Показателя = i.Название
			where i.Важность = @importance and iv.Название_Предприятия like @name);
return @rc;
end;
go

select dbo.COUNT_INDICATORS('Средняя','Расходы') as counе_indicators;

--2
go
create function FIndicaros(@importance varchar(20)) returns varchar(300) as
begin
declare @tv varchar(100);
declare @t varchar(300) = 'индикаторы: ';
declare Pcursor cursor local static 
for select i.Название from Indicator_Values iv join Indicators i on iv.Название_Показателя = i.Название
			where i.Важность = @importance
open Pcursor;
fetch Pcursor into @tv;
while @@FETCH_STATUS = 0
begin
	set @t = @t + ', ' + rtrim(@tv);
	fetch Pcursor into @tv;
end;
 CLOSE Pcursor;
    DEALLOCATE Pcursor;
return @t;
end;
go

select Indicators.Название, dbo.FIndicaros(Indicators.Название)
from Indicators;

--3
go
create function IVFACE (@fac varchar(20), @pul varchar(20)) returns table
as return
select c.Контактное_лицо, i.Название 
from Companies c join Indicator_Values iv on c.Название = iv.Название_Предприятия join Indicators i on iv.Название_Показателя = i.Название
where c.Контактное_лицо= isnull(@fac, c.Контактное_лицо) and i.Название = isnull(@pul, i.Название);
go

select * from dbo.IVFACE(NULL, NULL);
select * from dbo.IVFACE('Ольга Семенова', NULL);
select * from dbo.IVFACE(NULL, 'Выручка');

--4
go
create function Indicators(@pul varchar(20)) returns int
as
begin
declare @rc int = (select count(i.Название)
from Indicator_Values iv join Indicators i on iv.Название_Показателя = i.Название
where i.Название = isnull(@pul, i.Название));
return @rc;
end;
go