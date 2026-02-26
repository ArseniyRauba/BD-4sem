use X_MyBase;

select * from Indicators;
select * from Indicator_Values;
select * from Companies;

--select* from Indicators where Значение > 5000;
--create index #Value on Indicators(Значение) where Значение < 500000;
--select* from Indicators where Значение > 5000;

select* from Indicator_Values where Название_Показателя like'%Прибыль%';
create index #Name on Indicator_Values(Название_Показателя);
select* from Indicator_Values where Название_Показателя like'%Прибыль%';

select* from Companies where Банковские_Реквизиты like '%22%';
create index #Bank on Companies(Банковские_Реквизиты);

SELECT 'После создания' AS Этап, name AS [Индекс], avg_fragmentation_in_percent AS [Фрагментация (%)]
from sys.dm_db_index_physical_stats(DB_ID(N'tempdb'), OBJECT_ID(N'#TempTable'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id = ii.index_id where ii.name is not null; 

select* from Companies where Банковские_Реквизиты like '%22%';

alter index #Bank on Companies reorganize;

SELECT 'После реорганизации' AS Этап, name AS [Индекс], avg_fragmentation_in_percent AS [Фрагментация (%)]
from sys.dm_db_index_physical_stats(DB_ID(N'tempdb'), OBJECT_ID(N'#TempTable'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id = ii.index_id where ii.name is not null;

alter index #Bank on Companies rebuild with (online = off);

SELECT 'После перестройки' AS Этап, name AS [Индекс], avg_fragmentation_in_percent AS [Фрагментация (%)]
from sys.dm_db_index_physical_stats(DB_ID(N'tempdb'), OBJECT_ID(N'#TempTable'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id = ii.index_id where ii.name is not null; 

checkpoint;
DBCC dropcleanbuffers;
create clustered index #Indicators on Indicators(Название, Значение, Важность);
checkpoint;
DBCC dropcleanbuffers;

create index #Indicators_Importance on Indicators(Название) include (Важность);