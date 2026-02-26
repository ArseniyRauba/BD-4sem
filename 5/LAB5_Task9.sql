use X_MyBase

--1
select distinct Companies.Название, Indicator_Values.Название_Показателя
from Companies, Indicator_Values, Indicators
where Indicator_Values.Название_Предприятия = Companies.Название
and Indicator_Values.Название_Показателя = Indicators.Название
and Значение in (select Значение from Indicators where Значение > 700000);
 
--2
select distinct Companies.Название, Indicator_Values.Название_Показателя
from Companies 
inner join Indicator_Values on Companies.Название = Indicator_Values.Название_Предприятия
inner join Indicators on Indicator_Values.Название_Показателя = Indicators.Название
inner join(select Значение 
			from Indicators 
			where Значение > 700000) as Val on Indicators.Значение = Val.Значение;

--3
select distinct Companies.Название, Indicator_Values.Название_Показателя
from Companies
inner join Indicator_Values on Companies.Название = Indicator_Values.Название_Предприятия
inner join Indicators on Indicator_Values.Название_Показателя = Indicators.Название
where Значение > 700000;

--4
select *
from Indicator_Values, Indicators
where Значение = (select top (1) Значение
					from Indicator_Values
					where Indicator_Values.Название_Показателя = Indicators.Название
					order by Значение desc)
order by Значение desc;

--5
select Indicator_Values.Название_Показателя
from Indicator_Values
where not exists (select *
				 from Indicators
				 where Indicators.Название like '%Прибыль%' and Indicator_Values.Название_Показателя = Indicators.Название);

--6
select top 1
(select avg (Значение) from Indicators where Значение > 500000)[>50000],
(select avg (Значение) from Indicators where Значение < 500000)[<500000]
from Indicators;

--7
select Indicators.Название, Indicators.Значение
from Indicators
where Indicators.Значение >=all (select Indicators.Значение 
								from Indicators 
								where Indicators.Название like '%Прибыль%');

--8
select Indicators.Название, Indicators.Значение
from Indicators
where Indicators.Значение >any (select Indicators.Значение 
								from Indicators 
								where Indicators.Название like '%Прибыль%');