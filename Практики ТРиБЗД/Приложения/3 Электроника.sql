CREATE DATABASE [МН_Электроника]
GO
USE [МН_Электроника]
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
GO
CREATE TABLE Покупатели (
  Код int IDENTITY NOT NULL,
  ФИО nvarchar(200) NOT NULL,
  Почта nvarchar(100) NOT NULL UNIQUE,
  Телефон nvarchar(40) NOT NULL,
  PRIMARY KEY (Код)
);

CREATE TABLE Категории (
  Код int IDENTITY NOT NULL,
  Название nvarchar(100) NOT NULL UNIQUE,
  PRIMARY KEY (Код)
);

CREATE TABLE Производители (
  Код int IDENTITY NOT NULL,
  Название nvarchar(100) NOT NULL UNIQUE,
  Страна nvarchar(40) NOT NULL,
  PRIMARY KEY (Код)
);

CREATE TABLE Склады (
  Код int IDENTITY NOT NULL,
  Адрес nvarchar(100) NOT NULL UNIQUE,
  PRIMARY KEY (Код)
);

CREATE TABLE Товары (
  Код int IDENTITY NOT NULL,
  Название nvarchar(200) NOT NULL,
  Артикул nvarchar(100) NOT NULL UNIQUE,
  Категория int NOT NULL REFERENCES Категории(Код),
  Цена decimal(12,2) NOT NULL CHECK (Цена >= 0),
  Бренд int NOT NULL REFERENCES Производители(Код),
  PRIMARY KEY (Код)
);
CREATE INDEX IX_Товары_Категория ON Товары(Категория);
CREATE INDEX IX_Товары_Бренд ON Товары(Бренд);
CREATE TABLE Заказы (
  Код int IDENTITY NOT NULL,
  Клиент int NOT NULL REFERENCES Покупатели(Код),
  Создан datetime2(0) NOT NULL,
  Адрес nvarchar(200) NOT NULL,
  Статус nvarchar(40) NOT NULL,
  PRIMARY KEY (Код)
);
CREATE INDEX IX_Заказы_Клиент ON Заказы(Клиент);
CREATE TABLE Позиции (
  Заказ int NOT NULL REFERENCES Заказы(Код),
  Товар int NOT NULL REFERENCES Товары(Код),
  Количество int NOT NULL CHECK (Количество > 0),
  ЦенаПродажи decimal(12,2) NOT NULL CHECK (ЦенаПродажи >= 0),
  PRIMARY KEY (Заказ, Товар)
);
CREATE INDEX IX_Позиции_Заказ ON Позиции(Заказ);
CREATE INDEX IX_Позиции_Товар ON Позиции(Товар);
CREATE TABLE Отзывы (
  Клиент int NOT NULL REFERENCES Покупатели(Код),
  Товар int NOT NULL REFERENCES Товары(Код),
  Оценка tinyint NOT NULL CHECK (Оценка BETWEEN 1 AND 5),
  Текст nvarchar(200) NOT NULL,
  PRIMARY KEY (Клиент, Товар)
);
CREATE INDEX IX_Отзывы_Клиент ON Отзывы(Клиент);
CREATE INDEX IX_Отзывы_Товар ON Отзывы(Товар);
CREATE TABLE Остатки (
  Склад int NOT NULL REFERENCES Склады(Код),
  Товар int NOT NULL REFERENCES Товары(Код),
  Количество int NOT NULL CHECK (Количество >= 0),
  PRIMARY KEY (Склад, Товар)
);
CREATE INDEX IX_Остатки_Склад ON Остатки(Склад);
CREATE INDEX IX_Остатки_Товар ON Остатки(Товар);
GO
INSERT Покупатели VALUES (N'Павлов Дмитрий',N'client1@example.org',N'+7 000 000-00-01'),
(N'Лебедева Анна',N'client2@example.org',N'+7 000 000-00-02'),
(N'Котов Артём',N'client3@example.org',N'+7 000 000-00-03'),
(N'Орлова Ирина',N'client4@example.org',N'+7 000 000-00-04');
INSERT Категории VALUES (N'Мыши'),(N'Клавиатуры'),(N'Мониторы');
INSERT Производители VALUES (N'Логика',N'Россия'),(N'Вектор',N'Россия'),(N'Спектр',N'Китай'); INSERT Склады VALUES (N'Москва, Лесная 5'),(N'Тула, Садовая 12');
INSERT Товары VALUES (N'Мышь проводная',N'Т001',1,600,1),
(N'Мышь беспроводная',N'Т002',1,1100,2),
(N'Клавиатура офисная',N'Т003',2,1800,1),
(N'Клавиатура игровая',N'Т004',2,3900,3),
(N'Монитор 24',N'Т005',3,10800,2),
(N'Монитор 27',N'Т006',3,16500,3);
INSERT Заказы VALUES (1,N'20261101',N'Тула, Мира 2',N'Получен'),
(2,N'20261102',N'Москва, Садовая 3',N'В доставке'),
(3,N'20261103',N'Тула, Ленина 10',N'Оформлен'),
(4,N'20261104',N'Москва, Кирова 12',N'Получен');
INSERT Позиции VALUES (1,1,2,600),(1,3,1,1800),(2,5,1,10800),(3,2,1,1100),(3,4,1,3900),(4,6,1,16500);
INSERT Отзывы VALUES (1,1,5,N'Удобная мышь'),(1,3,4,N'Тихие клавиши'),(4,6,5,N'Хорошая цветопередача'); INSERT Остатки VALUES (1,1,5),
(1,2,6),
(1,3,7),
(1,4,8),
(1,5,9),
(1,6,10),
(2,1,6),
(2,2,8),
(2,3,10),
(2,4,12),
(2,5,14),
(2,6,16);

COMMIT;
GO
