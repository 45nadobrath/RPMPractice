CREATE DATABASE [МН_Сотрудники]
GO
USE [МН_Сотрудники]
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
GO
CREATE TABLE Исходная(ТабНомер int, Месяц date, ФИО nvarchar(60), Должность nvarchar(40), Оклад int, Норма int, Факт int, Премия decimal(10,2), PRIMARY KEY(ТабНомер,Месяц));
INSERT Исходная VALUES
(1,'20260101',N'Орлов А. В.',N'Сборщик',60000,100,115,9000),
(1,'20260201',N'Орлов А. В.',N'Сборщик',60000,100,105,3000),
(2,'20260101',N'Волкова М. О.',N'Упаковщик',48000,200,190,0),
(3,'20260101',N'Белов И. А.',N'Сборщик',60000,100,110,6000);
CREATE TABLE Первая(ТабНомер int, Месяц date, Фамилия nvarchar(40), И1 nchar(1), И2 nchar(1), Должность nvarchar(40), Оклад int, Норма int, Факт int, PRIMARY KEY(ТабНомер,Месяц));
INSERT Первая SELECT ТабНомер,Месяц,LEFT(ФИО,CHARINDEX(' ',ФИО)-1),LEFT(RIGHT(ФИО,5),1),LEFT(RIGHT(ФИО,2),1),Должность,Оклад,Норма,Факт FROM Исходная;
CREATE TABLE Персонал2(ТабНомер int PRIMARY KEY, Фамилия nvarchar(40), И1 nchar(1), И2 nchar(1), Должность nvarchar(40), Оклад int, Норма int);
INSERT Персонал2 SELECT DISTINCT ТабНомер,Фамилия,И1,И2,Должность,Оклад,Норма FROM Первая;
CREATE TABLE Выработка2(ТабНомер int REFERENCES Персонал2, Месяц date, Факт int, PRIMARY KEY(ТабНомер,Месяц));
INSERT Выработка2 SELECT ТабНомер,Месяц,Факт FROM Первая;
CREATE TABLE Должности(Код int IDENTITY PRIMARY KEY, Должность nvarchar(40) UNIQUE NOT NULL, Оклад int NOT NULL CHECK(Оклад>0), Норма int NOT NULL CHECK(Норма>0));
INSERT Должности SELECT DISTINCT Должность,Оклад,Норма FROM Персонал2;
CREATE TABLE Сотрудники(ТабНомер int PRIMARY KEY, Фамилия nvarchar(40) NOT NULL, И1 nchar(1), И2 nchar(1), Код int NOT NULL REFERENCES Должности);
INSERT Сотрудники SELECT ТабНомер,Фамилия,И1,И2,Код FROM Персонал2 p JOIN Должности d ON p.Должность=d.Должность;
CREATE TABLE Выработка(ТабНомер int REFERENCES Сотрудники, Месяц date, Факт int NOT NULL CHECK(Факт>=0), PRIMARY KEY(ТабНомер,Месяц));
INSERT Выработка SELECT * FROM Выработка2;
GO
COMMIT;
GO
-- Исходная таблица
SELECT * FROM Исходная;
GO
-- 1НФ
SELECT * FROM Первая;
GO
-- 2НФ
SELECT * FROM Персонал2;
GO
-- 2НФ. Выработка
SELECT * FROM Выработка2;
GO
-- 3НФ. Должности
SELECT * FROM Должности;
GO
-- 3НФ. Сотрудники
SELECT * FROM Сотрудники;
GO
-- 3НФ. Выработка
SELECT * FROM Выработка;
GO
-- 3НФ. Расчёт премии
SELECT с.Фамилия, в.Месяц, д.Оклад, д.Норма, в.Факт,
  CAST(IIF(Факт > Норма, Оклад * 1.0 * (Факт - Норма) / Норма, 0)
       AS decimal(10,2)) AS Премия
FROM Сотрудники с JOIN Выработка в ON в.ТабНомер = с.ТабНомер
JOIN Должности д ON д.Код = с.Код ORDER BY с.ТабНомер, в.Месяц;
GO
