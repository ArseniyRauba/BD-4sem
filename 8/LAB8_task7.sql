use X_MyBase;
go

--1
create view [Индикаторы]
as select i.Название, i.Важность
from Indicators i;
go

--2
create view [COUNT]
as select i.Важность,
count(iv.Название_Показателя)[NAMES]
from Indicator_Values iv join Indicators i on iv.Название_Показателя = i.Название;
go

--3
create view [More_than]
as select i.Название, i.Значение
from Indicators i
where i.Значение > 1000000;
go

--4
create view [More_than_1kk]
as select i.Название, i.Значение
from Indicators i
where i.Значение > 1000000
with check option;
go

--5
create view [Sorted]
as select top 150 i.Значение, i.Название, i.Важность
from Indicators i
order by i.Значение;
go

--6
alter view [COUNT] with schemabinding
as select i.Важность,
count(iv.Название_Показателя)[NAMES]
from dbo.Indicator_Values iv join dbo.Indicators i on iv.Название_Показателя = i.Название
group by i.Важность;
go
