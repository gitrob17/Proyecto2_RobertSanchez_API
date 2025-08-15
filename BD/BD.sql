USE [master]
GO
/****** Object:  Database [ArcaDiaCeroDB]    Script Date: 15/8/2025 16:22:54 ******/
CREATE DATABASE [ArcaDiaCeroDB]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'ArcaDiaCeroDB', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS01\MSSQL\DATA\ArcaDiaCeroDB.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'ArcaDiaCeroDB_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL15.SQLEXPRESS01\MSSQL\DATA\ArcaDiaCeroDB_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT
GO
ALTER DATABASE [ArcaDiaCeroDB] SET COMPATIBILITY_LEVEL = 150
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [ArcaDiaCeroDB].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [ArcaDiaCeroDB] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET ARITHABORT OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET  ENABLE_BROKER 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET READ_COMMITTED_SNAPSHOT ON 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET  MULTI_USER 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [ArcaDiaCeroDB] SET DB_CHAINING OFF 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [ArcaDiaCeroDB] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [ArcaDiaCeroDB] SET QUERY_STORE = OFF
GO
USE [ArcaDiaCeroDB]
GO
/****** Object:  Table [dbo].[__EFMigrationsHistory]    Script Date: 15/8/2025 16:22:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[__EFMigrationsHistory](
	[MigrationId] [nvarchar](150) NOT NULL,
	[ProductVersion] [nvarchar](32) NOT NULL,
 CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY CLUSTERED 
(
	[MigrationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Especies]    Script Date: 15/8/2025 16:22:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Especies](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[NombreCientifico] [nvarchar](250) NULL,
	[NombreComun] [nvarchar](250) NULL,
	[Familia] [nvarchar](250) NULL,
	[Descripcion] [nvarchar](max) NULL,
 CONSTRAINT [PK_Especies] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Roles]    Script Date: 15/8/2025 16:22:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Roles](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Roles] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Semillas]    Script Date: 15/8/2025 16:22:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Semillas](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](max) NOT NULL,
	[EspecieId] [int] NOT NULL,
	[Ubicacion] [nvarchar](max) NOT NULL,
	[Cantidad] [int] NOT NULL,
	[FechaAlmacenamiento] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Semillas] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Usuarios]    Script Date: 15/8/2025 16:22:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Usuarios](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Nombre] [nvarchar](100) NOT NULL,
	[Email] [nvarchar](100) NOT NULL,
	[PasswordHash] [nvarchar](max) NOT NULL,
	[RolId] [int] NULL,
	[RolId1] [int] NULL,
 CONSTRAINT [PK_Usuarios] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20250812172521_Inicial', N'9.0.8')
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20250813214100_InitialSync', N'9.0.8')
GO
SET IDENTITY_INSERT [dbo].[Especies] ON 
GO
INSERT [dbo].[Especies] ([Id], [NombreCientifico], [NombreComun], [Familia], [Descripcion]) VALUES (2, N'Legumbrum', N'Legumbre', N'Typesetting', N'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry''s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.')
GO
INSERT [dbo].[Especies] ([Id], [NombreCientifico], [NombreComun], [Familia], [Descripcion]) VALUES (3, N'Arboreaus', N'Arborea', N'Arboles', N'Planta de tallo leñoso')
GO
INSERT [dbo].[Especies] ([Id], [NombreCientifico], [NombreComun], [Familia], [Descripcion]) VALUES (5, N'Arbustus', N'Arbusto', N'Sronse', N'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source.')
GO
SET IDENTITY_INSERT [dbo].[Especies] OFF
GO
SET IDENTITY_INSERT [dbo].[Roles] ON 
GO
INSERT [dbo].[Roles] ([Id], [Nombre]) VALUES (1, N'Administrador')
GO
INSERT [dbo].[Roles] ([Id], [Nombre]) VALUES (2, N'Usuario')
GO
SET IDENTITY_INSERT [dbo].[Roles] OFF
GO
SET IDENTITY_INSERT [dbo].[Semillas] ON 
GO
INSERT [dbo].[Semillas] ([Id], [Nombre], [EspecieId], [Ubicacion], [Cantidad], [FechaAlmacenamiento]) VALUES (2, N'Tomate', 2, N'Bodega 2', 19, CAST(N'2025-08-13T00:00:00.0000000' AS DateTime2))
GO
INSERT [dbo].[Semillas] ([Id], [Nombre], [EspecieId], [Ubicacion], [Cantidad], [FechaAlmacenamiento]) VALUES (3, N'Aguacate', 3, N'Bodega', 23, CAST(N'2025-08-15T00:00:00.0000000' AS DateTime2))
GO
INSERT [dbo].[Semillas] ([Id], [Nombre], [EspecieId], [Ubicacion], [Cantidad], [FechaAlmacenamiento]) VALUES (9, N'Cereza', 5, N'Bodega ', 0, CAST(N'2025-08-14T00:00:00.0000000' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Semillas] OFF
GO
SET IDENTITY_INSERT [dbo].[Usuarios] ON 
GO
INSERT [dbo].[Usuarios] ([Id], [Nombre], [Email], [PasswordHash], [RolId], [RolId1]) VALUES (1, N'Administrador', N'admin@correo.com', N'123123123', 1, NULL)
GO
SET IDENTITY_INSERT [dbo].[Usuarios] OFF
GO
/****** Object:  Index [IX_Semillas_EspecieId]    Script Date: 15/8/2025 16:22:55 ******/
CREATE NONCLUSTERED INDEX [IX_Semillas_EspecieId] ON [dbo].[Semillas]
(
	[EspecieId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Usuarios_RolId]    Script Date: 15/8/2025 16:22:55 ******/
CREATE NONCLUSTERED INDEX [IX_Usuarios_RolId] ON [dbo].[Usuarios]
(
	[RolId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_Usuarios_RolId1]    Script Date: 15/8/2025 16:22:55 ******/
CREATE NONCLUSTERED INDEX [IX_Usuarios_RolId1] ON [dbo].[Usuarios]
(
	[RolId1] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Semillas]  WITH CHECK ADD  CONSTRAINT [FK_Semillas_Especies_EspecieId] FOREIGN KEY([EspecieId])
REFERENCES [dbo].[Especies] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Semillas] CHECK CONSTRAINT [FK_Semillas_Especies_EspecieId]
GO
ALTER TABLE [dbo].[Usuarios]  WITH CHECK ADD  CONSTRAINT [FK_Usuarios_Roles_RolId] FOREIGN KEY([RolId])
REFERENCES [dbo].[Roles] ([Id])
GO
ALTER TABLE [dbo].[Usuarios] CHECK CONSTRAINT [FK_Usuarios_Roles_RolId]
GO
ALTER TABLE [dbo].[Usuarios]  WITH CHECK ADD  CONSTRAINT [FK_Usuarios_Roles_RolId1] FOREIGN KEY([RolId1])
REFERENCES [dbo].[Roles] ([Id])
GO
ALTER TABLE [dbo].[Usuarios] CHECK CONSTRAINT [FK_Usuarios_Roles_RolId1]
GO
USE [master]
GO
ALTER DATABASE [ArcaDiaCeroDB] SET  READ_WRITE 
GO
