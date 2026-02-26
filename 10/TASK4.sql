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

select numb from #TempTable where numb between 1 and 1000;
select numb from #TempTable where numb > 1000 and numb < 3000;
select numb from #TempTable where numb = 4000;

create index #TempTable3 on #TempTable(numb) where (numb > 1000 and numb < 5000);
select numb from #TempTable where numb between 1 and 1000;
select numb from #TempTable where numb > 1000 and numb < 3000;
select numb from #TempTable where numb = 4000;