CREATE DATABASE [МН_Импорт]
GO
USE [МН_Импорт]
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Agent](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](150) NOT NULL,
	[AgentTypeID] [int] NOT NULL,
	[Address] [nvarchar](300) NULL,
	[INN] [varchar](12) NOT NULL,
	[KPP] [varchar](9) NULL,
	[DirectorName] [nvarchar](100) NULL,
	[Phone] [nvarchar](20) NOT NULL,
	[Email] [nvarchar](255) NULL,
	[Logo] [nvarchar](100) NULL,
	[Priority] [int] NOT NULL,
 CONSTRAINT [PK_Agent] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AgentPriorityHistory](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[AgentID] [int] NOT NULL,
	[ChangeDate] [datetime] NOT NULL,
	[PriorityValue] [int] NOT NULL,
 CONSTRAINT [PK_AgentPriorityHistory] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AgentType](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](50) NOT NULL,
	[Image] [nvarchar](100) NULL,
 CONSTRAINT [PK_AgentType] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Material](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](100) NOT NULL,
	[CountInPack] [int] NOT NULL,
	[Unit] [nvarchar](10) NOT NULL,
	[CountInStock] [float] NULL,
	[MinCount] [float] NOT NULL,
	[Description] [nvarchar](max) NULL,
	[Cost] [decimal](10, 2) NOT NULL,
	[Image] [nvarchar](100) NULL,
	[MaterialTypeID] [int] NOT NULL,
 CONSTRAINT [PK_Material] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MaterialCountHistory](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[MaterialID] [int] NOT NULL,
	[ChangeDate] [datetime] NOT NULL,
	[CountValue] [float] NOT NULL,
 CONSTRAINT [PK_MaterialCountHistory] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MaterialSupplier](
	[MaterialID] [int] NOT NULL,
	[SupplierID] [int] NOT NULL,
 CONSTRAINT [PK_MaterialSupplier] PRIMARY KEY CLUSTERED 
(
	[MaterialID] ASC,
	[SupplierID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MaterialType](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](50) NOT NULL,
	[DefectedPercent] [float] NOT NULL,
 CONSTRAINT [PK_MaterialType] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](100) NOT NULL,
	[ProductTypeID] [int] NULL,
	[ArticleNumber] [nvarchar](10) NOT NULL,
	[Description] [nvarchar](max) NULL,
	[Image] [nvarchar](100) NULL,
	[ProductionPersonCount] [int] NULL,
	[ProductionWorkshopNumber] [int] NULL,
	[MinCostForAgent] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductCostHistory](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[ProductID] [int] NOT NULL,
	[ChangeDate] [datetime] NOT NULL,
	[CostValue] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_ProductCostHistory] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductMaterial](
	[ProductID] [int] NOT NULL,
	[MaterialID] [int] NOT NULL,
	[Count] [float] NULL,
 CONSTRAINT [PK_ProductMaterial] PRIMARY KEY CLUSTERED 
(
	[ProductID] ASC,
	[MaterialID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductSale](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[AgentID] [int] NOT NULL,
	[ProductID] [int] NOT NULL,
	[SaleDate] [date] NOT NULL,
	[ProductCount] [int] NOT NULL,
 CONSTRAINT [PK_ProductSale] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductType](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](50) NOT NULL,
	[DefectedPercent] [float] NOT NULL,
 CONSTRAINT [PK_ProductType] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Shop](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](150) NOT NULL,
	[Address] [nvarchar](300) NULL,
	[AgentID] [int] NOT NULL,
 CONSTRAINT [PK_Shop] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Supplier](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](150) NOT NULL,
	[INN] [varchar](12) NOT NULL,
	[StartDate] [date] NOT NULL,
	[QualityRating] [int] NULL,
	[SupplierType] [nvarchar](20) NULL,
 CONSTRAINT [PK_Supplier] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Agent]  WITH CHECK ADD  CONSTRAINT [FK_Agent_AgentType] FOREIGN KEY([AgentTypeID])
REFERENCES [dbo].[AgentType] ([ID])
GO
ALTER TABLE [dbo].[Agent] CHECK CONSTRAINT [FK_Agent_AgentType]
GO
ALTER TABLE [dbo].[AgentPriorityHistory]  WITH CHECK ADD  CONSTRAINT [FK_AgentPriorityHistory_Agent] FOREIGN KEY([AgentID])
REFERENCES [dbo].[Agent] ([ID])
GO
ALTER TABLE [dbo].[AgentPriorityHistory] CHECK CONSTRAINT [FK_AgentPriorityHistory_Agent]
GO
ALTER TABLE [dbo].[Material]  WITH CHECK ADD  CONSTRAINT [FK_Material_MaterialType] FOREIGN KEY([MaterialTypeID])
REFERENCES [dbo].[MaterialType] ([ID])
GO
ALTER TABLE [dbo].[Material] CHECK CONSTRAINT [FK_Material_MaterialType]
GO
ALTER TABLE [dbo].[MaterialCountHistory]  WITH CHECK ADD  CONSTRAINT [FK_MaterialCountHistory_Material] FOREIGN KEY([MaterialID])
REFERENCES [dbo].[Material] ([ID])
GO
ALTER TABLE [dbo].[MaterialCountHistory] CHECK CONSTRAINT [FK_MaterialCountHistory_Material]
GO
ALTER TABLE [dbo].[MaterialSupplier]  WITH CHECK ADD  CONSTRAINT [FK_MaterialSupplier_Material] FOREIGN KEY([MaterialID])
REFERENCES [dbo].[Material] ([ID])
GO
ALTER TABLE [dbo].[MaterialSupplier] CHECK CONSTRAINT [FK_MaterialSupplier_Material]
GO
ALTER TABLE [dbo].[MaterialSupplier]  WITH CHECK ADD  CONSTRAINT [FK_MaterialSupplier_Supplier] FOREIGN KEY([SupplierID])
REFERENCES [dbo].[Supplier] ([ID])
GO
ALTER TABLE [dbo].[MaterialSupplier] CHECK CONSTRAINT [FK_MaterialSupplier_Supplier]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_ProductType] FOREIGN KEY([ProductTypeID])
REFERENCES [dbo].[ProductType] ([ID])
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_ProductType]
GO
ALTER TABLE [dbo].[ProductCostHistory]  WITH CHECK ADD  CONSTRAINT [FK_ProductCostHistory_Product] FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ID])
GO
ALTER TABLE [dbo].[ProductCostHistory] CHECK CONSTRAINT [FK_ProductCostHistory_Product]
GO
ALTER TABLE [dbo].[ProductMaterial]  WITH CHECK ADD  CONSTRAINT [FK_ProductMaterial_Material] FOREIGN KEY([MaterialID])
REFERENCES [dbo].[Material] ([ID])
GO
ALTER TABLE [dbo].[ProductMaterial] CHECK CONSTRAINT [FK_ProductMaterial_Material]
GO
ALTER TABLE [dbo].[ProductMaterial]  WITH CHECK ADD  CONSTRAINT [FK_ProductMaterial_Product] FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ID])
GO
ALTER TABLE [dbo].[ProductMaterial] CHECK CONSTRAINT [FK_ProductMaterial_Product]
GO
ALTER TABLE [dbo].[ProductSale]  WITH CHECK ADD  CONSTRAINT [FK_ProductSale_Agent] FOREIGN KEY([AgentID])
REFERENCES [dbo].[Agent] ([ID])
GO
ALTER TABLE [dbo].[ProductSale] CHECK CONSTRAINT [FK_ProductSale_Agent]
GO
ALTER TABLE [dbo].[ProductSale]  WITH CHECK ADD  CONSTRAINT [FK_ProductSale_Product] FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ID])
GO
ALTER TABLE [dbo].[ProductSale] CHECK CONSTRAINT [FK_ProductSale_Product]
GO
ALTER TABLE [dbo].[Shop]  WITH CHECK ADD  CONSTRAINT [FK_Shop_Agent] FOREIGN KEY([AgentID])
REFERENCES [dbo].[Agent] ([ID])
GO
ALTER TABLE [dbo].[Shop] CHECK CONSTRAINT [FK_Shop_Agent]
GO
INSERT MaterialType(Title,DefectedPercent) VALUES
(N'Вата',0),
(N'Ткань',0),
(N'Стержень',0),
(N'Силикон',0),
(N'Резинка',0);
INSERT Material(Title,CountInPack,Unit,CountInStock,MinCount,Cost,MaterialTypeID) VALUES
(N'Вата серый 1x1',N'7',N'м',N'191',N'34',N'6009.00',1),
(N'Ткань белый 2x2',N'10',N'м',N'713',N'18',N'13742.00',2),
(N'Металлический стержень белый 0x2',N'9',N'кг',N'280',N'12',N'10633.00',3),
(N'Силикон серый 1x1',N'2',N'м',N'981',N'12',N'2343',4),
(N'Силикон белый 0x3',N'8',N'кг',N'307',N'17',N'12097',4),
(N'Силикон белый 1x3',N'4',N'кг',N'345',N'46',N'13550',4),
(N'Ткань серый 0x3',N'10',N'м',N'965',N'17',N'15210',2),
(N'Резинка зеленый 1x0',N'8',N'кг',N'256',N'9',N'32616.00',5),
(N'Металлический стержень белый 2x2',N'9',N'м',N'65',N'36',N'36753.00',3),
(N'Ткань синий 3x3',N'5',N'м',N'387',N'39',N'32910',2),
(N'Ткань белый 3x2',N'9',N'м',N'398',N'25',N'782',2),
(N'Вата розовый 1x0',N'3',N'м',N'589',N'32',N'35776',1),
(N'Вата серый 3x2',N'5',N'кг',N'471',N'40',N'20453',1),
(N'Ткань розовый 0x0',N'3',N'м',N'654',N'29',N'41101',2),
(N'Металлический стержень цветной 3x1',N'4',N'м',N'988',N'49',N'55742',3),
(N'Резинка синий 1x0',N'3',N'кг',N'191',N'11',N'1407',5),
(N'Металлический стержень цветной 1x2',N'8',N'м',N'173',N'26',N'26137.00',3),
(N'Ткань цветной 2x1',N'2',N'м',N'993',N'34',N'15628',2),
(N'Силикон белый 2x0',N'10',N'м',N'851',N'38',N'22538.00',4),
(N'Силикон зеленый 3x1',N'2',N'м',N'776',N'46',N'17312.00',4),
(N'Вата серый 3x3',N'1',N'кг',N'237',N'12',N'19528',1),
(N'Вата белый 2x0',N'8',N'кг',N'983',N'49',N'38432',1),
(N'Вата розовый 3x1',N'3',N'кг',N'246',N'41',N'44015.00',1),
(N'Ткань синий 2x0',N'4',N'м',N'146',N'16',N'19507',2),
(N'Металлический стержень зеленый 2x2',N'4',N'м',N'478',N'34',N'32205',3),
(N'Резинка зеленый 0x0',N'7',N'м',N'594',N'19',N'42640.00',5),
(N'Ткань синий 0x2',N'8',N'кг',N'841',N'21',N'27338',2),
(N'Ткань зеленый 2x2',N'4',N'м',N'692',N'7',N'55083.00',2),
(N'Металлический стержень синий 0x1',N'9',N'м',N'259',N'20',N'19715.00',3),
(N'Резинка белый 3x3',N'1',N'м',N'586',N'26',N'35230',5),
(N'Резинка зеленый 3x0',N'10',N'кг',N'976',N'40',N'41227',5),
(N'Ткань белый 1x3',N'8',N'м',N'492',N'9',N'38232.00',2),
(N'Силикон цветной 1x0',N'10',N'м',N'843',N'28',N'34664.00',4),
(N'Силикон зеленый 0x3',N'9',N'кг',N'124',N'35',N'24117',4),
(N'Вата серый 0x1',N'8',N'м',N'25',N'38',N'42948',1),
(N'Металлический стержень белый 3x1',N'9',N'м',N'749',N'30',N'9136.00',3),
(N'Резинка синий 3x1',N'4',N'кг',N'232',N'36',N'36016',5),
(N'Металлический стержень синий 3x1',N'6',N'м',N'336',N'24',N'26976',3),
(N'Силикон белый 1x2',N'2',N'м',N'793',N'30',N'33801',4),
(N'Резинка цветной 1x1',N'8',N'м',N'347',N'13',N'26244',5),
(N'Силикон розовый 1x3',N'9',N'м',N'997',N'25',N'33874.00',4),
(N'Резинка синий 3x2',N'5',N'м',N'284',N'31',N'44031.00',5),
(N'Резинка розовый 1x0',N'1',N'м',N'265',N'21',N'36574.00',5),
(N'Резинка зеленый 0x3',N'8',N'кг',N'856',N'17',N'45349.00',5),
(N'Резинка цветной 0x1',N'8',N'м',N'290',N'32',N'47198',5),
(N'Вата розовый 3x3',N'10',N'м',N'536',N'31',N'2517',1),
(N'Резинка цветной 0x2',N'10',N'м',N'189',N'31',N'55495',5),
(N'Вата серый 3x0',N'8',N'кг',N'48',N'32',N'49181',1),
(N'Резинка серый 3x3',N'4',N'м',N'373',N'8',N'51550',5),
(N'Резинка серый 0x0',N'7',N'м',N'395',N'20',N'43414',5);
INSERT ProductType(Title,DefectedPercent) VALUES
(N'Полумаски',0),
(N'Повязки',0),
(N'Маски',0),
(N'Респираторы',0),
(N'На лицо',0),
(N'Полнолицевые',0),
(N'Сменные части',0),
(N'Запасные части',0),
(N'Держители',0),
(N'Предфильтры',0);
INSERT Product(Title,ProductTypeID,ArticleNumber,Description,Image,ProductionPersonCount,ProductionWorkshopNumber,MinCostForAgent) VALUES
(N'Полумаска "Moon" (Элипс) P3',1,N'59922',NULL,N'\products\5fb128cd1e2b9.jpg',N'5',N'4',N'2690'),
(N'Повязка санитарно–гигиеническая многоразовая с логотипом СОЮЗСПЕЦОДЕЖДА',2,N'5028556',NULL,NULL,N'5',N'9',N'49'),
(N'Повязка санитарно–гигиеническая многоразовая черная',2,N'5028272',NULL,NULL,N'4',N'4',N'59'),
(N'Маска одноразовая трехслойная из нетканого материала, нестерильная',2,N'5028247',NULL,N'\products\5fb128cc69235.jpg',N'3',N'2',N'6'),
(N'Повязка санитарно–гигиеническая многоразовая с принтом',2,N'5028229',NULL,NULL,N'2',N'10',N'49.00'),
(N'Маска из нетканого материала KN95',3,N'5030981',NULL,N'\products\5fb128cc719a6.jpg',N'3',N'5',N'59'),
(N'Маска из нетканого материала с клапаном KN95',3,N'5029784',NULL,N'\products\5fb128cc753e3.jpg',N'3',N'4',N'79'),
(N'Респиратор У-2К',3,N'58953',NULL,N'\products\5fb128cc7941f.jpg',N'2',N'6',N'95.00'),
(N'Респиратор 9101 FFP1',4,N'5026662',NULL,N'\products\5fb128cc7d798.jpg',N'5',N'8',N'189'),
(N'Респиратор противоаэрозольный 9312',4,N'59043',NULL,N'\products\5fb128cc80a10.jpg',N'4',N'7',N'399.00'),
(N'Респиратор 3M 8112 противоаэрозольный с клапаном выдоха',4,N'58376',NULL,N'\products\5fb128cc84474.jpg',N'3',N'1',N'299.00'),
(N'Респиратор 3M 8101 противоаэрозольный',4,N'58375',NULL,N'\products\5fb128cc87b90.jpg',N'1',N'4',N'149'),
(N'Респиратор "Алина" 110',4,N'59324',NULL,N'\products\5fb128cc8b750.jpg',N'3',N'9',N'129.00'),
(N'Респиратор "Алина" 100',4,N'58827',NULL,N'\products\5fb128cc8f4dd.jpg',N'2',N'8',N'99'),
(N'Респиратор "Нева" 109',4,N'59898',NULL,N'\products\5fb128cc9414b.jpg',N'4',N'1',N'129'),
(N'Респиратор "Юлия" 109',4,N'59474',NULL,N'\products\5fb128cc97ff4.jpg',N'4',N'8',N'129'),
(N'Респиратор "Юлия" 119',4,N'59472',NULL,N'\products\5fb128cc9bd36.jpg',N'3',N'7',N'149'),
(N'Респиратор 3M с клапаном 9162',4,N'5033136',NULL,N'\products\5fb128cc9f069.jpg',N'2',N'9',N'349.00'),
(N'Респиратор 3M 9152 FFP2',4,N'5028048',NULL,N'\products\5fb128cca31d9.jpg',N'2',N'8',N'390.00'),
(N'Респиратор противоаэрозольный 9322',4,N'58796',NULL,N'\products\5fb128cca6910.jpg',N'4',N'4',N'449'),
(N'Респиратор с клапаном 9926',4,N'58568',NULL,N'\products\5fb128cca9d9b.jpg',N'3',N'5',N'699'),
(N'Респиратор 3M 8102 противоаэрозольный',4,N'58466',NULL,N'\products\5fb128ccae21a.jpg',N'3',N'9',N'199'),
(N'Респиратор 3M 8122',4,N'58445',NULL,N'\products\5fb128ccb1958.jpg',N'3',N'6',N'299'),
(N'Респиратор M1200VWC FFP2 Delta Plus (Дельта Плюс)',4,N'5031919',NULL,N'\products\5fb128ccb4e8c.jpg',N'2',N'8',N'349.00'),
(N'Респиратор RK6021',4,N'5030026',NULL,N'\products\5fb128ccb97a0.jpg',N'5',N'8',N'290.00'),
(N'Респиратор RK6020',4,N'5030020',NULL,N'\products\5fb128ccbd227.jpg',N'3',N'5',N'129'),
(N'Респиратор Алина 210',4,N'5030072',NULL,N'\products\5fb128ccc1592.jpg',N'1',N'5',N'290'),
(N'Респиратор Алина 211',4,N'5030062',NULL,N'\products\5fb128ccc4a86.jpg',N'1',N'6',N'290.00'),
(N'Респиратор "Алина" 200',4,N'58826',NULL,N'\products\5fb128ccc9a9e.jpg',N'4',N'5',N'149'),
(N'Респиратор "Алина" П',4,N'58825',NULL,N'\products\5fb128cccdbee.jpg',N'4',N'5',N'290'),
(N'Респиратор "Алина" АВ',4,N'58584',NULL,N'\products\5fb128ccd133c.jpg',N'2',N'5',N'249.00'),
(N'Респиратор "Нева" 210',4,N'59736',NULL,N'\products\5fb128ccd5dc2.jpg',N'1',N'3',N'109'),
(N'Респиратор "Нева" 200',4,N'59735',NULL,N'\products\5fb128ccd8ff6.jpg',N'2',N'3',N'79.00'),
(N'Респиратор полумаска НРЗ-0102 FFP2 NR D',4,N'5027238',NULL,N'\products\5fb128ccdca1e.jpg',N'4',N'4',N'149'),
(N'Респиратор "Юлия" 219',4,N'59475',NULL,N'\products\5fb128cce0042.jpg',N'4',N'8',N'249'),
(N'Респиратор "Юлия" 215',4,N'59473',NULL,N'\products\5fb128cce39fa.jpg',N'3',N'4',N'349'),
(N'Респиратор "Юлия" 209',4,N'59470',NULL,N'\products\5fb128cce7971.jpg',N'2',N'8',N'179.00'),
(N'Респиратор M1300V2С FFP3 Delta Plus (Дельта Плюс)',4,N'5031924',NULL,N'\products\5fb128cceae7c.jpg',N'5',N'2',N'490.00'),
(N'Респиратор RK6030',4,N'5030022',NULL,N'\products\5fb128ccef256.jpg',N'3',N'6',N'390.00'),
(N'Респиратор "Алина" 310',4,N'58850',NULL,N'\products\5fb128ccf3dd2.jpg',N'5',N'6',N'490'),
(N'Респиратор "Нева" 310',4,N'59739',NULL,N'\products\5fb128cd0544b.jpg',N'4',N'3',N'289'),
(N'Респиратор "Юлия" 319',4,N'59471',NULL,N'\products\5fb128cd08e3f.jpg',N'4',N'8',N'490.00'),
(N'Полумаска "Elipse" (Элипс) ABEK1P3',4,N'5027980',NULL,N'\products\5fb128cd0d0b1.jpg',N'2',N'1',N'4990.00'),
(N'Полумаска "Elipse" (Элипс) A2P3',1,N'5027965',NULL,N'\products\5fb128cd10ec2.jpg',N'4',N'2',N'4490.00'),
(N'Полумаска "Elipse" (Элипс) А1',1,N'5027958',NULL,N'\products\5fb128cd157f9.jpg',N'2',N'4',N'3190'),
(N'Полумаска "Elipse" (Элипс) P3 (анти-запах)',1,N'59923',NULL,N'\products\5fb128cd19baa.jpg',N'1',N'9',N'2790'),
(N'Полумаска "Elipse" (Элипс) P3',1,N'59922',NULL,N'\products\5fb128cd1e2b9.jpg',N'5',N'4',N'2690.00'),
(N'Полумаска "Elipse" (Элипс) A1P3',1,N'59921',NULL,N'\products\5fb128cd2215f.jpg',N'3',N'9',N'5690'),
(N'Полумаска "Elipse" (Элипс) ABEK1',1,N'59920',NULL,N'\products\5fb128cd268bf.jpg',N'2',N'8',N'5690.00'),
(N'Респиратор-полумаска "3М" серия 6000',1,N'58974',NULL,N'\products\5fb128cd2ab69.jpg',N'5',N'9',N'3490.00'),
(N'Респиратор-полумаска Исток 300/400',1,N'59334',NULL,N'\products\5fb128cd2ef7a.jpg',N'4',N'7',N'490'),
(N'Комплект для защиты дыхания J-SET 6500 JETA',1,N'4969295',NULL,N'\products\5fb128cd331c4.jpg',N'4',N'4',N'2490.00'),
(N'Лицевая маска Elipse Integra А1P3',1,N'5029610',NULL,N'\products\5fb128cd3674d.jpg',N'2',N'10',N'9890.00'),
(N'Лицевая маска Elipse Integra P3',5,N'5029091',NULL,N'\products\5fb128cd3af5c.jpg',N'5',N'9',N'7490'),
(N'Лицевая маска Elipse Integra (Элипс интегра) P3 (анти-запах)',5,N'60360',NULL,N'\products\5fb128cd3e7e4.jpg',N'2',N'4',N'7590'),
(N'Полнолицевая маска 5950 JETA',5,N'4958042',NULL,N'\products\5fb128cd41ece.jpg',N'1',N'5',N'11490.00'),
(N'Сменный патрон с фильтром 6054 для масок и полумасок "3М" серии 6000',6,N'59271',NULL,N'\products\5fb128cd4672c.jpg',N'4',N'2',N'1890'),
(N'Сменный патрон с фильтром 6059 для масок и полумасок "3М" серии 6000',7,N'59253',NULL,N'\products\5fb128cd4c99d.jpg',N'2',N'9',N'2290'),
(N'Сменный фильтр 6510 A1 JETA',7,N'5028197',NULL,N'\products\5fb128cd50a70.jpg',N'5',N'9',N'990.00'),
(N'Запасные фильтры к полумаске Elipse ABEK1P3',7,N'5027978',NULL,N'\products\5fb128cd5433e.jpg',N'3',N'6',N'2990'),
(N'Запасные фильтры к полумаске Elipse A2P3',8,N'5027961',NULL,N'\products\5fb128cd5838d.jpg',N'2',N'9',N'2590'),
(N'Запасные фильтры к полумаске Elipse (Элипс) А1',8,N'5027921',NULL,N'\products\5fb128cd5bb7d.jpg',N'3',N'4',N'1290.00'),
(N'Сменный фильтр 6541 ABEK1 JETA',7,N'4958040',NULL,N'\products\5fb128cd5ff78.jpg',N'4',N'6',N'1290.00'),
(N'Запасные фильтры к полумаске "Elipse" (Элипс) P3 (анти-запах)',8,N'59919',NULL,N'\products\5fb128cd63666.jpg',N'4',N'4',N'1690'),
(N'Запасные фильтры к полумаске "Elipse" (Элипс) P3',8,N'59918',NULL,N'\products\5fb128cd66df6.jpg',N'4',N'7',N'1390'),
(N'Запасные фильтры к полумаске "Elipse" (Элипс) A1P3',8,N'59917',NULL,N'\products\5fb128cd6a2b6.jpg',N'1',N'3',N'2190'),
(N'Запасные фильтры к полумаске "Elipse" (Элипс) ABEK1',8,N'59916',NULL,N'\products\5fb128cd6e4ee.jpg',N'3',N'10',N'2590'),
(N'Запасные фильтры (пара) АВЕ1 к полумаскам "Адвантейдж"',8,N'59708',NULL,N'\products\5fb128cd71db3.jpg',N'2',N'3',N'1490.00'),
(N'Запасной фильтр к полумаске Исток-300 (РПГ-67) марка В',8,N'67661',NULL,N'\products\5fb128cd7518c.jpg',N'5',N'9',N'110'),
(N'Запасной фильтр к полумаске Исток-300 (РПГ-67) марка А',8,N'67660',NULL,N'\products\5fb128cd78fce.jpg',N'3',N'1',N'110.00'),
(N'Держатель предфильтра 5101 JETA',8,N'4958041',NULL,N'\products\5fb128cd7d2cd.jpg',N'1',N'7',N'199'),
(N'Держатели предфильтра для масок и полумасок "3М" серии 6000',9,N'58431',NULL,N'\products\5fb128cd80a06.jpg',N'1',N'4',N'264.00'),
(N'Предфильтр Р2 (4 шт) 6020 JETA',9,N'4958039',NULL,N'\products\5fb128cd8417e.jpg',N'1',N'7',N'380'),
(N'Предфильтры для масок и полумасок "3М" серии 6000',10,N'58917',NULL,N'\products\5fb128cd8818d.jpg',N'5',N'3',N'409'),
(N'Респиратор "Мадонна" 110',4,N'59324',NULL,N'\products\5fb128cc8b750.jpg',N'3',N'9',N'129'),
(N'Респиратор "Витязь" 100',4,N'58827',NULL,N'\products\5fb128cc8f4dd.jpg',N'2',N'8',N'99'),
(N'Респиратор "Серёга" 109',4,N'59898',NULL,N'\products\5fb128cc9414b.jpg',N'4',N'1',N'129'),
(N'Респиратор "Амперметр" 109',4,N'59474',NULL,N'\products\5fb128cc97ff4.jpg',N'4',N'8',N'129.00'),
(N'Респиратор "Фирюза" 110',4,N'59324',NULL,N'\products\5fb128cc8b750.jpg',N'3',N'9',N'129'),
(N'Респиратор "Красный" 100',4,N'58827',NULL,N'\products\5fb128cc8f4dd.jpg',N'2',N'8',N'99'),
(N'Респиратор "Волга" 109',4,N'59898',NULL,N'\products\5fb128cc9414b.jpg',N'4',N'1',N'129'),
(N'Респиратор "Мадонна" 220',4,N'59474',NULL,N'\products\5fb128cc97ff4.jpg',N'4',N'8',N'129.00'),
(N'Респиратор "Витязь" 220',4,N'59324',NULL,N'\products\5fb128cc8b750.jpg',N'3',N'9',N'129'),
(N'Респиратор "Серёга" 220',4,N'58827',NULL,N'\products\5fb128cc8f4dd.jpg',N'2',N'8',N'99'),
(N'Респиратор "Амперметр" 220',4,N'59898',NULL,N'\products\5fb128cc9414b.jpg',N'4',N'1',N'129.00'),
(N'Респиратор "Фирюза" 220',4,N'59474',NULL,N'\products\5fb128cc97ff4.jpg',N'4',N'8',N'129'),
(N'Респиратор "Красный" 220',4,N'59324',NULL,N'\products\5fb128cc8b750.jpg',N'3',N'9',N'129'),
(N'Респиратор "Волга" 220',4,N'58827',NULL,N'\products\5fb128cc8f4dd.jpg',N'2',N'8',N'99.00'),
(N'Полумаска "Sunset" ABEK1P3',4,N'5027980',NULL,N'\products\5fb128cd0d0b1.jpg',N'2',N'1',N'4990'),
(N'Полумаска "Sunset" A2P3',1,N'5027965',NULL,N'\products\5fb128cd10ec2.jpg',N'4',N'2',N'4490'),
(N'Полумаска "Sunset" А1',1,N'5027958',NULL,N'\products\5fb128cd157f9.jpg',N'2',N'4',N'3190.00'),
(N'Полумаска "Sunset" P3 (анти-запах)',1,N'59923',NULL,N'\products\5fb128cd19baa.jpg',N'1',N'9',N'2790.00'),
(N'Полумаска "Sunset" (Элипс) P3',1,N'59922',NULL,N'\products\5fb128cd1e2b9.jpg',N'5',N'4',N'2690.00'),
(N'Полумаска "Sunset" A1P3',1,N'59921',NULL,N'\products\5fb128cd2215f.jpg',N'3',N'9',N'5690'),
(N'Полумаска "Sunset" ABEK1',1,N'59920',NULL,N'\products\5fb128cd268bf.jpg',N'2',N'8',N'5690'),
(N'Полумаска "Moon" ABEK1',1,N'59920',NULL,N'\products\5fb128cd268bf.jpg',N'2',N'8',N'5690.00'),
(N'Полумаска "Moon" ABEK1P3',4,N'5027980',NULL,N'\products\5fb128cd0d0b1.jpg',N'2',N'1',N'4990.00'),
(N'Полумаска "Moon" A2P3',1,N'5027965',NULL,N'\products\5fb128cd10ec2.jpg',N'4',N'2',N'4490'),
(N'Полумаска "Moon" А1',1,N'5027958',NULL,N'\products\5fb128cd157f9.jpg',N'2',N'4',N'3190'),
(N'Полумаска "Moon" P3 (анти-запах)',1,N'59923',NULL,N'\products\5fb128cd19baa.jpg',N'1',N'9',N'2790');
INSERT ProductMaterial(ProductID,MaterialID,[Count]) VALUES
(31,43,9),
(29,30,19),
(4,30,19),
(46,21,18),
(6,21,2),
(6,43,15),
(30,21,9),
(5,20,4),
(49,20,13),
(6,20,5),
(42,20,12),
(37,4,15),
(10,23,2),
(23,12,12),
(33,16,19),
(3,14,18),
(31,14,20),
(25,14,9),
(5,14,18),
(29,16,4),
(44,14,2),
(30,23,13),
(37,16,6),
(24,6,19),
(2,15,16),
(44,24,19),
(22,37,4),
(49,6,15),
(43,37,17),
(12,6,3),
(13,25,1),
(5,28,14),
(25,6,10),
(21,49,19),
(33,6,13),
(35,15,2),
(38,49,3),
(11,42,20),
(38,13,13),
(40,42,19),
(32,38,2),
(23,38,15),
(24,26,5),
(28,1,19),
(35,50,17),
(8,26,19),
(50,50,17),
(2,35,5),
(4,8,20),
(16,27,18),
(10,44,20),
(16,32,8),
(36,8,1),
(9,45,14),
(9,32,9),
(3,45,11),
(18,48,11),
(45,45,20),
(5,22,11),
(48,27,16),
(12,17,1),
(30,27,1),
(49,35,2),
(36,11,1),
(23,36,2),
(24,29,5),
(37,29,6),
(38,3,10),
(1,3,12),
(25,36,7),
(27,29,4),
(29,36,16),
(20,41,4),
(30,36,18),
(1,41,10),
(44,29,9),
(3,3,9),
(10,29,9),
(13,34,9),
(15,9,19),
(17,11,3),
(36,3,19),
(22,11,14),
(6,31,19),
(41,19,17),
(41,31,16),
(5,7,7),
(23,33,4),
(3,31,2),
(22,2,12),
(15,7,4),
(12,47,3),
(26,7,10),
(10,7,8),
(48,33,16),
(48,46,3),
(35,47,2),
(39,7,20),
(39,31,1),
(40,2,8);
GO
COMMIT;
GO
-- Типы материалов. Структура
SELECT c.name AS Поле, t.name AS [Тип данных], c.max_length AS [Размер в байтах]
FROM sys.columns c JOIN sys.types t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID('dbo.MaterialType') ORDER BY c.column_id;
GO
-- Типы материалов. Результат
SELECT ID AS Код, Title AS Название, DefectedPercent AS [Процент брака]
FROM MaterialType ORDER BY ID;
GO
-- Материалы. Структура
SELECT c.name AS Поле, t.name AS [Тип данных], c.max_length AS [Размер в байтах]
FROM sys.columns c JOIN sys.types t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID('dbo.Material') ORDER BY c.column_id;
GO
-- Материалы. Результат
SELECT ID AS Код, Title AS Название, CountInPack AS [В упаковке], Unit AS Единица,
       CountInStock AS Остаток, Cost AS Цена, MaterialTypeID AS [Код типа]
FROM Material ORDER BY ID;
GO
-- Типы продукции. Структура
SELECT c.name AS Поле, t.name AS [Тип данных], c.max_length AS [Размер в байтах]
FROM sys.columns c JOIN sys.types t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID('dbo.ProductType') ORDER BY c.column_id;
GO
-- Типы продукции. Результат
SELECT ID AS Код, Title AS Название, DefectedPercent AS [Процент брака]
FROM ProductType ORDER BY ID;
GO
-- Продукция. Структура
SELECT c.name AS Поле, t.name AS [Тип данных], c.max_length AS [Размер в байтах]
FROM sys.columns c JOIN sys.types t ON c.user_type_id = t.user_type_id
WHERE c.object_id = OBJECT_ID('dbo.Product') ORDER BY c.column_id;
GO
-- Продукция. Результат
SELECT ID AS Код, Title AS Название, ArticleNumber AS Артикул, ProductTypeID AS [Код типа],
       ProductionWorkshopNumber AS Цех, MinCostForAgent AS Цена
FROM Product ORDER BY ID;
GO
-- Продукция и материалы. Коды
SELECT ProductID AS [Код продукции], MaterialID AS [Код материала], [Count] AS Количество
FROM ProductMaterial ORDER BY ProductID, MaterialID;
GO
-- Продукция и материалы. Результат
SELECT p.Title AS Продукция, m.Title AS Материал, pm.[Count] AS Количество
FROM ProductMaterial pm JOIN Product p ON p.ID = pm.ProductID
JOIN Material m ON m.ID = pm.MaterialID ORDER BY pm.ProductID, pm.MaterialID;
GO
-- Результат импорта
SELECT N'Типы материалов' AS Таблица, COUNT(*) AS [Число записей] FROM MaterialType
UNION ALL
SELECT N'Материалы' AS Таблица, COUNT(*) AS [Число записей] FROM Material
UNION ALL
SELECT N'Типы продукции' AS Таблица, COUNT(*) AS [Число записей] FROM ProductType
UNION ALL
SELECT N'Продукция' AS Таблица, COUNT(*) AS [Число записей] FROM Product
UNION ALL
SELECT N'Продукция и материалы' AS Таблица, COUNT(*) AS [Число записей] FROM ProductMaterial;
GO
