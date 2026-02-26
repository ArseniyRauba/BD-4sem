set transaction isolation level repeatable read;
begin transaction
--t1
insert TEACHER values ('ТТТ', 'Тест Тест Тест', 'м', 'ОХ');
commit;
--t2
rollback;