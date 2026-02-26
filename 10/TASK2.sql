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
while @count < 50000
	begin
		set @count = @count + 1;
		set @num = @num + 5;
insert into #TempTable(word, numb)
values ('wordwordword', @num);
end;

drop index #TempTable_NONCLY on #TempTable;
create index #TempTable_NONCLY on #TempTable(numb);

select * from #TempTable where id > 500 and numb < 1000;
select * from #TempTable order by id, word;
select * from #TempTable where id > 500 and numb = 5;