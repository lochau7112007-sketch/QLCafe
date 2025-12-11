
-- --------------------------------------------------
-- Entity Designer DDL Script for SQL Server 2005, 2008, 2012 and Azure
-- --------------------------------------------------
-- Date Created: 12/09/2025 15:54:27
-- Generated from EDMX file: C:\Users\ADMIN\Downloads\QL CAFE\QL CAFE\QL CAFE\prj2\project2\DA2_QLCHCFMH.edmx
-- --------------------------------------------------

SET QUOTED_IDENTIFIER OFF;
GO
USE [DA2_QLCHCFMH];
GO
IF SCHEMA_ID(N'dbo') IS NULL EXECUTE(N'CREATE SCHEMA [dbo]');
GO

-- --------------------------------------------------
-- Dropping existing FOREIGN KEY constraints
-- --------------------------------------------------


-- --------------------------------------------------
-- Dropping existing tables
-- --------------------------------------------------


-- --------------------------------------------------
-- Creating all tables
-- --------------------------------------------------

-- Creating table 'ChiTietPhieuNhaps'
CREATE TABLE [dbo].[ChiTietPhieuNhaps] (
    [Mapn] nchar(10)  NOT NULL,
    [Masp] nchar(10)  NOT NULL,
    [Tensp] nvarchar(50)  NULL,
    [Dongia] float  NULL,
    [Soluong] int  NULL,
    [Thanhtien] float  NULL
);
GO

-- Creating table 'ChiTietPhieuXuats'
CREATE TABLE [dbo].[ChiTietPhieuXuats] (
    [Mapx] nchar(10)  NOT NULL,
    [Masp] nchar(10)  NOT NULL,
    [Soluong] int  NULL,
    [ThanhTien] float  NULL
);
GO

-- Creating table 'DangNhaps'
CREATE TABLE [dbo].[DangNhaps] (
    [Tendangnhap] nvarchar(20)  NOT NULL,
    [Matkhau] nvarchar(10)  NOT NULL
);
GO

-- Creating table 'NhanViens'
CREATE TABLE [dbo].[NhanViens] (
    [Manv] nchar(10)  NOT NULL,
    [Tennv] nvarchar(50)  NOT NULL,
    [Gioitinh] nvarchar(10)  NOT NULL,
    [Dienthoai] nvarchar(50)  NOT NULL,
    [Diachi] nvarchar(50)  NOT NULL,
    [Socmnd] nvarchar(50)  NOT NULL
);
GO

-- Creating table 'PhieuNhaps'
CREATE TABLE [dbo].[PhieuNhaps] (
    [Mapn] nchar(10)  NOT NULL,
    [Manvnhap] nchar(10)  NOT NULL,
    [Tennvnhap] nvarchar(50)  NOT NULL,
    [Ngaynhap] datetime  NOT NULL,
    [Tennguoigiaohang] nvarchar(50)  NOT NULL
);
GO

-- Creating table 'PhieuXuats'
CREATE TABLE [dbo].[PhieuXuats] (
    [Mapx] nchar(10)  NOT NULL,
    [Manvxuat] nchar(10)  NULL,
    [Ngayxuat] datetime  NULL,
    [Banso] nchar(10)  NULL
);
GO

-- Creating table 'SanPhams'
CREATE TABLE [dbo].[SanPhams] (
    [Masp] nchar(10)  NOT NULL,
    [Tensp] nvarchar(50)  NOT NULL,
    [Dongia] float  NOT NULL,
    [Donvitinh] nvarchar(50)  NOT NULL,
    [Loaisp] nvarchar(50)  NOT NULL
);
GO

-- Creating table 'sysdiagrams'
CREATE TABLE [dbo].[sysdiagrams] (
    [name] nvarchar(128)  NOT NULL,
    [principal_id] int  NOT NULL,
    [diagram_id] int IDENTITY(1,1) NOT NULL,
    [version] int  NULL,
    [definition] varbinary(max)  NULL
);
GO

-- Creating table 'Entity1'
CREATE TABLE [dbo].[Entity1] (
    [Id] int IDENTITY(1,1) NOT NULL
);
GO

-- --------------------------------------------------
-- Creating all PRIMARY KEY constraints
-- --------------------------------------------------

-- Creating primary key on [Mapn], [Masp] in table 'ChiTietPhieuNhaps'
ALTER TABLE [dbo].[ChiTietPhieuNhaps]
ADD CONSTRAINT [PK_ChiTietPhieuNhaps]
    PRIMARY KEY CLUSTERED ([Mapn], [Masp] ASC);
GO

-- Creating primary key on [Mapx], [Masp] in table 'ChiTietPhieuXuats'
ALTER TABLE [dbo].[ChiTietPhieuXuats]
ADD CONSTRAINT [PK_ChiTietPhieuXuats]
    PRIMARY KEY CLUSTERED ([Mapx], [Masp] ASC);
GO

-- Creating primary key on [Tendangnhap] in table 'DangNhaps'
ALTER TABLE [dbo].[DangNhaps]
ADD CONSTRAINT [PK_DangNhaps]
    PRIMARY KEY CLUSTERED ([Tendangnhap] ASC);
GO

-- Creating primary key on [Manv] in table 'NhanViens'
ALTER TABLE [dbo].[NhanViens]
ADD CONSTRAINT [PK_NhanViens]
    PRIMARY KEY CLUSTERED ([Manv] ASC);
GO

-- Creating primary key on [Mapn] in table 'PhieuNhaps'
ALTER TABLE [dbo].[PhieuNhaps]
ADD CONSTRAINT [PK_PhieuNhaps]
    PRIMARY KEY CLUSTERED ([Mapn] ASC);
GO

-- Creating primary key on [Mapx] in table 'PhieuXuats'
ALTER TABLE [dbo].[PhieuXuats]
ADD CONSTRAINT [PK_PhieuXuats]
    PRIMARY KEY CLUSTERED ([Mapx] ASC);
GO

-- Creating primary key on [Masp] in table 'SanPhams'
ALTER TABLE [dbo].[SanPhams]
ADD CONSTRAINT [PK_SanPhams]
    PRIMARY KEY CLUSTERED ([Masp] ASC);
GO

-- Creating primary key on [diagram_id] in table 'sysdiagrams'
ALTER TABLE [dbo].[sysdiagrams]
ADD CONSTRAINT [PK_sysdiagrams]
    PRIMARY KEY CLUSTERED ([diagram_id] ASC);
GO

-- Creating primary key on [Id] in table 'Entity1'
ALTER TABLE [dbo].[Entity1]
ADD CONSTRAINT [PK_Entity1]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- --------------------------------------------------
-- Creating all FOREIGN KEY constraints
-- --------------------------------------------------

-- Creating foreign key on [Mapn] in table 'ChiTietPhieuNhaps'
ALTER TABLE [dbo].[ChiTietPhieuNhaps]
ADD CONSTRAINT [FK_ChiTietPhieuNhap_PhieuNhap]
    FOREIGN KEY ([Mapn])
    REFERENCES [dbo].[PhieuNhaps]
        ([Mapn])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating foreign key on [Masp] in table 'ChiTietPhieuNhaps'
ALTER TABLE [dbo].[ChiTietPhieuNhaps]
ADD CONSTRAINT [FK_ChiTietPhieuNhap_SanPham]
    FOREIGN KEY ([Masp])
    REFERENCES [dbo].[SanPhams]
        ([Masp])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ChiTietPhieuNhap_SanPham'
CREATE INDEX [IX_FK_ChiTietPhieuNhap_SanPham]
ON [dbo].[ChiTietPhieuNhaps]
    ([Masp]);
GO

-- Creating foreign key on [Mapx] in table 'ChiTietPhieuXuats'
ALTER TABLE [dbo].[ChiTietPhieuXuats]
ADD CONSTRAINT [FK_ChiTietPhieuXuat_PhieuXuat]
    FOREIGN KEY ([Mapx])
    REFERENCES [dbo].[PhieuXuats]
        ([Mapx])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating foreign key on [Masp] in table 'ChiTietPhieuXuats'
ALTER TABLE [dbo].[ChiTietPhieuXuats]
ADD CONSTRAINT [FK_ChiTietPhieuXuat_SanPham]
    FOREIGN KEY ([Masp])
    REFERENCES [dbo].[SanPhams]
        ([Masp])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_ChiTietPhieuXuat_SanPham'
CREATE INDEX [IX_FK_ChiTietPhieuXuat_SanPham]
ON [dbo].[ChiTietPhieuXuats]
    ([Masp]);
GO

-- Creating foreign key on [Manvnhap] in table 'PhieuNhaps'
ALTER TABLE [dbo].[PhieuNhaps]
ADD CONSTRAINT [FK_PhieuNhap_NhanVien]
    FOREIGN KEY ([Manvnhap])
    REFERENCES [dbo].[NhanViens]
        ([Manv])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_PhieuNhap_NhanVien'
CREATE INDEX [IX_FK_PhieuNhap_NhanVien]
ON [dbo].[PhieuNhaps]
    ([Manvnhap]);
GO

-- Creating foreign key on [Manvxuat] in table 'PhieuXuats'
ALTER TABLE [dbo].[PhieuXuats]
ADD CONSTRAINT [FK_PhieuXuat_NhanVien]
    FOREIGN KEY ([Manvxuat])
    REFERENCES [dbo].[NhanViens]
        ([Manv])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_PhieuXuat_NhanVien'
CREATE INDEX [IX_FK_PhieuXuat_NhanVien]
ON [dbo].[PhieuXuats]
    ([Manvxuat]);
GO

-- --------------------------------------------------
-- Script has ended
-- --------------------------------------------------