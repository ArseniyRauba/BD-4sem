use X_MyBase;

--1
select iv.Название_Показателя, i.Важность,
max (i.Значение)[MAX],
avg(i.Значение)[AVG],
min(i.Значение)[MIN]
from Indicators i inner join Indicator_Values iv on i.Название = iv.Название_Показателя
group by i.Важность, iv.Название_Показателя;

--2
select iv.Название_Показателя, i.Важность,
max (i.Значение)[MAX],
avg(i.Значение)[AVG],
min(i.Значение)[MIN],
sum(i.Значение)[TOTAL],
count(Значение)[COUNT]
from Indicators i inner join Indicator_Values iv on i.Название = iv.Название_Показателя
group by i.Важность, iv.Название_Показателя;

--3
select *
from (select case when Значение between 1000000 and 2000000 then Значение
					end[ZNACHENIE], count(*) [AMOUNT]
	  from Indicators where Значение between 1000000 and 2000000
	  group by case when Значение between 1000000 and 2000000 then Значение end) as ZN
order by ZNACHENIE desc;

--4
select iv.Название_Показателя, i.Важность,
round(avg(cast(Значение as float(4))), 1)[AVG]
from Indicators i inner join Indicator_Values iv on i.Название = iv.Название_Показателя
group by i.Важность, iv.Название_Показателя;

--5
select iv.Название_Показателя, i.Важность,
round(avg(cast(Значение as float(4))), 1)[AVG]
from Indicators i inner join Indicator_Values iv on i.Название = iv.Название_Показателя
where i.Название like '%прибыль%'
group by i.Важность, iv.Название_Показателя;

--6
select iv.Название_Показателя, i.Важность,
avg(Значение)[AVG]
from Indicators i inner join Indicator_Values iv on i.Название = iv.Название_Показателя
where i.Название like '%аренда%'
group by i.Важность, iv.Название_Показателя;

--7
select iv.Название_Показателя,i.Важность,
count(*) [INDICATOR_COUNT]
from Indicators i inner join Indicator_Values iv ON i.Название = iv.Название_Показателя
group by iv.Название_Показателя, i.Важность
having 
    sum(case when i.Значение between 1000000 and 2000000 then 1 else 0 end) > 0
order by
    iv.Название_Показателя;