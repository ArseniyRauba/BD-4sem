use X_MyBase

--1
select Indicators.Название, Indicator_Values.Название_Предприятия
from Indicators  inner join Indicator_Values
on Indicators.Название = Indicator_Values.Название_Показателя;

--2
select Indicators.Название, Indicator_Values.Название_Предприятия
from Indicators  inner join Indicator_Values
on Indicators.Название = Indicator_Values.Название_Показателя and Indicator_Values.Название_Показателя like '%Прибыль%';

--3
select i.Название, iv.Название_Показателя, c.Название,
case
when (i.Значение between 500000 and 1000000) then 'до 1000000'
when (i.Значение >100000) then 'больше 1000000'
end as Values_TEXT
from Indicator_Values iv inner join Indicators i on iv.Название_Показателя = i.Название
inner join Companies c on iv.Название_Предприятия = c.Название
where  i.Значение between 0 and 2000000;

--4
select iv.Название_Показателя, isnull (i.Значение, 000) as Значение
from Indicator_Values iv left outer join Indicators i on iv.Название_Показателя = i.Название

--5.1
select c.*, iv.*
from Companies c full outer join Indicator_Values iv on c.Название = iv.Название_Предприятия
where iv.Название_Предприятия is null;

--5.2
select c.*, iv.*
from Companies c full outer join Indicator_Values iv on c.Название = iv.Название_Предприятия
where c.Название is null;
--5.3
select c.*, iv.*
from Companies c full outer join Indicator_Values iv on c.Название = iv.Название_Предприятия
where  c.Название is not null and iv.Название_Предприятия is not null;
--6
select Companies.Название, Indicator_Values.Название_Показателя
from Companies cross join Indicator_Values
where Companies.Название = Indicator_Values.Название_Предприятия