use X_MyBase;

--1
select iv.Название_Показателя, i.Значение
from Indicator_Values iv, Indicators i
where iv.Название_Показателя like '%прибыль%'
group by iv.Название_Показателя, i.Значение;

select iv.Название_Показателя, i.Значение
from Indicator_Values iv, Indicators i
where iv.Название_Показателя like '%прибыль%'
group by 
rollup (iv.Название_Показателя, i.Значение);

--2
select iv.Название_Показателя, i.Значение
from Indicator_Values iv, Indicators i
where iv.Название_Показателя like '%прибыль%'
group by 
cube (iv.Название_Показателя, i.Значение);

--3
select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-05'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность
union
select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-08'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность;

select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-05'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность
union all
select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-08'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность;

--4
select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-05'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность
intersect
select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-08'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность;

--5
select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-05'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность
except
select iv.Название_Предприятия, iv.Название_Показателя, i.Важность
from Indicator_Values iv, Indicators i
where iv.Дата > '2024-01-08'
group by iv.Название_Предприятия, iv.Название_Показателя, i.Важность;
