USE [pascuaespacial]
GO
/****** Object:  Table [dbo].[ASTRONAUT]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ASTRONAUT](
	[DNIAST] [char](10) NOT NULL,
	[degree_ast] [varchar](50) NOT NULL,
	[PhD] [bit] NOT NULL,
	[ResearchYears] [int] NOT NULL,
	[InTraining] [bit] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DNIAST] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ASTRONAUT_MISSION]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ASTRONAUT_MISSION](
	[IDASTRONAUT] [char](10) NOT NULL,
	[IDMISSION] [int] NOT NULL,
	[rol] [varchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IDASTRONAUT] ASC,
	[IDMISSION] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EMPLOYEE]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EMPLOYEE](
	[DNIEMP] [char](10) NOT NULL,
	[name] [varchar](100) NOT NULL,
	[dob] [date] NOT NULL,
	[phone] [char](9) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DNIEMP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EXPERIMENT]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EXPERIMENT](
	[IDEXPERIMENT] [varchar](10) NOT NULL,
	[name] [varchar](100) NOT NULL,
	[field] [varchar](100) NOT NULL,
	[equipment] [varchar](200) NULL,
	[description] [varchar](300) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDEXPERIMENT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[EXPERIMENT_MISSION]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[EXPERIMENT_MISSION](
	[IDMISSION] [int] NOT NULL,
	[IDEXPERIMENT] [varchar](10) NOT NULL,
	[startdate] [date] NULL,
	[enddate] [date] NULL,
	[status] [varchar](20) NULL,
	[result] [varchar](300) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDMISSION] ASC,
	[IDEXPERIMENT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LOG_PARTICIPANTS]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LOG_PARTICIPANTS](
	[dni] [char](10) NOT NULL,
	[NamePart] [varchar](30) NOT NULL,
	[TypePart] [char](9) NOT NULL,
	[Points] [tinyint] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MISSION]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MISSION](
	[IDMISSION] [int] NOT NULL,
	[ProposalDate] [date] NOT NULL,
	[description] [varchar](200) NULL,
	[startdate] [date] NOT NULL,
	[enddate] [date] NULL,
	[duration] [int] NULL,
	[spacecraftid] [int] NOT NULL,
	[scileaderid] [char](10) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IDMISSION] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MISSION_PLANET]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MISSION_PLANET](
	[IDMISSION] [int] NOT NULL,
	[codeplanet] [varchar](10) NOT NULL,
	[objective] [varchar](300) NULL,
PRIMARY KEY CLUSTERED 
(
	[IDMISSION] ASC,
	[codeplanet] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PLANET]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PLANET](
	[codeplanet] [varchar](10) NOT NULL,
	[name] [varchar](100) NOT NULL,
	[DtE] [decimal](12, 2) NOT NULL,
	[galaxy] [varchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[codeplanet] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SCIENTIST]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SCIENTIST](
	[DNISCI] [char](10) NOT NULL,
	[degree_sc] [varchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DNISCI] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SCIENTIST_MISSION]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SCIENTIST_MISSION](
	[DNISCI] [char](10) NOT NULL,
	[IDMISSION] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[DNISCI] ASC,
	[IDMISSION] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SPACECRAFT]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SPACECRAFT](
	[IDSPACECRAFT] [int] IDENTITY(1,1) NOT NULL,
	[name] [varchar](100) NOT NULL,
	[power] [int] NOT NULL,
	[capacity] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[IDSPACECRAFT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000001A', N'aerospace engineer', 1, 5, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000002B', N'computer engineer', 1, 4, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000003C', N'biological sciences', 1, 6, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000004D', N'physical sciences', 1, 10, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000005E', N'aerospace engineer', 0, 2, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000006F', N'computer engineer', 1, 1, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000007G', N'biological sciences', 1, 3, 1)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000008H', N'physical sciences', 1, 7, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000009I', N'aerospace engineer', 1, 8, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000010J', N'computer engineer', 1, 9, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000011K', N'biological sciences', 1, 4, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000012L', N'physical sciences', 0, 5, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000013M', N'aerospace engineer', 1, 3, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000014N', N'computer engineer', 1, 2, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000015O', N'biological sciences', 1, 6, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000016P', N'physical sciences', 1, 7, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000017Q', N'aerospace engineer', 1, 5, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000018R', N'computer engineer', 1, 4, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000019S', N'biological sciences', 1, 3, 0)
INSERT [dbo].[ASTRONAUT] ([DNIAST], [degree_ast], [PhD], [ResearchYears], [InTraining]) VALUES (N'000000020T', N'physical sciences', 1, 8, 0)
GO
INSERT [dbo].[ASTRONAUT_MISSION] ([IDASTRONAUT], [IDMISSION], [rol]) VALUES (N'000000001A', 1, N'pilot')
INSERT [dbo].[ASTRONAUT_MISSION] ([IDASTRONAUT], [IDMISSION], [rol]) VALUES (N'000000002B', 1, N'backup')
INSERT [dbo].[ASTRONAUT_MISSION] ([IDASTRONAUT], [IDMISSION], [rol]) VALUES (N'000000003C', 1, N'engineer')
INSERT [dbo].[ASTRONAUT_MISSION] ([IDASTRONAUT], [IDMISSION], [rol]) VALUES (N'000000004D', 2, N'pilot')
INSERT [dbo].[ASTRONAUT_MISSION] ([IDASTRONAUT], [IDMISSION], [rol]) VALUES (N'000000008H', 2, N'backup')
INSERT [dbo].[ASTRONAUT_MISSION] ([IDASTRONAUT], [IDMISSION], [rol]) VALUES (N'000000009I', 3, N'pilot')
INSERT [dbo].[ASTRONAUT_MISSION] ([IDASTRONAUT], [IDMISSION], [rol]) VALUES (N'000000010J', 3, N'backup')
GO
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000001A', N'Juan Perez', CAST(N'1980-01-01' AS Date), N'600000001')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000002B', N'Maria Lopez', CAST(N'1981-01-01' AS Date), N'600000002')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000003C', N'Carlos Garcia', CAST(N'1982-01-01' AS Date), N'600000003')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000004D', N'Ana Martinez', CAST(N'1983-01-01' AS Date), N'600000004')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000005E', N'Luis Sanchez', CAST(N'1984-01-01' AS Date), N'600000005')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000006F', N'Elena Fernandez', CAST(N'1985-01-01' AS Date), N'600000006')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000007G', N'David Gomez', CAST(N'1986-01-01' AS Date), N'600000007')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000008H', N'Laura Ruiz', CAST(N'1987-01-01' AS Date), N'600000008')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000009I', N'Javier Diaz', CAST(N'1988-01-01' AS Date), N'600000009')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000010J', N'Sara Moreno', CAST(N'1989-01-01' AS Date), N'600000010')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000011K', N'Pablo Alvarez', CAST(N'1980-02-01' AS Date), N'600000011')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000012L', N'Carmen Romero', CAST(N'1981-02-01' AS Date), N'600000012')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000013M', N'Sergio Navarro', CAST(N'1982-02-01' AS Date), N'600000013')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000014N', N'Raquel Torres', CAST(N'1983-02-01' AS Date), N'600000014')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000015O', N'Miguel Ortega', CAST(N'1984-02-01' AS Date), N'600000015')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000016P', N'Patricia Delgado', CAST(N'1985-02-01' AS Date), N'600000016')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000017Q', N'Fernando Castro', CAST(N'1986-02-01' AS Date), N'600000017')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000018R', N'Marta Herrera', CAST(N'1987-02-01' AS Date), N'600000018')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000019S', N'Alberto Molina', CAST(N'1988-02-01' AS Date), N'600000019')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000020T', N'Lucia Serrano', CAST(N'1989-02-01' AS Date), N'600000020')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000021U', N'Diego Flores', CAST(N'1980-03-01' AS Date), N'600000021')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000022V', N'Silvia Gil', CAST(N'1981-03-01' AS Date), N'600000022')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000023W', N'Ruben Cruz', CAST(N'1982-03-01' AS Date), N'600000023')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000024X', N'Beatriz Vega', CAST(N'1983-03-01' AS Date), N'600000024')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000025Y', N'Oscar Leon', CAST(N'1984-03-01' AS Date), N'600000025')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000026Z', N'Nuria Campos', CAST(N'1985-03-01' AS Date), N'600000026')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000027A', N'Hector Reyes', CAST(N'1986-03-01' AS Date), N'600000027')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000028B', N'Cristina Vidal', CAST(N'1987-03-01' AS Date), N'600000028')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000029C', N'Ivan Fuentes', CAST(N'1988-03-01' AS Date), N'600000029')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000030D', N'Andrea Prieto', CAST(N'1989-03-01' AS Date), N'600000030')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000031E', N'Tomas Aguilar', CAST(N'1980-04-01' AS Date), N'600000031')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000032F', N'Rosa Iglesias', CAST(N'1981-04-01' AS Date), N'600000032')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000033G', N'Julio Mendez', CAST(N'1982-04-01' AS Date), N'600000033')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000034H', N'Monica Bravo', CAST(N'1983-04-01' AS Date), N'600000034')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000035I', N'Victor Pastor', CAST(N'1984-04-01' AS Date), N'600000035')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000036J', N'Clara Soler', CAST(N'1985-04-01' AS Date), N'600000036')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000037K', N'Adrian Lorenzo', CAST(N'1986-04-01' AS Date), N'600000037')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000038L', N'Eva Santana', CAST(N'1987-04-01' AS Date), N'600000038')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000039M', N'Raul Paredes', CAST(N'1988-04-01' AS Date), N'600000039')
INSERT [dbo].[EMPLOYEE] ([DNIEMP], [name], [dob], [phone]) VALUES (N'000000040N', N'Noelia Rivas', CAST(N'1989-04-01' AS Date), N'600000040')
GO
INSERT [dbo].[EXPERIMENT] ([IDEXPERIMENT], [name], [field], [equipment], [description]) VALUES (N'E001', N'Soil Analysis', N'Geology', N'Drill', N'Analyze soil composition')
INSERT [dbo].[EXPERIMENT] ([IDEXPERIMENT], [name], [field], [equipment], [description]) VALUES (N'E002', N'Atmosphere Study', N'Physics', N'Sensor', N'Study gases')
INSERT [dbo].[EXPERIMENT] ([IDEXPERIMENT], [name], [field], [equipment], [description]) VALUES (N'E003', N'Microbial Life', N'Biology', N'Lab kit', N'Search for life')
INSERT [dbo].[EXPERIMENT] ([IDEXPERIMENT], [name], [field], [equipment], [description]) VALUES (N'E004', N'Radiation Levels', N'Physics', N'Detector', N'Measure radiation')
INSERT [dbo].[EXPERIMENT] ([IDEXPERIMENT], [name], [field], [equipment], [description]) VALUES (N'E005', N'Water Detection', N'Chemistry', N'Scanner', N'Find water')
INSERT [dbo].[EXPERIMENT] ([IDEXPERIMENT], [name], [field], [equipment], [description]) VALUES (N'E006', N'Gravity Test', N'Physics', N'Device', N'Measure gravity')
GO
INSERT [dbo].[EXPERIMENT_MISSION] ([IDMISSION], [IDEXPERIMENT], [startdate], [enddate], [status], [result]) VALUES (1, N'E001', CAST(N'2025-02-01' AS Date), NULL, N'in progress', NULL)
INSERT [dbo].[EXPERIMENT_MISSION] ([IDMISSION], [IDEXPERIMENT], [startdate], [enddate], [status], [result]) VALUES (2, N'E002', CAST(N'2025-02-10' AS Date), CAST(N'2025-02-20' AS Date), N'completed', N'Successful')
INSERT [dbo].[EXPERIMENT_MISSION] ([IDMISSION], [IDEXPERIMENT], [startdate], [enddate], [status], [result]) VALUES (3, N'E003', CAST(N'2025-02-15' AS Date), NULL, N'planned', NULL)
GO
INSERT [dbo].[MISSION] ([IDMISSION], [ProposalDate], [description], [startdate], [enddate], [duration], [spacecraftid], [scileaderid]) VALUES (1, CAST(N'2025-01-01' AS Date), N'Mars Mission', CAST(N'2025-02-01' AS Date), NULL, NULL, 1, N'000000021U')
INSERT [dbo].[MISSION] ([IDMISSION], [ProposalDate], [description], [startdate], [enddate], [duration], [spacecraftid], [scileaderid]) VALUES (2, CAST(N'2025-01-10' AS Date), N'Venus Mission', CAST(N'2025-02-10' AS Date), CAST(N'2025-03-01' AS Date), 20, 2, N'000000022V')
INSERT [dbo].[MISSION] ([IDMISSION], [ProposalDate], [description], [startdate], [enddate], [duration], [spacecraftid], [scileaderid]) VALUES (3, CAST(N'2025-01-15' AS Date), N'Jupiter Mission', CAST(N'2025-02-15' AS Date), NULL, NULL, 3, N'000000023W')
INSERT [dbo].[MISSION] ([IDMISSION], [ProposalDate], [description], [startdate], [enddate], [duration], [spacecraftid], [scileaderid]) VALUES (5, CAST(N'2025-02-01' AS Date), N'Valid Mission', CAST(N'2025-03-01' AS Date), NULL, NULL, 4, N'000000022V')
GO
INSERT [dbo].[MISSION_PLANET] ([IDMISSION], [codeplanet], [objective]) VALUES (1, N'P1', N'Search life')
INSERT [dbo].[MISSION_PLANET] ([IDMISSION], [codeplanet], [objective]) VALUES (2, N'P2', N'Study atmosphere')
INSERT [dbo].[MISSION_PLANET] ([IDMISSION], [codeplanet], [objective]) VALUES (3, N'P3', N'Gas analysis')
GO
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P1', N'Mars', CAST(225.00 AS Decimal(12, 2)), N'Milky Way')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P10', N'HD 209458 b', CAST(150.00 AS Decimal(12, 2)), N'Pegasus')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P11', N'Gliese 581g', CAST(20.00 AS Decimal(12, 2)), N'Libra')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P12', N'WASP-12b', CAST(1400.00 AS Decimal(12, 2)), N'Auriga')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P2', N'Venus', CAST(261.00 AS Decimal(12, 2)), N'Milky Way')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P3', N'Jupiter', CAST(588.00 AS Decimal(12, 2)), N'Milky Way')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P4', N'Saturn', CAST(1200.00 AS Decimal(12, 2)), N'Milky Way')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P5', N'Neptune', CAST(4300.00 AS Decimal(12, 2)), N'Milky Way')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P6', N'Pluto', CAST(5900.00 AS Decimal(12, 2)), N'Milky Way')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P7', N'Kepler-22b', CAST(600000.00 AS Decimal(12, 2)), N'Kepler')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P8', N'Proxima b', CAST(4.20 AS Decimal(12, 2)), N'Alpha Centauri')
INSERT [dbo].[PLANET] ([codeplanet], [name], [DtE], [galaxy]) VALUES (N'P9', N'TRAPPIST-1d', CAST(39.00 AS Decimal(12, 2)), N'TRAPPIST')
GO
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000021U', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000022V', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000023W', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000024X', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000025Y', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000026Z', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000027A', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000028B', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000029C', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000030D', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000031E', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000032F', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000033G', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000034H', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000035I', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000036J', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000037K', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000038L', N'aerospace engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000039M', N'mathematical engineer')
INSERT [dbo].[SCIENTIST] ([DNISCI], [degree_sc]) VALUES (N'000000040N', N'aerospace engineer')
GO
INSERT [dbo].[SCIENTIST_MISSION] ([DNISCI], [IDMISSION]) VALUES (N'000000021U', 1)
INSERT [dbo].[SCIENTIST_MISSION] ([DNISCI], [IDMISSION]) VALUES (N'000000022V', 1)
INSERT [dbo].[SCIENTIST_MISSION] ([DNISCI], [IDMISSION]) VALUES (N'000000022V', 2)
INSERT [dbo].[SCIENTIST_MISSION] ([DNISCI], [IDMISSION]) VALUES (N'000000023W', 2)
INSERT [dbo].[SCIENTIST_MISSION] ([DNISCI], [IDMISSION]) VALUES (N'000000023W', 3)
INSERT [dbo].[SCIENTIST_MISSION] ([DNISCI], [IDMISSION]) VALUES (N'000000024X', 3)
GO
SET IDENTITY_INSERT [dbo].[SPACECRAFT] ON 

INSERT [dbo].[SPACECRAFT] ([IDSPACECRAFT], [name], [power], [capacity]) VALUES (1, N'Orion', 1000, CAST(20.00 AS Decimal(10, 2)))
INSERT [dbo].[SPACECRAFT] ([IDSPACECRAFT], [name], [power], [capacity]) VALUES (2, N'Apollo-X', 1200, CAST(25.00 AS Decimal(10, 2)))
INSERT [dbo].[SPACECRAFT] ([IDSPACECRAFT], [name], [power], [capacity]) VALUES (3, N'Nova-1', 900, CAST(15.00 AS Decimal(10, 2)))
INSERT [dbo].[SPACECRAFT] ([IDSPACECRAFT], [name], [power], [capacity]) VALUES (4, N'Galaxy Cruiser', 1500, CAST(30.00 AS Decimal(10, 2)))
INSERT [dbo].[SPACECRAFT] ([IDSPACECRAFT], [name], [power], [capacity]) VALUES (5, N'DeepSpace', 2000, CAST(40.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[SPACECRAFT] OFF
GO
ALTER TABLE [dbo].[ASTRONAUT]  WITH CHECK ADD FOREIGN KEY([DNIAST])
REFERENCES [dbo].[EMPLOYEE] ([DNIEMP])
GO
ALTER TABLE [dbo].[ASTRONAUT_MISSION]  WITH CHECK ADD FOREIGN KEY([IDASTRONAUT])
REFERENCES [dbo].[ASTRONAUT] ([DNIAST])
GO
ALTER TABLE [dbo].[ASTRONAUT_MISSION]  WITH CHECK ADD FOREIGN KEY([IDMISSION])
REFERENCES [dbo].[MISSION] ([IDMISSION])
GO
ALTER TABLE [dbo].[EXPERIMENT_MISSION]  WITH CHECK ADD FOREIGN KEY([IDEXPERIMENT])
REFERENCES [dbo].[EXPERIMENT] ([IDEXPERIMENT])
GO
ALTER TABLE [dbo].[EXPERIMENT_MISSION]  WITH CHECK ADD FOREIGN KEY([IDMISSION])
REFERENCES [dbo].[MISSION] ([IDMISSION])
GO
ALTER TABLE [dbo].[MISSION]  WITH CHECK ADD FOREIGN KEY([scileaderid])
REFERENCES [dbo].[SCIENTIST] ([DNISCI])
GO
ALTER TABLE [dbo].[MISSION]  WITH CHECK ADD FOREIGN KEY([spacecraftid])
REFERENCES [dbo].[SPACECRAFT] ([IDSPACECRAFT])
GO
ALTER TABLE [dbo].[MISSION_PLANET]  WITH CHECK ADD FOREIGN KEY([codeplanet])
REFERENCES [dbo].[PLANET] ([codeplanet])
GO
ALTER TABLE [dbo].[MISSION_PLANET]  WITH CHECK ADD FOREIGN KEY([IDMISSION])
REFERENCES [dbo].[MISSION] ([IDMISSION])
GO
ALTER TABLE [dbo].[SCIENTIST]  WITH CHECK ADD FOREIGN KEY([DNISCI])
REFERENCES [dbo].[EMPLOYEE] ([DNIEMP])
GO
ALTER TABLE [dbo].[SCIENTIST_MISSION]  WITH CHECK ADD FOREIGN KEY([DNISCI])
REFERENCES [dbo].[SCIENTIST] ([DNISCI])
GO
ALTER TABLE [dbo].[SCIENTIST_MISSION]  WITH CHECK ADD FOREIGN KEY([IDMISSION])
REFERENCES [dbo].[MISSION] ([IDMISSION])
GO
ALTER TABLE [dbo].[ASTRONAUT]  WITH CHECK ADD CHECK  (([degree_ast]='physical sciences' OR [degree_ast]='biological sciences' OR [degree_ast]='computer engineer' OR [degree_ast]='aerospace engineer'))
GO
ALTER TABLE [dbo].[EMPLOYEE]  WITH CHECK ADD CHECK  (([DNIEMP] like '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][A-Z]'))
GO
ALTER TABLE [dbo].[EMPLOYEE]  WITH CHECK ADD CHECK  (([phone] like '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'))
GO
ALTER TABLE [dbo].[EXPERIMENT_MISSION]  WITH CHECK ADD CHECK  (([status]='completed' OR [status]='in progress' OR [status]='planned'))
GO
ALTER TABLE [dbo].[SCIENTIST]  WITH CHECK ADD CHECK  (([degree_sc]='aerospace engineer' OR [degree_sc]='mathematical engineer'))
GO
/****** Object:  StoredProcedure [dbo].[EXPERIMENTS_MISSIONS]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[EXPERIMENTS_MISSIONS]
AS
BEGIN
    DECLARE @idexp VARCHAR(10)
    DECLARE @name VARCHAR(100)
    DECLARE @field VARCHAR(100)
    DECLARE @desc VARCHAR(300)

    DECLARE @mission INT
    DECLARE @mname VARCHAR(200)
    DECLARE @start DATE
    DECLARE @end DATE
    DECLARE @status VARCHAR(20)
    DECLARE @result VARCHAR(300)

    DECLARE @list VARCHAR(MAX) = ''

    DECLARE exp_cursor CURSOR FOR
    SELECT IDEXPERIMENT, name, field, description
    FROM EXPERIMENT

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @idexp, @name, @field, @desc

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @list = @list + '....................................................................' + CHAR(10)
        SET @list = @list +
            'Id: ' + CAST(@idexp AS CHAR(10)) +
            'Name: ' + CAST(@name AS CHAR(25)) +
            'Field: ' + CAST(@field AS CHAR(20)) + CHAR(10)

        SET @list = @list + 'Desc: ' + @desc + CHAR(10)
        SET @list = @list + '....................................................................' + CHAR(10) + CHAR(10)

        DECLARE mission_cursor CURSOR FOR
        SELECT IDMISSION, startdate, enddate, status, result
        FROM EXPERIMENT_MISSION
        WHERE IDEXPERIMENT = @idexp

        OPEN mission_cursor
        FETCH NEXT FROM mission_cursor INTO @mission, @start, @end, @status, @result

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @mname = description
            FROM MISSION
            WHERE IDMISSION = @mission

            SET @list = @list + CHAR(9) +
                CAST(@mname AS CHAR(25)) +
                'Start Exp: ' + CAST(@start AS CHAR(12)) +
                'Finish Exp: ' + CAST(ISNULL(CONVERT(VARCHAR,@end),'NULL') AS CHAR(12)) +
                CAST(@status AS CHAR(15)) + CHAR(10)

            SET @list = @list + CHAR(9) + 'Result: ' + ISNULL(@result,'NULL') + CHAR(10) + CHAR(10)

            FETCH NEXT FROM mission_cursor INTO @mission, @start, @end, @status, @result
        END

        CLOSE mission_cursor
        DEALLOCATE mission_cursor

        FETCH NEXT FROM exp_cursor INTO @idexp, @name, @field, @desc
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor

    PRINT @list
END

--EXEC EXPERIMENTS_MISSIONS;
GO
/****** Object:  StoredProcedure [dbo].[MISSIONS_FINISHED]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[MISSIONS_FINISHED]
AS
BEGIN
    DECLARE @idmission INT
    DECLARE @desc VARCHAR(200)
    DECLARE @start DATE
    DECLARE @end DATE
    DECLARE @proposal DATE
    DECLARE @duration INT
    DECLARE @spacecraft INT
    DECLARE @leader CHAR(10)

    DECLARE @nameSC VARCHAR(100)
    DECLARE @power INT
    DECLARE @capacity DECIMAL(10,2)

    DECLARE @list VARCHAR(MAX) = ''

    DECLARE mission_cursor CURSOR FOR
    SELECT IDMISSION
    FROM MISSION
    WHERE enddate IS NOT NULL

    OPEN mission_cursor
    FETCH NEXT FROM mission_cursor INTO @idmission

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT 
            @desc = description,
            @start = startdate,
            @end = enddate,
            @proposal = ProposalDate,
            @duration = duration,
            @spacecraft = spacecraftid,
            @leader = scileaderid
        FROM MISSION
        WHERE IDMISSION = @idmission

        SELECT 
            @nameSC = name,
            @power = power,
            @capacity = capacity
        FROM SPACECRAFT
        WHERE IDSPACECRAFT = @spacecraft

        SET @list = @list +
            'Spacecraft: ' + CAST(@nameSC AS CHAR(30)) +
            'Power: ' + CAST(@power AS CHAR(15)) +
            'Capacity: ' + CAST(@capacity AS CHAR(10)) + CHAR(10) + CHAR(10)

        DECLARE @planet VARCHAR(100)
        DECLARE @galaxy VARCHAR(100)
        DECLARE @code VARCHAR(10)
        DECLARE @objective VARCHAR(300)

        SET @list = @list + SPACE(5) + 'PLANETS' + CHAR(10)
        SET @list = @list + SPACE(5) + '--------------------------------------------------------------' + CHAR(10)

        DECLARE planet_cursor CURSOR FOR
        SELECT codeplanet, objective
        FROM MISSION_PLANET
        WHERE IDMISSION = @idmission

        OPEN planet_cursor
        FETCH NEXT FROM planet_cursor INTO @code, @objective

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @planet = name, @galaxy = galaxy
            FROM PLANET
            WHERE codeplanet = @code

            SET @list = @list + SPACE(5) +
                CAST(@planet + '(' + @galaxy + ')' AS CHAR(35)) +
                CAST(@code AS CHAR(10)) + CHAR(10)

            SET @list = @list + SPACE(5) +
                'Objectives: ' + @objective + CHAR(10)

            FETCH NEXT FROM planet_cursor INTO @code, @objective
        END

        CLOSE planet_cursor
        DEALLOCATE planet_cursor

        DECLARE @dniA CHAR(10)
        DECLARE @nameA VARCHAR(100)
        DECLARE @phone CHAR(9)
        DECLARE @degreeA VARCHAR(50)
        DECLARE @rol VARCHAR(50)

        SET @list = @list + CHAR(10) + SPACE(5) + 'ASTRONAUTS' + CHAR(10)
        SET @list = @list + SPACE(5) + '--------------------------------------------------------------' + CHAR(10)

        DECLARE ast_cursor CURSOR FOR
        SELECT IDASTRONAUT, rol
        FROM ASTRONAUT_MISSION
        WHERE IDMISSION = @idmission

        OPEN ast_cursor
        FETCH NEXT FROM ast_cursor INTO @dniA, @rol

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @nameA = name, @phone = phone
            FROM EMPLOYEE
            WHERE DNIEMP = @dniA

            SELECT @degreeA = degree_ast
            FROM ASTRONAUT
            WHERE DNIAST = @dniA

            SET @list = @list + SPACE(5) +
                CAST(@nameA AS CHAR(25)) +
                CAST(@phone AS CHAR(15)) +
                CAST(@degreeA AS CHAR(25)) +
                CAST(@rol AS CHAR(15)) + CHAR(10)

            FETCH NEXT FROM ast_cursor INTO @dniA, @rol
        END

        CLOSE ast_cursor
        DEALLOCATE ast_cursor

        DECLARE @dniS CHAR(10)
        DECLARE @nameS VARCHAR(100)
        DECLARE @degreeS VARCHAR(50)

        SET @list = @list + CHAR(10) + SPACE(5) + 'SCIENTIST' + CHAR(10)
        SET @list = @list + SPACE(5) + '--------------------------------------------------------------' + CHAR(10)

        DECLARE sci_cursor CURSOR FOR
        SELECT DNISCI
        FROM SCIENTIST_MISSION
        WHERE IDMISSION = @idmission

        OPEN sci_cursor
        FETCH NEXT FROM sci_cursor INTO @dniS

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @nameS = name
            FROM EMPLOYEE
            WHERE DNIEMP = @dniS

            SELECT @degreeS = degree_sc
            FROM SCIENTIST
            WHERE DNISCI = @dniS

            IF @dniS = @leader
                SET @list = @list + SPACE(5) +
                    CAST(@nameS AS CHAR(25)) +
                    CAST(@degreeS AS CHAR(25)) +
                    'leader' + CHAR(10)
            ELSE
                SET @list = @list + SPACE(5) +
                    CAST(@nameS AS CHAR(25)) +
                    CAST(@degreeS AS CHAR(25)) +
                    'scientist' + CHAR(10)

            FETCH NEXT FROM sci_cursor INTO @dniS
        END

        CLOSE sci_cursor
        DEALLOCATE sci_cursor

        SET @list = @list + CHAR(10) +
            '***************************************' + CHAR(10) +
            CAST(@desc AS CHAR(25)) +
            'start: ' + CAST(@start AS CHAR(12)) +
            'finish: ' + CAST(@end AS CHAR(12)) + CHAR(10) +
            SPACE(35) +
            'proposed: ' + CAST(@proposal AS CHAR(12)) +
            'Total time: ' + CAST(@duration AS CHAR(10)) + CHAR(10) + CHAR(10)

        FETCH NEXT FROM mission_cursor INTO @idmission
    END

    CLOSE mission_cursor
    DEALLOCATE mission_cursor

    PRINT @list
END

--EXEC MISSIONS_FINISHED;
GO
/****** Object:  StoredProcedure [dbo].[MISSIONS_PARTICIPANTS]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[MISSIONS_PARTICIPANTS]
    @mission_name VARCHAR(200)
AS
BEGIN
    DECLARE @idmission INT
    DECLARE @desc VARCHAR(200)
    DECLARE @start DATE
    DECLARE @end DATE
    DECLARE @proposal DATE
    DECLARE @spacecraft INT
    DECLARE @leader CHAR(10)

    DECLARE @nameSC VARCHAR(100)
    DECLARE @power INT
    DECLARE @capacity DECIMAL(10,2)

    DECLARE @list VARCHAR(MAX) = ''

    SELECT @idmission = IDMISSION
    FROM MISSION
    WHERE description = @mission_name

    SELECT 
        @desc = description,
        @start = startdate,
        @end = enddate,
        @proposal = ProposalDate,
        @spacecraft = spacecraftid,
        @leader = scileaderid
    FROM MISSION
    WHERE IDMISSION = @idmission

    SET @list = '---------------------------------------------------------------------------------------' + CHAR(10)
    SET @list = @list + 
        CAST(@desc AS CHAR(25)) +
        'D.start: ' + CAST(@start AS CHAR(12)) +
        'D.finish: ' + CAST(ISNULL(CONVERT(VARCHAR,@end),'NULL') AS CHAR(12)) +
        'D.proposal: ' + CAST(@proposal AS CHAR(12)) + CHAR(10)

    SELECT 
        @nameSC = name,
        @power = power,
        @capacity = capacity
    FROM SPACECRAFT
    WHERE IDSPACECRAFT = @spacecraft

    SET @list = @list + '---------------------------------------------------------------------------------------' + CHAR(10)
    SET @list = @list + SPACE(5) +
        'Spacecraft: ' + CAST(@nameSC AS CHAR(15)) +
        'Power: ' + CAST(@power AS CHAR(10)) +
        'Capacity: ' + CAST(@capacity AS CHAR(10)) + CHAR(10) + CHAR(10)

    DECLARE @dniA CHAR(10)
    DECLARE @nameA VARCHAR(100)
    DECLARE @rol VARCHAR(50)
    DECLARE @dob DATE
    DECLARE @age INT

    SET @list = @list + SPACE(5) + 'Astronauts' + CHAR(10)
    SET @list = @list + SPACE(5) + '**********************************************' + CHAR(10)

    DECLARE ast_cursor CURSOR FOR
    SELECT IDASTRONAUT, rol
    FROM ASTRONAUT_MISSION
    WHERE IDMISSION = @idmission

    OPEN ast_cursor
    FETCH NEXT FROM ast_cursor INTO @dniA, @rol

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @nameA = name, @dob = dob
        FROM EMPLOYEE
        WHERE DNIEMP = @dniA

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        SET @list = @list + SPACE(5) +
            CAST(@nameA AS CHAR(25)) +
            'age: ' + CAST(@age AS CHAR(5)) +
            CAST(@rol AS CHAR(15)) + CHAR(10)

        FETCH NEXT FROM ast_cursor INTO @dniA, @rol
    END

    CLOSE ast_cursor
    DEALLOCATE ast_cursor

    DECLARE @dniS CHAR(10)
    DECLARE @nameS VARCHAR(100)

    SET @list = @list + CHAR(10) + SPACE(5) + 'Scientist' + CHAR(10)
    SET @list = @list + SPACE(5) + '**********************************************' + CHAR(10)

    DECLARE sci_cursor CURSOR FOR
    SELECT DNISCI
    FROM SCIENTIST_MISSION
    WHERE IDMISSION = @idmission

    OPEN sci_cursor
    FETCH NEXT FROM sci_cursor INTO @dniS

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @nameS = name, @dob = dob
        FROM EMPLOYEE
        WHERE DNIEMP = @dniS

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        IF @dniS = @leader
            SET @list = @list + SPACE(5) +
                CAST(@nameS AS CHAR(25)) +
                'age: ' + CAST(@age AS CHAR(5)) +
                CAST('scientist leader' AS CHAR(20)) + CHAR(10)
        ELSE
            SET @list = @list + SPACE(5) +
                CAST(@nameS AS CHAR(25)) +
                'age: ' + CAST(@age AS CHAR(5)) +
                CAST('scientist' AS CHAR(20)) + CHAR(10)

        FETCH NEXT FROM sci_cursor INTO @dniS
    END

    CLOSE sci_cursor
    DEALLOCATE sci_cursor

    PRINT @list
END

--EXEC MISSIONS_PARTICIPANTS 'Mars Mission';
GO
/****** Object:  StoredProcedure [dbo].[NON_PARTICIPANTS]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[NON_PARTICIPANTS]
AS
BEGIN
    DECLARE @dni CHAR(10)
    DECLARE @name VARCHAR(100)
    DECLARE @dob DATE
    DECLARE @phone CHAR(9)
    DECLARE @age INT

    DECLARE @phd BIT
    DECLARE @years INT
    DECLARE @training BIT
    DECLARE @degreeA VARCHAR(50)

    DECLARE @degreeS VARCHAR(50)

    DECLARE @list VARCHAR(MAX) = ''

    SET @list = 'ASTRONAUTS' + CHAR(10)
    SET @list = @list + '------------------------------------------------------------------' + CHAR(10)

    DECLARE ast_cursor CURSOR FOR
    SELECT DNIAST
    FROM ASTRONAUT
    WHERE DNIAST NOT IN (
        SELECT IDASTRONAUT FROM ASTRONAUT_MISSION
    )

    OPEN ast_cursor
    FETCH NEXT FROM ast_cursor INTO @dni

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @name = name, @dob = dob, @phone = phone
        FROM EMPLOYEE
        WHERE DNIEMP = @dni

        SELECT @phd = PhD, @years = ResearchYears, @training = InTraining, @degreeA = degree_ast
        FROM ASTRONAUT
        WHERE DNIAST = @dni

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        SET @list = @list +
            CAST(@dni AS CHAR(12)) +
            CAST(@name AS CHAR(25)) +
            CAST(@dob AS CHAR(12)) +
            'age: ' + CAST(@age AS CHAR(5)) + CHAR(10)

        SET @list = @list +
            'phd: ' + CASE WHEN @phd = 1 THEN 'yes' ELSE 'no' END +
            SPACE(10) +
            'years exp: ' + CAST(@years AS CHAR(5)) +
            SPACE(5) +
            'period training: ' + CASE WHEN @training = 1 THEN 'yes' ELSE 'no' END + CHAR(10)

        SET @list = @list +
            CAST(@degreeA AS CHAR(25)) +
            'phone: ' + @phone + CHAR(10) + CHAR(10)

        FETCH NEXT FROM ast_cursor INTO @dni
    END

    CLOSE ast_cursor
    DEALLOCATE ast_cursor

    SET @list = @list + 'SCIENTIST' + CHAR(10)
    SET @list = @list + '------------------------------------------------------------------' + CHAR(10)

    DECLARE sci_cursor CURSOR FOR
    SELECT DNISCI
    FROM SCIENTIST
    WHERE DNISCI NOT IN (
        SELECT DNISCI FROM SCIENTIST_MISSION
    )

    OPEN sci_cursor
    FETCH NEXT FROM sci_cursor INTO @dni

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @name = name, @dob = dob
        FROM EMPLOYEE
        WHERE DNIEMP = @dni

        SELECT @degreeS = degree_sc
        FROM SCIENTIST
        WHERE DNISCI = @dni

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        SET @list = @list +
            CAST(@dni AS CHAR(12)) +
            CAST(@name AS CHAR(25)) +
            CAST(@dob AS CHAR(12)) +
            'age: ' + CAST(@age AS CHAR(5)) + CHAR(10)

        SET @list = @list +
            CAST(@degreeS AS CHAR(30)) + CHAR(10) + CHAR(10)

        FETCH NEXT FROM sci_cursor INTO @dni
    END

    CLOSE sci_cursor
    DEALLOCATE sci_cursor

    PRINT @list
END

--EXEC NON_PARTICIPANTS;
GO
/****** Object:  Trigger [dbo].[TRIG_ASTRONAUT_MISSION]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   TRIGGER [dbo].[TRIG_ASTRONAUT_MISSION]
ON [dbo].[ASTRONAUT_MISSION]
AFTER INSERT
AS
BEGIN
    DECLARE @dni CHAR(10)
    DECLARE @mission INT
    DECLARE @rol VARCHAR(50)

    DECLARE ast_cursor CURSOR FOR
    SELECT IDASTRONAUT, IDMISSION, rol
    FROM inserted

    OPEN ast_cursor
    FETCH NEXT FROM ast_cursor INTO @dni, @mission, @rol

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- comprobar dni
        IF NOT EXISTS (
            SELECT 1
            FROM ASTRONAUT
            WHERE DNIAST = @dni
        )
        BEGIN
            print'The dni inserted is not correct'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- phd sin entrenar y menos de 3 missions
        IF EXISTS (
            SELECT 1
            FROM ASTRONAUT
            WHERE DNIAST = @dni
              AND (PhD = 0 OR ResearchYears < 3 OR InTraining = 1)
        )
        BEGIN
            print'The astronaut does not meet the requirements to participate in it'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- que la mision no este acabada
        IF EXISTS (
            SELECT 1
            FROM MISSION
            WHERE IDMISSION = @mission
              AND enddate IS NOT NULL
        )
        BEGIN
            print'The mission is already finished'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- 1 piloto y 1 copiloto solo
        IF @rol = 'pilot'
        BEGIN
            IF (
                SELECT COUNT(*)
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'pilot'
            ) > 1
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END

            IF EXISTS (
                SELECT 1
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'backup'
                  AND IDASTRONAUT = @dni
            )
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END
        END

        IF @rol = 'backup'
        BEGIN
            IF (
                SELECT COUNT(*)
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'backup'
            ) > 1
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END

            IF EXISTS (
                SELECT 1
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'pilot'
                  AND IDASTRONAUT = @dni
            )
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END
        END

        -- max 3 mis
        IF (
            SELECT COUNT(*)
            FROM ASTRONAUT_MISSION
            WHERE IDASTRONAUT = @dni
        ) > 3
        BEGIN
            print'The astronaut has already participated in 3 missions'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- max 6 ast
        IF (
            SELECT COUNT(*)
            FROM ASTRONAUT_MISSION
            WHERE IDMISSION = @mission
        ) > 6
        BEGIN
            RAISERROR('There are already 6 astronauts selected',16,1)
            ROLLBACK TRANSACTION
            RETURN
        END

        -- que no este en otra mision no finalizada
        IF EXISTS (
            SELECT 1
            FROM ASTRONAUT_MISSION
            WHERE IDASTRONAUT = @dni
              AND IDMISSION IN (
                    SELECT IDMISSION
                    FROM MISSION
                    WHERE enddate IS NULL
              )
              AND IDMISSION <> @mission
        )
        BEGIN
            print'The astronaut selected is working in a mission now'
            ROLLBACK TRANSACTION
            RETURN
        END

        FETCH NEXT FROM ast_cursor INTO @dni, @mission, @rol
    END

    CLOSE ast_cursor
    DEALLOCATE ast_cursor
END;
GO
ALTER TABLE [dbo].[ASTRONAUT_MISSION] ENABLE TRIGGER [TRIG_ASTRONAUT_MISSION]
GO
/****** Object:  Trigger [dbo].[TRIG_EXPERIMENT_FINISHED]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   TRIGGER [dbo].[TRIG_EXPERIMENT_FINISHED]
ON [dbo].[EXPERIMENT_MISSION]
AFTER UPDATE
AS
BEGIN
    DECLARE @mission INT
    DECLARE @exp VARCHAR(10)
    DECLARE @end DATE
    DECLARE @result VARCHAR(300)

    DECLARE exp_cursor CURSOR FOR
    SELECT IDMISSION, IDEXPERIMENT, enddate, result
    FROM inserted

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @mission, @exp, @end, @result

    WHILE @@FETCH_STATUS = 0
    BEGIN
        
        IF @end IS NOT NULL AND @result IS NOT NULL
        BEGIN
            UPDATE EXPERIMENT_MISSION
            SET status = 'completed'
            WHERE IDMISSION = @mission
              AND IDEXPERIMENT = @exp
        END

        FETCH NEXT FROM exp_cursor INTO @mission, @exp, @end, @result
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor
END

--prueba
--UPDATE EXPERIMENT_MISSION
--SET enddate = '2025-02-20',
--    result = 'Successful'
--WHERE IDMISSION = 1 AND IDEXPERIMENT = 'E001';
GO
ALTER TABLE [dbo].[EXPERIMENT_MISSION] ENABLE TRIGGER [TRIG_EXPERIMENT_FINISHED]
GO
/****** Object:  Trigger [dbo].[TRIG_EXPERIMENT_PLANNED]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   TRIGGER [dbo].[TRIG_EXPERIMENT_PLANNED]
ON [dbo].[EXPERIMENT_MISSION]
AFTER INSERT
AS
BEGIN
    DECLARE @mission INT
    DECLARE @exp VARCHAR(10)

    DECLARE exp_cursor CURSOR FOR
    SELECT IDMISSION, IDEXPERIMENT
    FROM inserted

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @mission, @exp

    WHILE @@FETCH_STATUS = 0
    BEGIN
        UPDATE EXPERIMENT_MISSION
        SET status = 'planned'
        WHERE IDMISSION = @mission
          AND IDEXPERIMENT = @exp

        FETCH NEXT FROM exp_cursor INTO @mission, @exp
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor
END
GO
ALTER TABLE [dbo].[EXPERIMENT_MISSION] ENABLE TRIGGER [TRIG_EXPERIMENT_PLANNED]
GO
/****** Object:  Trigger [dbo].[TRIG_EXPERIMENT_STARTED]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   TRIGGER [dbo].[TRIG_EXPERIMENT_STARTED]
ON [dbo].[EXPERIMENT_MISSION]
AFTER UPDATE
AS
BEGIN
    DECLARE @mission INT
    DECLARE @exp VARCHAR(10)
    DECLARE @start DATE

    DECLARE exp_cursor CURSOR FOR
    SELECT IDMISSION, IDEXPERIMENT, startdate
    FROM inserted

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @mission, @exp, @start

    WHILE @@FETCH_STATUS = 0
    BEGIN
        
        IF @start IS NOT NULL
        BEGIN
            UPDATE EXPERIMENT_MISSION
            SET status = 'in progress'
            WHERE IDMISSION = @mission
              AND IDEXPERIMENT = @exp
        END

        FETCH NEXT FROM exp_cursor INTO @mission, @exp, @start
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor
END;
GO
ALTER TABLE [dbo].[EXPERIMENT_MISSION] ENABLE TRIGGER [TRIG_EXPERIMENT_STARTED]
GO
/****** Object:  Trigger [dbo].[NEW_MISSION]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   TRIGGER [dbo].[NEW_MISSION]
ON [dbo].[MISSION]
AFTER INSERT
AS
BEGIN
    DECLARE @spacecraft INT
    DECLARE @mission INT

    DECLARE mission_cursor CURSOR FOR
    SELECT spacecraftid, IDMISSION
    FROM inserted

    OPEN mission_cursor
    FETCH NEXT FROM mission_cursor INTO @spacecraft, @mission

    WHILE @@FETCH_STATUS = 0
    BEGIN
        
        IF EXISTS (
            SELECT 1
            FROM MISSION
            WHERE spacecraftid = @spacecraft
              AND enddate IS NULL
              AND IDMISSION <> @mission
        )
        BEGIN
            print 'The spacecraft selected is not available'
            ROLLBACK TRANSACTION
            RETURN
        END

        FETCH NEXT FROM mission_cursor INTO @spacecraft, @mission
    END

    CLOSE mission_cursor
    DEALLOCATE mission_cursor
END
GO
ALTER TABLE [dbo].[MISSION] ENABLE TRIGGER [NEW_MISSION]
GO
/****** Object:  Trigger [dbo].[TRIG_SCIENTIST_MISSION]    Script Date: 12/04/2026 21:40:09 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   TRIGGER [dbo].[TRIG_SCIENTIST_MISSION]
ON [dbo].[SCIENTIST_MISSION]
AFTER INSERT
AS
BEGIN
    DECLARE @dni CHAR(10)
    DECLARE @mission INT

    DECLARE sci_cursor CURSOR FOR
    SELECT DNISCI, IDMISSION
    FROM inserted

    OPEN sci_cursor
    FETCH NEXT FROM sci_cursor INTO @dni, @mission

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- 5sci por mision
        IF (
            SELECT COUNT(*)
            FROM SCIENTIST_MISSION
            WHERE IDMISSION = @mission
        ) > 5
        BEGIN
            print'There are already 5 scientists assigned to the mission'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- 1 lider por mision
        IF (
            SELECT COUNT(*)
            FROM MISSION
            WHERE IDMISSION = @mission
              AND scileaderid IN (
                    SELECT DNISCI
                    FROM SCIENTIST_MISSION
                    WHERE IDMISSION = @mission
              )
        ) > 1
        BEGIN
            print'There is already a lead scientist assigned to the mission'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- 3. Científico no puede estar en otra misión sin terminar
        IF EXISTS (
            SELECT 1
            FROM SCIENTIST_MISSION
            WHERE DNISCI = @dni
              AND IDMISSION IN (
                    SELECT IDMISSION
                    FROM MISSION
                    WHERE enddate IS NULL
              )
              AND IDMISSION <> @mission
        )
        BEGIN
            print'The scientist is working in a mission now'
            ROLLBACK TRANSACTION
            RETURN
        END

        FETCH NEXT FROM sci_cursor INTO @dni, @mission
    END

    CLOSE sci_cursor
    DEALLOCATE sci_cursor
END;

--pruebas
--mas de 5 en una mision salta
--INSERT INTO SCIENTIST_MISSION VALUES
--('000000025Y',1),
--('000000026Z',1),
--('000000027A',1),
--('000000028B',1);
--cientifico en 2 misiones activas salta
--INSERT INTO SCIENTIST_MISSION VALUES
--('000000021U',3);
GO
ALTER TABLE [dbo].[SCIENTIST_MISSION] ENABLE TRIGGER [TRIG_SCIENTIST_MISSION]
GO
