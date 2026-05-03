-- ===================================================================================
-- SCRIPT TẠO CƠ SỞ DỮ LIỆU CHO ĐỒ ÁN WEBSITE BÁN LAPTOP & PHỤ KIỆN
-- Tích hợp Chatbot tư vấn và Thanh toán Online
-- ===================================================================================

USE master;
GO

-- Xóa database nếu đã tồn tại để tránh lỗi
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'DoAn_TMDT_Laptop')
BEGIN
    ALTER DATABASE DoAn_TMDT_Laptop SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DoAn_TMDT_Laptop;
END
GO

-- Tạo mới database
CREATE DATABASE DoAn_TMDT_Laptop;
GO

USE DoAn_TMDT_Laptop;
GO

-- =========================================
-- 1. Bảng Nhóm Sản Phẩm (Danh mục)
-- =========================================
CREATE TABLE NhomSanPham (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    TenNhom NVARCHAR(100) NOT NULL, -- Ví dụ: Laptop, Chuột, Bàn phím
    MoTa NVARCHAR(500) NULL
);
GO

-- =========================================
-- 2. Bảng Thương Hiệu
-- =========================================
CREATE TABLE ThuongHieu (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    TenThuongHieu NVARCHAR(100) NOT NULL, -- Ví dụ: Dell, Asus, Apple
    Logo NVARCHAR(255) NULL
);
GO

-- =========================================
-- 3. Bảng Sản Phẩm
-- =========================================
CREATE TABLE SanPham (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    NhomSanPhamID UNIQUEIDENTIFIER NOT NULL,
    ThuongHieuID UNIQUEIDENTIFIER NOT NULL,
    TenSP NVARCHAR(200) NOT NULL,
    GiaGoc DECIMAL(18, 0) NOT NULL DEFAULT 0,
    GiaKhuyenMai DECIMAL(18, 0) NOT NULL DEFAULT 0,
    SoLuongTon INT NOT NULL DEFAULT 0,
    HinhAnhDaiDien NVARCHAR(255) NULL,
    ThongSoKyThuat NVARCHAR(MAX) NULL, -- Lưu cấu hình (CPU, RAM, VGA...)
    MoTaChiTiet NVARCHAR(MAX) NULL,
    NgayTao DATETIME DEFAULT GETDATE(),
    TrangThai BIT DEFAULT 1, -- 1: Đang bán, 0: Ngừng bán
    
    CONSTRAINT FK_SanPham_NhomSanPham FOREIGN KEY (NhomSanPhamID) REFERENCES NhomSanPham(ID),
    CONSTRAINT FK_SanPham_ThuongHieu FOREIGN KEY (ThuongHieuID) REFERENCES ThuongHieu(ID)
);
GO

-- =========================================
-- 4. Bảng Khách Hàng
-- =========================================
CREATE TABLE KhachHang (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    HoTen NVARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    SoDienThoai VARCHAR(15) NULL,
    MatKhau VARCHAR(255) NOT NULL,
    DiaChiMungDinh NVARCHAR(300) NULL,
    NgayTao DATETIME DEFAULT GETDATE(),
    TrangThai BIT DEFAULT 1 -- 1: Đang hoạt động, 0: Khóa
);
GO

-- =========================================
-- 5. Bảng Nhân Viên (Quản trị viên)
-- =========================================
CREATE TABLE NhanVien (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    TaiKhoan VARCHAR(50) NOT NULL UNIQUE,
    MatKhau VARCHAR(255) NOT NULL,
    HoTen NVARCHAR(100) NOT NULL,
    Quyen INT DEFAULT 1, -- 1: Nhân viên, 2: Admin
    TrangThai BIT DEFAULT 1
);
GO

-- =========================================
-- 6. Bảng Đơn Hàng
-- =========================================
CREATE TABLE DonHang (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    KhachHangID UNIQUEIDENTIFIER NOT NULL,
    NgayDat DATETIME DEFAULT GETDATE(),
    TongTien DECIMAL(18, 0) NOT NULL DEFAULT 0,
    DiaChiGiaoHang NVARCHAR(300) NOT NULL,
    GhiChu NVARCHAR(500) NULL,
    PhuongThucThanhToan INT DEFAULT 0, -- 0: COD, 1: VNPay, 2: MoMo
    TrangThaiDonHang INT DEFAULT 0, -- 0: Chờ xác nhận, 1: Đang giao, 2: Hoàn thành, 3: Đã hủy
    TrangThaiThanhToan BIT DEFAULT 0, -- 0: Chưa thanh toán, 1: Đã thanh toán
    
    CONSTRAINT FK_DonHang_KhachHang FOREIGN KEY (KhachHangID) REFERENCES KhachHang(ID)
);
GO

-- =========================================
-- 7. Bảng Chi Tiết Đơn Hàng
-- =========================================
CREATE TABLE ChiTietDonHang (
    DonHangID UNIQUEIDENTIFIER NOT NULL,
    SanPhamID UNIQUEIDENTIFIER NOT NULL,
    SoLuong INT NOT NULL DEFAULT 1,
    DonGia DECIMAL(18, 0) NOT NULL, -- Lưu giá bán tại thời điểm đặt hàng
    
    PRIMARY KEY (DonHangID, SanPhamID),
    CONSTRAINT FK_CTDH_DonHang FOREIGN KEY (DonHangID) REFERENCES DonHang(ID),
    CONSTRAINT FK_CTDH_SanPham FOREIGN KEY (SanPhamID) REFERENCES SanPham(ID)
);
GO

-- =========================================
-- 8. Bảng Giao Dịch Thanh Toán (Lưu vết Online)
-- =========================================
CREATE TABLE GiaoDichThanhToan (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    DonHangID UNIQUEIDENTIFIER NOT NULL,
    MaGiaoDichDoiTac VARCHAR(100) NOT NULL, -- Mã do VNPay/MoMo trả về
    SoTienThanhToan DECIMAL(18, 0) NOT NULL,
    ThoiGianGiaoDich DATETIME DEFAULT GETDATE(),
    TrangThaiGiaoDich NVARCHAR(50) NOT NULL,
    
    CONSTRAINT FK_GiaoDich_DonHang FOREIGN KEY (DonHangID) REFERENCES DonHang(ID)
);
GO

-- =========================================
-- THÊM DỮ LIỆU MẪU (SEED DATA)
-- =========================================
-- Tạo Nhóm Sản Phẩm
DECLARE @NhomLaptopID UNIQUEIDENTIFIER = NEWID();
DECLARE @NhomChuotID UNIQUEIDENTIFIER = NEWID();

INSERT INTO NhomSanPham (ID, TenNhom, MoTa) VALUES 
(@NhomLaptopID, N'Laptop', N'Máy tính xách tay các loại'),
(@NhomChuotID, N'Chuột máy tính', N'Chuột không dây, chuột gaming');

-- Tạo Thương Hiệu
DECLARE @ThDellID UNIQUEIDENTIFIER = NEWID();
DECLARE @ThAsusID UNIQUEIDENTIFIER = NEWID();
DECLARE @ThLogitechID UNIQUEIDENTIFIER = NEWID();

INSERT INTO ThuongHieu (ID, TenThuongHieu) VALUES 
(@ThDellID, N'Dell'),
(@ThAsusID, N'Asus'),
(@ThLogitechID, N'Logitech');

-- Tạo Sản Phẩm Mẫu (6 sản phẩm)
INSERT INTO SanPham (NhomSanPhamID, ThuongHieuID, TenSP, GiaGoc, GiaKhuyenMai, SoLuongTon, ThongSoKyThuat) VALUES
(@NhomLaptopID, @ThDellID, N'Laptop Dell XPS 15 9520', 45000000, 42000000, 10, N'CPU: Core i7 12700H, RAM: 16GB, SSD: 512GB'),
(@NhomLaptopID, @ThAsusID, N'Laptop Asus ROG Strix G15', 30000000, 28000000, 15, N'CPU: Ryzen 7 6800H, RAM: 16GB, RTX 3050Ti'),
(@NhomLaptopID, @ThDellID, N'Laptop Dell Inspiron 15 3520', 18000000, 15900000, 20, N'CPU: Core i5 1235U, RAM: 8GB, SSD: 256GB'),
(@NhomLaptopID, @ThAsusID, N'Laptop Asus Vivobook 15 OLED', 22000000, 19500000, 12, N'CPU: Core i5 1340P, RAM: 16GB, SSD: 512GB, OLED'),
(@NhomLaptopID, @ThAsusID, N'Laptop Asus TUF Gaming F15', 25000000, 23000000, 8, N'CPU: Core i7 12700H, RAM: 16GB, RTX 4050'),
(@NhomChuotID, @ThLogitechID, N'Chuột Không Dây Logitech MX Master 3S', 2500000, 2400000, 50, N'Cảm biến 8000 DPI, Kết nối Bluetooth/Receiver');

-- Tạo Admin Mẫu
INSERT INTO NhanVien (TaiKhoan, MatKhau, HoTen, Quyen) VALUES
('admin', 'admin123', N'Quản trị viên hệ thống', 2);
GO

