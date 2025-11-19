CREATE DATABASE QuanLyNhaHang;
GO

USE QuanLyNhaHang;
GO

CREATE TABLE NguoiDung (
    ID_ND INT PRIMARY KEY,
    Email VARCHAR(256) UNIQUE,
    MatKhau VARCHAR(20),
    TrangThai VARCHAR(10),
    VaiTro VARCHAR(20)
);

CREATE TABLE NguyenLieu (
    ID_NL INT PRIMARY KEY,
    TenNguyenLieu NVARCHAR(100),
    DonViTinh NVARCHAR(20),
    SoLuongTonKho DECIMAL(10,2) CHECK (SoLuongTonKho >= 0)
);

CREATE TABLE Ban (
    ID_Ban INT PRIMARY KEY,
    TenBan NVARCHAR(250),
    ViTri NVARCHAR(250),
    TrangThai VARCHAR(250)
);

CREATE TABLE MonAn (
    ID_MonAn INT PRIMARY KEY,
    TenMon NVARCHAR(250),
    DonGia DECIMAL(8,0) CHECK (DonGia >= 0),
    Loai NVARCHAR(250),
    TrangThai NVARCHAR(30)
);

CREATE TABLE Khachhang (
    ID_KH INT PRIMARY KEY,
    TenKhachHang NVARCHAR(250),
    NgayThamGia DATE,
    DoanhSo DECIMAL(10,0),
    DiemTichLuy DECIMAL(5,0),
    ID_ND INT UNIQUE,
    FOREIGN KEY (ID_ND) REFERENCES NguoiDung(ID_ND)
);

CREATE TABLE NhanVien (
    ID_NV INT PRIMARY KEY,
    TenNV NVARCHAR(50),
    NgayVaoLam DATE,
    SoDienThoai VARCHAR(50),
    ChucVu NVARCHAR(50),
    TinhTrang NVARCHAR(20),
    ID_ND INT UNIQUE,
    ID_NQL INT,
    FOREIGN KEY (ID_ND) REFERENCES NguoiDung(ID_ND),
    FOREIGN KEY (ID_NQL) REFERENCES NhanVien(ID_NV)
);

CREATE TABLE PhieuNhapKhau (
    ID_NK INT PRIMARY KEY,
    NgayNhapKho DATE,
    TongTien DECIMAL(10,0) CHECK (TongTien >= 0),
    ID_NV INT,
    FOREIGN KEY (ID_NV) REFERENCES NhanVien(ID_NV)
);

CREATE TABLE PhieuXuatKhau (
    ID_XK INT PRIMARY KEY,
    NgayXuatKho DATE,
    ID_NV INT,
    FOREIGN KEY (ID_NV) REFERENCES NhanVien(ID_NV)
);

CREATE TABLE CTNK (
    ID_NK INT,
    ID_NL INT,
    SoLuong DECIMAL(3,0) CHECK (SoLuong > 0),
    DonGiaNhap DECIMAL(10,0) CHECK (DonGiaNhap >= 0),
    ThanhTien DECIMAL(10,0),
    PRIMARY KEY (ID_NK, ID_NL),
    FOREIGN KEY (ID_NK) REFERENCES PhieuNhapKhau(ID_NK),
    FOREIGN KEY (ID_NL) REFERENCES NguyenLieu(ID_NL)
);

CREATE TABLE CTXK (
    ID_XK INT,
    ID_NL INT,
    SoLuong DECIMAL(3,0) CHECK (SoLuong > 0),
    PRIMARY KEY (ID_XK, ID_NL),
    FOREIGN KEY (ID_XK) REFERENCES PhieuXuatKhau(ID_XK),
    FOREIGN KEY (ID_NL) REFERENCES NguyenLieu(ID_NL)
);

CREATE TABLE HoaDon (
    ID_HoaDon INT PRIMARY KEY,
    NgayHoaDon DATE,
    TienMonAn DECIMAL(8,0),
    TongTien DECIMAL(8,0),
    TrangThai VARCHAR(250),
    ID_KH INT,
    ID_Ban INT,
    ID_NV INT,
    FOREIGN KEY (ID_KH) REFERENCES Khachhang(ID_KH),
    FOREIGN KEY (ID_Ban) REFERENCES Ban(ID_Ban),
    FOREIGN KEY (ID_NV) REFERENCES NhanVien(ID_NV)
);

CREATE TABLE CTHD (
    ID_HoaDon INT,
    ID_MonAn INT,
    SoLuong DECIMAL(3,0) CHECK (SoLuong > 0),
    ThanhTien DECIMAL(10,0),
    DonGiaBan DECIMAL(8,0),
    PRIMARY KEY (ID_HoaDon, ID_MonAn),
    FOREIGN KEY (ID_HoaDon) REFERENCES HoaDon(ID_HoaDon),
    FOREIGN KEY (ID_MonAn) REFERENCES MonAn(ID_MonAn)
);


