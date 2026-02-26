--use master;
--create database X_MyBase;

use X_MyBase
create table Companies(
	Название varchar(50) not null primary key,
	Банковские_Реквизиты varchar(50),
	Телефон varchar(20),
	Контактное_лицо varchar(255)
);

create table Indicators(
	Название varchar(50) not null primary key,
	Значение decimal(15,2),
	Важность varchar(50)
)

create table Indicator_Values(
	ID int not null primary key,
	Дата date,
	Название_Предприятия varchar(50),
	Название_Показателя varchar(50),
	FOREIGN KEY (Название_Предприятия) REFERENCES Companies(Название),
	FOREIGN KEY (Название_Показателя) REFERENCES Indicators(Название),
)

insert into Companies
values
('Завод №1', '1234567890', '+7-900-123-45-67', 'Иван Петров'),
('Фабрика Текстиль', '0987654321', '+7-911-987-65-43', 'Мария Иванова'),
('Пекарня "Хлебушек"', '5678901234', '+7-922-456-78-90', 'Андрей Смирнов'),
('ООО "МеталлПром"', '3456789012', '+7-933-321-54-76', 'Елена Коваль'),
('Ресторан "Вкусно"', '2345678901', '+7-944-789-12-34', 'Сергей Волков');

insert into Indicators
values
('Прибыль', 1500000.50, 'Высокая'),
('Себестоимость', 750000.00, 'Средняя'),
('Выручка', 3200000.00, 'Высокая'),
('Расходы на сырье', 500000.75, 'Средняя'),
('Затраты на персонал', 600000.25, 'Низкая');

insert into Indicator_Values
values
(1,'2024-01-01', 'Завод №1', 'Прибыль'),
(2,'2024-01-02', 'Фабрика Текстиль', 'Себестоимость'),
(3,'2024-01-03', 'Пекарня "Хлебушек"', 'Выручка'),
(4,'2024-01-04', 'ООО "МеталлПром"', 'Расходы на сырье'),
(5,'2024-01-05', 'Ресторан "Вкусно"', 'Затраты на персонал');

select Значение from Indicators where Значение > 75000.00;
update Indicators set Значение = 500 where Название = 'Прибыль';

alter table Companies add Город nvarchar default 'Минск';
alter table Companies drop Город;

------------------------------------------------------------------------
--CREATE DATABASE X_MyBase
--ON PRIMARY
--( NAME = N'R_MyBase_mdf', FILENAME = N'd:\Users\ggsen\Рабочий стол\4 сем\Базы данных\3\R_MyBase_mdf.mdf', 
--  SIZE = 10240KB, MAXSIZE = UNLIMITED, FILEGROWTH = 1024KB),
--FILEGROUP FG1
--( NAME = N'R_MyBase_fg1_1', FILENAME = N'd:\Users\ggsen\Рабочий стол\4 сем\Базы данных\3\R_MyBase_fg1_1.ndf', 
--  SIZE = 10240KB, MAXSIZE = 1GB, FILEGROWTH = 25%),
--( NAME = N'R_MyBase_fg1_2', FILENAME = N'd:\Users\ggsen\Рабочий стол\4 сем\Базы данных\3\R_MyBase_fg1_2.ndf', 
--  SIZE = 10240KB, MAXSIZE = 1GB, FILEGROWTH = 25%)
--LOG ON
--( NAME = N'R_MyBase_log', FILENAME = N'd:\Users\ggsen\Рабочий стол\4 сем\Базы данных\3\R_MyBase_log.ldf', 
--  SIZE = 10240KB, MAXSIZE = 2048GB, FILEGROWTH = 10%);
--GO

--USE X_MyBase;
--GO

--CREATE TABLE Companies(
--    Название VARCHAR(50) NOT NULL PRIMARY KEY,
--    Банковские_Реквизиты VARCHAR(50),
--    Телефон VARCHAR(20),
--    Контактное_лицо VARCHAR(255)
--) ON FG1;
--GO

--CREATE TABLE Indicators(
--    Название VARCHAR(50) NOT NULL PRIMARY KEY,
--    Значение DECIMAL(15,2),
--    Важность VARCHAR(50)
--) ON FG1;
--GO

--CREATE TABLE Indicator_Values(
--    ID INT NOT NULL PRIMARY KEY,
--    Дата DATE,
--    Название_Предприятия VARCHAR(50),
--    Название_Показателя VARCHAR(50),
--    FOREIGN KEY (Название_Предприятия) REFERENCES Companies(Название),
--    FOREIGN KEY (Название_Показателя) REFERENCES Indicators(Название)
--) ON FG1;
--GO

--insert into Companies
--values
--('Завод №1', '1234567890', '+7-900-123-45-67', 'Иван Петров'),
--('Фабрика Текстиль', '0987654321', '+7-911-987-65-43', 'Мария Иванова'),
--('Пекарня "Хлебушек"', '5678901234', '+7-922-456-78-90', 'Андрей Смирнов'),
--('ООО "МеталлПром"', '3456789012', '+7-933-321-54-76', 'Елена Коваль'),
--('Ресторан "Вкусно"', '2345678901', '+7-944-789-12-34', 'Сергей Волков');

--insert into Indicators
--values
--('Прибыль', 1500000.50, 'Высокая'),
--('Себестоимость', 750000.00, 'Средняя'),
--('Выручка', 3200000.00, 'Высокая'),
--('Расходы на сырье', 500000.75, 'Средняя'),
--('Затраты на персонал', 600000.25, 'Низкая');

--insert into Indicator_Values
--values
--(1,'2024-01-01', 'Завод №1', 'Прибыль'),
--(2,'2024-01-02', 'Фабрика Текстиль', 'Себестоимость'),
--(3,'2024-01-03', 'Пекарня "Хлебушек"', 'Выручка'),
--(4,'2024-01-04', 'ООО "МеталлПром"', 'Расходы на сырье'),
--(5,'2024-01-05', 'Ресторан "Вкусно"', 'Затраты на персонал');