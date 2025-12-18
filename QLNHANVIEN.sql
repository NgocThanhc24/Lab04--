CREATE DATABASE QLNhanVien
GO
USE [QLNhanVien];
GO

/*===============================================================
  TẠO BẢNG PHÒNG
===============================================================*/
SET ANSI_NULLS ON;
GO
SET QUOTED_IDENTIFIER ON;
GO

CREATE TABLE dbo.Phong (
    MaPhong INT IDENTITY(1,1) NOT NULL,
    TenPhong NVARCHAR(50) NULL,
    CONSTRAINT PK_Phong PRIMARY KEY CLUSTERED (MaPhong ASC)
);
GO

/*===============================================================
  TẠO BẢNG NHÂN VIÊN
===============================================================*/
CREATE TABLE dbo.NhanVien (
    MaNV INT IDENTITY(1,1) NOT NULL,
    HoNV NVARCHAR(50) NULL,
    TenNV NVARCHAR(50) NULL,
    Phai BIT NULL,
    NgaySinh DATE NULL,
    NoiSinh NVARCHAR(50) NULL,
    MaPhong INT NULL,
    CONSTRAINT PK_NhanVien PRIMARY KEY CLUSTERED (MaNV ASC)
);
GO

/*===============================================================
  THÊM DỮ LIỆU VÀO BẢNG PHÒNG
===============================================================*/
SET IDENTITY_INSERT dbo.Phong ON;

INSERT dbo.Phong (MaPhong, TenPhong) VALUES
(1, N'Phòng tổ chức nhân sự'),
(2, N'Phòng kinh doanh'),
(3, N'Phòng tài chính kế toán'),
(4, N'Phòng sản xuất'),
(5, N'Phòng tiếp thị sản phẩm');

SET IDENTITY_INSERT dbo.Phong OFF;
GO

/*===============================================================
  THÊM DỮ LIỆU VÀO BẢNG NHÂN VIÊN
===============================================================*/
SET IDENTITY_INSERT dbo.NhanVien ON;

INSERT dbo.NhanVien (MaNV, HoNV, TenNV, Phai, NgaySinh, NoiSinh, MaPhong) VALUES
(1, N'Nguyễn Văn', N'Hải', 1, '1976-03-02', N'TP.HCM', 1),
(2, N'Trần Văn', N'Chính', 1, '1970-05-12', N'TP.HCM', 2),
(3, N'Trần Anh', N'Tuấn', 1, '1985-12-25', N'Long An', 1),
(4, N'Lê Khắc', N'Chương', 1, '1970-03-09', N'Sài Gòn', 2),
(5, N'Trần Thanh', N'Mai', 0, '1990-07-08', N'Bến Tre', 1),
(6, N'Trần Thị Thu', N'Thủy', 0, '1970-09-15', N'Sài Gòn', 2),
(7, N'Trần Thị', N'Thanh', 0, '1982-09-04', N'TP.HCM', 1),
(8, N'Lê Thanh', N'Liêm', 1, '1981-10-05', N'TP.HCM', 2),
(9, N'Nguyễn Phú', N'Thành', 1, '1980-12-31', N'Sài Gòn', 3),
(10, N'Bùi Tấn', N'Tài', 1, '1987-01-19', N'Đồng Nai', 2),
(11, N'Trần Thị Hoài', N'Thương', 0, '1991-05-29', N'Long An', 3),
(12, N'Mạc Anh', N'Khoa', 1, '1971-10-25', N'Sài Gòn', 1),
(13, N'Trương Thị', N'Hoa', 0, '1972-02-03', N'Sài Gòn', 1),
(14, N'Trần Thị Thu', N'Thủy', 0, '1998-02-27', N'TP.HCM', 3);

SET IDENTITY_INSERT dbo.NhanVien OFF;
GO

/*===============================================================
  TẠO KHÓA NGOẠI
===============================================================*/
ALTER TABLE dbo.NhanVien
ADD CONSTRAINT FK_NhanVien_Phong
    FOREIGN KEY (MaPhong)
    REFERENCES dbo.Phong(MaPhong);
GO