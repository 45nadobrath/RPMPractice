CREATE DATABASE [DB_BOOKS] COLLATE Cyrillic_General_CI_AS
GO
USE [DB_BOOKS]
GO
/****** Object:  Table [dbo].[Авторы]    Script Date: 14.08.2022 19:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Авторы](
	[Код] [int] NOT NULL,
	[Автор] [nvarchar](30) NULL,
	[ДеньРождения] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Издательства]    Script Date: 14.08.2022 19:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Издательства](
	[Код] [int] NOT NULL,
	[Издательство] [nvarchar](30) NULL,
	[Город] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Книги]    Script Date: 14.08.2022 19:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Книги](
	[Код] [int] NOT NULL,
	[Наименование] [nvarchar](100) NULL,
	[КодАвтора] [int] NULL,
	[КолСтраниц] [int] NULL,
	[КодИздательства] [int] NULL,
 CONSTRAINT [PK__Книги__AE76132E90FFAABD] PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Поставки]    Script Date: 14.08.2022 19:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Поставки](
	[Код] [int] NOT NULL,
	[КодКниги] [int] NULL,
	[ДатаЗаказа] [datetime] NULL,
	[КодПоставщика] [int] NULL,
	[ТипПоставки] [nvarchar](7) NULL,
	[Цена] [decimal](18, 2) NULL,
	[Количество] [int] NULL,
 CONSTRAINT [PK__Покупки__AE76132EDA2B1BAC] PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Поставщики]    Script Date: 14.08.2022 19:59:40 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Поставщики](
	[Код] [int] NOT NULL,
	[Менеджер] [nvarchar](30) NULL,
	[НаимКомпании] [nvarchar](20) NULL,
	[Адрес] [nvarchar](100) NULL,
	[Телефон] [bigint] NULL,
	[ИНН] [nvarchar](12) NULL,
PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (1, N'Сенкевич Алексей Валентинович', CAST(N'1970-05-14T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (2, N'Перлова Ольга Ниловна', CAST(N'1963-07-05T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (3, N'Спирина Марина Савельевна', CAST(N'1980-11-25T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (4, N'Баринов Валерий Викторович', CAST(N'1960-08-17T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (5, N'Федорова Галина Николаевна', CAST(N'1988-01-25T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (6, N'Поколодина Елена Владиславна', CAST(N'1987-03-03T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (7, N'Марина Дяченко', CAST(N'1977-09-08T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (8, N'Джо Аберкромби', CAST(N'1997-09-04T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (9, N'Робин Хобб', CAST(N'1963-07-14T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (10, N'Василий Головачёв', CAST(N'1948-06-21T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (11, N'Айзек Азимов', CAST(N'1920-01-02T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (12, N'Филип К. Дик', CAST(N'1960-10-06T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (13, N'Ник Перумов', CAST(N'1963-11-21T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (14, N'Роджер Желязны', CAST(N'1937-01-05T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (15, N'Валентина Савенко', CAST(N'1975-12-12T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (16, N'Грегори Д.', CAST(N'1955-11-21T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (17, N'Прайс М.', CAST(N'1955-09-28T00:00:00.000' AS DateTime))
INSERT [dbo].[Авторы] ([Код], [Автор], [ДеньРождения]) VALUES (18, N'Амини К.', CAST(N'1978-08-17T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[Издательства] ([Код], [Издательство], [Город]) VALUES (1, N'Издательский центр "Академия"', N'Москва')
INSERT [dbo].[Издательства] ([Код], [Издательство], [Город]) VALUES (2, N'Издательская группа ЭКСМО', N'Москва')
INSERT [dbo].[Издательства] ([Код], [Издательство], [Город]) VALUES (3, N'Издательство Питер', N'Санкт-Питербкрг')
GO
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (1, N'Проектирование и разработка информационной системы', 2, 256, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (2, N'Стандартизация, сертификация и технических средств', 2, 208, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (3, N'Соадминистрирование баз данных и серверов', 2, 288, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (4, N'Архитектура ЭВМ и вычислительные системы', 1, 240, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (5, N'Архитектура аппаратных средств', 1, 240, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (6, N'Дискретная математика', 3, 368, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (7, N'Теория вероятностей и математическая статика', 3, 192, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (8, N'Дискретная математика. Сборник задач', 3, 288, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (9, N'Компьютерные сети', 4, 192, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (10, N'Разработка и администрирование баз данных', 5, 320, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (11, N'Основы проектирования баз данных', 5, 224, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (12, N'Устройство и функционирование информационой системы', 5, 256, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (13, N'Технология разработки программных продукта', 5, 192, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (14, N'Разработка, администрирование и защита баз данных', 5, 288, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (15, N'Сопровождение информационных систем', 5, 320, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (16, N'Ревьюирование программных модулей', 6, 208, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (17, N'Разработка дизайна веб-приложений', 6, 256, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (18, N'Менеджмент информационного контента', 6, 144, 1)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (19, N'Солнечный круг', 7, 352, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (20, N'Луч', 7, 384, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (21, N'Море Осколков. Трилогия', 8, 724, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (22, N'Первый закон. Трилогия', 8, 568, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (23, N'Трилогия о королевском убийце', 9, 1296, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (24, N'Лесной маг', 9, 784, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (25, N'Я вас предупредил', 10, 976, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (26, N'Человек боя', 10, 496, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (27, N'Чёрный человек', 10, 864, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (28, N'Норби', 11, 800, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (29, N'Я, робот', 11, 320, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (30, N'Космические течения', 11, 320, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (31, N'Электронная книга «Бесконечность не предел"', 10, 800, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (32, N'Вспомнить все', 12, 1360, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (33, N'Обман Инкорпорэйтед', 12, 830, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (34, N'Гибель Богов. Трилогия', 13, 1200, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (35, N'Кольцо Тьмы', 13, 992, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (36, N'Хроники Амбера', 14, 1280, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (37, N'Карты Судьбы', 14, 288, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (38, N'Настоящий дракон', 15, 384, 2)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (39, N'Игровой движок. Программирование и внутреннее устройство', 16, 1136, 3)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (40, N'C# 9 и .NET 5. Разработка и оптимизация', 17, 832, 3)
INSERT [dbo].[Книги] ([Код], [Наименование], [КодАвтора], [КолСтраниц], [КодИздательства]) VALUES (41, N'Экстремальный Cи. Параллелизм, ООП и продвинутые возможности', 18, 752, 3)
GO
INSERT [dbo].[Поставщики] ([Код], [Менеджер], [НаимКомпании], [Адрес], [Телефон], [ИНН]) VALUES (1, N'Пупков А.Н.', N'ООО "Карамболь"', N'г.Москва, Проезной переулок, 12', 89204564477, N'124511545445')
INSERT [dbo].[Поставщики] ([Код], [Менеджер], [НаимКомпании], [Адрес], [Телефон], [ИНН]) VALUES (2, N'Карпос И.С.', N'ООО "Кракен"', N'г.Рязань, проезд Шабулина, 2', NULL, N'454154845411')
INSERT [dbo].[Поставщики] ([Код], [Менеджер], [НаимКомпании], [Адрес], [Телефон], [ИНН]) VALUES (3, N'Васильев А.Н.', N'ИП Васильев А.Н.', N'г.Рязань, ул. Промышленная, д.22, офис 310', 331554, N'451475415474')
INSERT [dbo].[Поставщики] ([Код], [Менеджер], [НаимКомпании], [Адрес], [Телефон], [ИНН]) VALUES (4, N'Кукушкин А.А.', N'ООО "Книги тут"', N'г.Пермь, ул. Космонавтов, д.34, офис 4', NULL, N'154154784512')
INSERT [dbo].[Поставщики] ([Код], [Менеджер], [НаимКомпании], [Адрес], [Телефон], [ИНН]) VALUES (5, N'Павлов А.П.', N'ООО "Книжный мир"', N'г.Рязань, ул. Циалковского, д.10', 720512, N'44454544444')
GO
ALTER TABLE [dbo].[Поставки] ADD  CONSTRAINT [DF_Поставки_ТипПоставки]  DEFAULT (N'Опт') FOR [ТипПоставки]
GO
ALTER TABLE [dbo].[Книги]  WITH CHECK ADD  CONSTRAINT [FK__Книги__КодАвтора__286302EC] FOREIGN KEY([КодАвтора])
REFERENCES [dbo].[Авторы] ([Код])
GO
ALTER TABLE [dbo].[Книги] CHECK CONSTRAINT [FK__Книги__КодАвтора__286302EC]
GO
ALTER TABLE [dbo].[Книги]  WITH CHECK ADD  CONSTRAINT [FK__Книги__КодИздате__29572725] FOREIGN KEY([КодИздательства])
REFERENCES [dbo].[Издательства] ([Код])
GO
ALTER TABLE [dbo].[Книги] CHECK CONSTRAINT [FK__Книги__КодИздате__29572725]
GO
ALTER TABLE [dbo].[Поставки]  WITH CHECK ADD  CONSTRAINT [FK__Покупки__КодКниг__2E1BDC42] FOREIGN KEY([КодКниги])
REFERENCES [dbo].[Книги] ([Код])
GO
ALTER TABLE [dbo].[Поставки] CHECK CONSTRAINT [FK__Покупки__КодКниг__2E1BDC42]
GO
ALTER TABLE [dbo].[Поставки]  WITH CHECK ADD  CONSTRAINT [FK__Покупки__КодПост__2F10007B] FOREIGN KEY([КодПоставщика])
REFERENCES [dbo].[Поставщики] ([Код])
GO
ALTER TABLE [dbo].[Поставки] CHECK CONSTRAINT [FK__Покупки__КодПост__2F10007B]
GO
ALTER TABLE [dbo].[Поставки]  WITH CHECK ADD  CONSTRAINT [CK_Поставки] CHECK  (([ТипПоставки]='Опт' OR [ТипПоставки]='Розница'))
GO
ALTER TABLE [dbo].[Поставки] CHECK CONSTRAINT [CK_Поставки]
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Опт или Розница' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Поставки', @level2type=N'COLUMN',@level2name=N'ТипПоставки'
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Опт или Розница' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Поставки', @level2type=N'CONSTRAINT',@level2name=N'CK_Поставки'
GO
INSERT Издательства VALUES (4,N'МИФ',N'Москва');
INSERT Авторы(Код,Автор) VALUES (19,N'Джейн Остен'),(20,N'Шарлотта Бронте'),(21,N'Эмили Бронте'),(22,N'Луиза Мэй Олкотт'),(23,N'Оскар Уайльд'),(24,N'Мэри Шелли'),(25,N'Брэм Стокер');
INSERT Книги VALUES
(42,N'Гордость и предубеждение',19,480,4),
(43,N'Эмма',19,576,4),
(44,N'Чувство и чувствительность',19,416,4),
(45,N'Джейн Эйр',20,640,4),
(46,N'Грозовой перевал',21,416,4),
(47,N'Маленькие женщины',22,384,4),
(48,N'Портрет Дориана Грея',23,320,4),
(49,N'Франкенштейн',24,320,4),
(50,N'Дракула',25,512,4),
(51,N'Доводы рассудка',19,256,4);

INSERT Поставщики(Код,Менеджер,НаимКомпании,Адрес) VALUES
(6,N'Белов А.А.',N'ООО "Литера"',N'Москва, ул. Лесная, 1'),
(7,N'Орлов Н.А.',N'ООО "Парус"',N'Рязань, ул. Мира, 2'),
(8,N'Юдина В.Н.',N'ООО "Строка"',N'Тула, ул. Советская, 7'),
(9,N'Зотов О.К.',N'ООО "Том"',N'Москва, ул. Полевая, 10'),
(10,N'Попов Д.О.',N'ООО "Лист"',N'Пермь, ул. Садовая, 6');
-- Гордость и предубеждение, 618 руб. https://www.mann-ivanov-ferber.ru/catalog/product/gordost-i-predubezdenie/   https://www.chitai-gorod.ru/product/gordost-i-predubezhdenie-vechnye-istorii-young-adult-3021932
-- Эмма, 745 руб. https://www.mann-ivanov-ferber.ru/catalog/product/emma/   https://www.chitai-gorod.ru/product/emma-3038980
-- Чувство и чувствительность, 725 руб. https://www.mann-ivanov-ferber.ru/catalog/product/cuvstvo-i-cuvstvitelnost-vecnye-istorii/   https://www.chitai-gorod.ru/product/cuvstvo-i-cuvstvitel-nost-vecnye-istorii-3112742
-- Джейн Эйр, 775 руб. https://www.mann-ivanov-ferber.ru/catalog/product/dzein-eir/   https://www.chitai-gorod.ru/product/dzheyn-eyr-vechnye-istorii-2987400
-- Грозовой перевал, 745 руб. https://www.mann-ivanov-ferber.ru/catalog/product/grozovoy-pereval/   https://www.chitai-gorod.ru/product/grozovoy-pereval-2975125
-- Маленькие женщины, 625 руб. https://www.mann-ivanov-ferber.ru/catalog/product/malenkie-zenshhiny/   https://www.chitai-gorod.ru/product/malenkie-zhenshchiny-2975121
-- Портрет Дориана Грея, 625 руб. https://www.mann-ivanov-ferber.ru/catalog/product/portret-doriana-greia/   https://www.chitai-gorod.ru/product/portret-doriana-greya-2995500
-- Франкенштейн, 595 руб. https://www.mann-ivanov-ferber.ru/catalog/product/frankenstein-ili-sovremennyi-prometei/   https://www.chitai-gorod.ru/product/frankenshteyn-ili-sovremennyy-prometey-3055407
-- Дракула, 645 руб. https://www.mann-ivanov-ferber.ru/catalog/product/drakula/   https://www.chitai-gorod.ru/product/drakula-2976782
-- Доводы рассудка, 545 руб. https://www.mann-ivanov-ferber.ru/catalog/product/dovody-rassudka-vecnye-istorii-young-adult/   https://www.chitai-gorod.ru/product/dovody-rassudka-vecnye-istorii-young-adult-3121635
INSERT Поставки VALUES
(1,42,N'20250112',1,N'Опт',618,6),
(2,43,N'20250212',5,N'Опт',745,7),
(3,44,N'20250312',6,N'Опт',725,8),
(4,45,N'20250412',7,N'Опт',775,9),
(5,46,N'20250512',8,N'Опт',745,10),
(6,47,N'20250612',9,N'Опт',625,11),
(7,48,N'20260112',10,N'Опт',625,12),
(8,49,N'20260212',1,N'Опт',595,6),
(9,50,N'20260312',5,N'Опт',645,7),
(10,51,N'20260412',6,N'Опт',545,8),
(11,42,N'20260512',7,N'Опт',618,9),
(12,43,N'20260612',8,N'Опт',745,10),
(13,44,N'20260712',9,N'Опт',725,11),
(14,45,N'20260812',10,N'Опт',775,12),
(15,46,N'20260912',1,N'Опт',745,6);
GO
-- Задание 3
SELECT Наименование, Автор, Издательство, КолСтраниц
FROM Книги к JOIN Авторы а ON к.КодАвтора = а.Код
JOIN Издательства и ON к.КодИздательства = и.Код
WHERE и.Код = 4;
GO
-- Задание 4
SELECT Код, Менеджер, НаимКомпании, Адрес FROM Поставщики WHERE Код > 5;
GO
-- Задание 5
SELECT * FROM Поставки ORDER BY ДатаЗаказа;
GO
-- Задание 6. Запрос 01
SELECT * FROM Книги ORDER BY Код;
GO
-- Задание 6. Запрос 02
SELECT Наименование, Автор, КолСтраниц
FROM Книги к JOIN Авторы а ON к.КодАвтора = а.Код;
GO
-- Задание 6. Запрос 03
SELECT * FROM Авторы WHERE N' ' + Автор + N' ' LIKE N'% Марина %';
GO
-- Задание 6. Запрос 04
SELECT Наименование, КолСтраниц FROM Книги WHERE КолСтраниц BETWEEN 200 AND 300;
GO
-- Задание 6. Запрос 05
SELECT * FROM Авторы WHERE Автор LIKE N'П%';
GO
-- Задание 6. Запрос 06
SELECT DISTINCT Издательство FROM Издательства и
JOIN Книги к ON к.КодИздательства = и.Код
WHERE Наименование LIKE N'Разработка %' AND Город = N'Москва';
GO
-- Задание 6. Запрос 07
SELECT п.Код, Наименование, Цена * Количество AS Стоимость
FROM Поставки п JOIN Книги к ON к.Код = п.КодКниги
ORDER BY п.Код;
GO
-- Задание 6. Запрос 08
SELECT CAST(AVG(Цена) AS decimal(10,2)) AS СредняяЦена,
       AVG(Количество * 1.0) AS СреднееКоличество
FROM Поставки п JOIN Книги к ON к.Код = п.КодКниги
JOIN Авторы а ON а.Код = к.КодАвтора
WHERE Автор = N'Джейн Остен';
GO
-- Задание 6. Запрос 09
SELECT SUM(Цена * Количество) AS ОбщаяСумма FROM Поставки п
JOIN Поставщики с ON с.Код = п.КодПоставщика
WHERE НаимКомпании = N'ООО "Книжный мир"';
GO
-- Задание 6. Запрос 10
SELECT DISTINCT Автор
FROM Книги к JOIN Авторы а ON к.КодАвтора = а.Код
JOIN Издательства и ON к.КодИздательства = и.Код
WHERE Издательство IN (N'Издательство Питер', N'МИФ');
GO
-- Задание 6. Запрос 11
SELECT Наименование, КолСтраниц FROM Книги
WHERE КолСтраниц > (SELECT AVG(КолСтраниц * 1.0) FROM Книги);
GO
-- Задание 6. Запрос 12
SELECT DISTINCT Наименование
FROM Поставки п JOIN Книги к ON к.Код = п.КодКниги
JOIN Поставщики с ON с.Код = п.КодПоставщика
WHERE НаимКомпании = N'ООО "Карамболь"';
GO
-- Задание 6. Запрос 13
INSERT INTO Книги (Код, Наименование)
OUTPUT inserted.Код, inserted.Наименование
SELECT MAX(Код) + 1, N'Наука. Техника. Инновации' FROM Книги;
GO
