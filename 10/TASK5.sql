drop table #TempTable;
create table #TempTable
(
id int IDENTITY(1,1) primary key, 
word varchar(50),
numb int
);

declare @count int = 0;
declare @num int = 0;
set nocount on;

while @count < 100000
	begin
		set @count = @count + 1;
		set @num = @num + 5;
insert into #TempTable(word, numb)
values ('wordwordword', @num);
end;

drop index #TempTable5 on #TempTable;
create index #TempTable5 on #TempTable(numb);

SELECT 'После создания' AS Этап, name AS [Индекс], avg_fragmentation_in_percent AS [Фрагментация (%)]
from sys.dm_db_index_physical_stats(DB_ID(N'tempdb'), OBJECT_ID(N'#TempTable'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id = ii.index_id where ii.name is not null; 

delete from #TempTable WHERE numb % 2 = 0;
declare @j int = 100000;
while @j < 150000
begin
    insert #TempTable(numb, word)
    values(cast(rand()*200000 as int), concat('word', @j));
    set @j = @j + 1;
end;

SELECT 'После фрагментации' AS Этап, name AS [Индекс], avg_fragmentation_in_percent AS [Фрагментация (%)]
from sys.dm_db_index_physical_stats(DB_ID(N'tempdb'), OBJECT_ID(N'#TempTable'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id = ii.index_id where ii.name is not null; 

alter index #TempTable5 on #TempTable reorganize;

SELECT 'После реорганизации' AS Этап, name AS [Индекс], avg_fragmentation_in_percent AS [Фрагментация (%)]
from sys.dm_db_index_physical_stats(DB_ID(N'tempdb'), OBJECT_ID(N'#TempTable'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id = ii.index_id where ii.name is not null; 

alter index #TempTable5 on #TempTable rebuild with (online = off);

SELECT 'После перестройки' AS Этап, name AS [Индекс], avg_fragmentation_in_percent AS [Фрагментация (%)]
from sys.dm_db_index_physical_stats(DB_ID(N'tempdb'), OBJECT_ID(N'#TempTable'), null, null, null) ss
join sys.indexes ii on ss.object_id = ii.object_id and ss.index_id = ii.index_id where ii.name is not null; 
