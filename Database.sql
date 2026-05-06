-- ===================================================================================
-- SCRIPT TẠO CƠ SỞ DỮ LIỆU CHO ĐỒ ÁN WEBSITE BÁN LAPTOP & PHỤ KIỆN
-- TechLaptop - Đồ án Thương Mại Điện Tử
-- ===================================================================================

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'DoAn_TMDT_Laptop')
BEGIN
    ALTER DATABASE DoAn_TMDT_Laptop SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DoAn_TMDT_Laptop;
END
GO

CREATE DATABASE DoAn_TMDT_Laptop;
GO

USE DoAn_TMDT_Laptop;
GO

-- =========================================
-- 1. Bảng Nhóm Sản Phẩm (Danh mục)
-- =========================================
CREATE TABLE NhomSanPham (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    TenNhom NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(500) NULL
);
GO

-- =========================================
-- 2. Bảng Thương Hiệu
-- =========================================
CREATE TABLE ThuongHieu (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    TenThuongHieu NVARCHAR(100) NOT NULL,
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
    HinhAnhDaiDien NVARCHAR(500) NULL,
    ThongSoKyThuat NVARCHAR(MAX) NULL,
    MoTaChiTiet NVARCHAR(MAX) NULL,
    NgayTao DATETIME DEFAULT GETDATE(),
    TrangThai BIT DEFAULT 1,
    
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
    Email VARCHAR(150) NOT NULL UNIQUE,
    SoDienThoai VARCHAR(15) NULL,
    MatKhau VARCHAR(255) NOT NULL,
    DiaChiMungDinh NVARCHAR(300) NULL,
    NgayTao DATETIME DEFAULT GETDATE(),
    TrangThai BIT DEFAULT 1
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
    Quyen INT DEFAULT 1,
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
    PhuongThucThanhToan INT DEFAULT 0,
    TrangThaiDonHang INT DEFAULT 0,
    TrangThaiThanhToan BIT DEFAULT 0,
    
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
    DonGia DECIMAL(18, 0) NOT NULL,
    
    PRIMARY KEY (DonHangID, SanPhamID),
    CONSTRAINT FK_CTDH_DonHang FOREIGN KEY (DonHangID) REFERENCES DonHang(ID),
    CONSTRAINT FK_CTDH_SanPham FOREIGN KEY (SanPhamID) REFERENCES SanPham(ID)
);
GO

-- =========================================
-- 8. Bảng Giao Dịch Thanh Toán
-- =========================================
CREATE TABLE GiaoDichThanhToan (
    ID UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    DonHangID UNIQUEIDENTIFIER NOT NULL,
    MaGiaoDichDoiTac VARCHAR(100) NOT NULL,
    SoTienThanhToan DECIMAL(18, 0) NOT NULL,
    ThoiGianGiaoDich DATETIME DEFAULT GETDATE(),
    TrangThaiGiaoDich NVARCHAR(50) NOT NULL,
    
    CONSTRAINT FK_GiaoDich_DonHang FOREIGN KEY (DonHangID) REFERENCES DonHang(ID)
);
GO

-- =========================================
-- THÊM DỮ LIỆU MẪU (SEED DATA)
-- =========================================

-- Nhóm Sản Phẩm
DECLARE @NhomLaptopID UNIQUEIDENTIFIER = NEWID();
DECLARE @NhomChuotID  UNIQUEIDENTIFIER = NEWID();
DECLARE @NhomPhimID   UNIQUEIDENTIFIER = NEWID();
DECLARE @NhomTaiNgheID UNIQUEIDENTIFIER = NEWID();
DECLARE @NhomBaloID   UNIQUEIDENTIFIER = NEWID();

INSERT INTO NhomSanPham (ID, TenNhom, MoTa) VALUES
(@NhomLaptopID,  N'Laptop',          N'Máy tính xách tay các loại'),
(@NhomChuotID,   N'Chuột máy tính',  N'Chuột không dây, chuột gaming'),
(@NhomPhimID,    N'Bàn phím',        N'Bàn phím cơ, bàn phím gaming'),
(@NhomTaiNgheID, N'Tai nghe',        N'Tai nghe chụp tai, tai nghe true wireless'),
(@NhomBaloID,    N'Balo & Túi xách', N'Balo laptop, túi đựng laptop');

-- Thương Hiệu
DECLARE @ThDellID      UNIQUEIDENTIFIER = NEWID();
DECLARE @ThAsusID      UNIQUEIDENTIFIER = NEWID();
DECLARE @ThLogitechID  UNIQUEIDENTIFIER = NEWID();
DECLARE @ThAppleID     UNIQUEIDENTIFIER = NEWID();
DECLARE @ThHpID        UNIQUEIDENTIFIER = NEWID();
DECLARE @ThLenovoID    UNIQUEIDENTIFIER = NEWID();
DECLARE @ThAcerID      UNIQUEIDENTIFIER = NEWID();
DECLARE @ThMsiID       UNIQUEIDENTIFIER = NEWID();
DECLARE @ThSonyID      UNIQUEIDENTIFIER = NEWID();
DECLARE @ThKeychronID  UNIQUEIDENTIFIER = NEWID();
DECLARE @ThRazerID     UNIQUEIDENTIFIER = NEWID();
DECLARE @ThAnkerID     UNIQUEIDENTIFIER = NEWID();
DECLARE @ThTucanoID    UNIQUEIDENTIFIER = NEWID();
DECLARE @ThLgID        UNIQUEIDENTIFIER = NEWID();
DECLARE @ThMicrosoftID UNIQUEIDENTIFIER = NEWID();

INSERT INTO ThuongHieu (ID, TenThuongHieu) VALUES
(@ThDellID,      N'Dell'),
(@ThAsusID,      N'ASUS'),
(@ThLogitechID,  N'Logitech'),
(@ThAppleID,     N'Apple'),
(@ThHpID,        N'HP'),
(@ThLenovoID,    N'Lenovo'),
(@ThAcerID,      N'Acer'),
(@ThMsiID,       N'MSI'),
(@ThSonyID,      N'Sony'),
(@ThKeychronID,  N'Keychron'),
(@ThRazerID,     N'Razer'),
(@ThAnkerID,     N'Anker'),
(@ThTucanoID,    N'Tucano'),
(@ThLgID,        N'LG'),
(@ThMicrosoftID, N'Microsoft');

-- ===== LAPTOP GAMING =====
INSERT INTO SanPham (NhomSanPhamID, ThuongHieuID, TenSP, GiaGoc, GiaKhuyenMai, SoLuongTon, HinhAnhDaiDien, ThongSoKyThuat, MoTaChiTiet) VALUES
(@NhomLaptopID, @ThAsusID,  N'ASUS ROG Strix SCAR 18', 50000000, 45000000, 5,
 N'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=500&h=400&fit=crop',
 N'Core i9-13980HX / 32GB RAM / RTX 4080 12GB / 18" QHD 240Hz',
 N'Laptop gaming cấu hình siêu khủng, thiết kế hầm hố với dải đèn LED RGB đỉnh cao. Màn hình QHD 240Hz siêu mượt.'),

(@NhomLaptopID, @ThAcerID,  N'Acer Predator Helios 16', 45000000, 41000000, 8,
 N'https://images.unsplash.com/photo-1537498425277-c283d32ef9db?w=500&h=400&fit=crop',
 N'Core i7-13700HX / 16GB RAM / RTX 4070 8GB / 16" WUXGA 165Hz',
 N'Sức mạnh vượt trội từ tản nhiệt quạt kim loại AeroBlade 3D. Thiết kế hiện đại, bền bỉ.'),

(@NhomLaptopID, @ThMsiID,   N'MSI Titan GT77 HX', 80000000, 75000000, 3,
 N'https://images.unsplash.com/photo-1618424181497-157f25b6ce5c?w=500&h=400&fit=crop',
 N'Core i9-13980HX / 64GB RAM / RTX 4090 16GB / 17.3" UHD 144Hz',
 N'Quái vật phòng game đích thực. Không có tựa game hay ứng dụng thiết kế 3D nào làm khó được.'),

(@NhomLaptopID, @ThAsusID,  N'ASUS TUF Gaming F15 2024', 25000000, 23000000, 12,
 N'https://images.unsplash.com/photo-1625842268584-8f3296236761?w=500&h=400&fit=crop',
 N'Core i7-12700H / 16GB RAM / RTX 4050 6GB / 15.6" FHD 144Hz',
 N'Laptop gaming bền bỉ tiêu chuẩn quân đội, hiệu năng mạnh mẽ, giá thành hợp lý.'),

(@NhomLaptopID, @ThAsusID,  N'ASUS ROG Strix G15 2024', 30000000, 28000000, 10,
 N'https://images.unsplash.com/photo-1591488320449-011701bb6704?w=500&h=400&fit=crop',
 N'Ryzen 9 7945HX / 16GB RAM / RTX 4060 8GB / 15.6" WQHD 240Hz',
 N'Hiệu năng AMD Ryzen mạnh mẽ kết hợp RTX 4060, màn hình WQHD cực sắc nét.');

-- ===== LAPTOP VĂN PHÒNG =====
INSERT INTO SanPham (NhomSanPhamID, ThuongHieuID, TenSP, GiaGoc, GiaKhuyenMai, SoLuongTon, HinhAnhDaiDien, ThongSoKyThuat, MoTaChiTiet) VALUES
(@NhomLaptopID, @ThAppleID,     N'MacBook Air M3 13-inch', 27000000, 25000000, 15,
 N'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500&h=400&fit=crop',
 N'Apple M3 8-core / 8GB RAM / 256GB SSD / 13.6" Liquid Retina',
 N'Siêu phẩm mỏng nhẹ, thiết kế sang trọng nhôm nguyên khối. Pin trâu 18 giờ làm việc liên tục.'),

(@NhomLaptopID, @ThDellID,      N'Dell XPS 13 Plus 9320', 35000000, 32000000, 8,
 N'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=500&h=400&fit=crop',
 N'Core i7-1260P / 16GB RAM / 512GB SSD / 13.4" OLED Touch',
 N'Đỉnh cao thiết kế tinh giản. Bàn phím tràn viền, touchpad tàng hình cảm ứng mượt mà.'),

(@NhomLaptopID, @ThHpID,        N'HP Spectre x360 14 2024', 38000000, 34000000, 6,
 N'https://images.unsplash.com/photo-1525547719571-a2d4ac8945e2?w=500&h=400&fit=crop',
 N'Core Ultra 7 155H / 16GB RAM / 512GB SSD / 14" OLED 120Hz Touch',
 N'Laptop 2-in-1 gập 360 độ linh hoạt. Màn hình OLED siêu sắc nét, hỗ trợ bút cảm ứng.'),

(@NhomLaptopID, @ThLenovoID,    N'Lenovo ThinkPad X1 Carbon Gen 12', 42000000, 39000000, 5,
 N'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=500&h=400&fit=crop',
 N'Core Ultra 7 165U / 32GB RAM / 1TB SSD / 14" IPS 2.8K',
 N'Biểu tượng của doanh nhân. Độ bền tiêu chuẩn quân đội MIL-SPEC, bàn phím gõ êm ái nhất.'),

(@NhomLaptopID, @ThAsusID,      N'ASUS Zenbook 14 OLED 2024', 26000000, 24500000, 10,
 N'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=500&h=400&fit=crop',
 N'Core Ultra 5 125H / 16GB RAM / 512GB SSD / 14" OLED 120Hz',
 N'Thiết kế nhôm nguyên khối tinh tế, màn hình OLED Lumina rực rỡ, tích hợp AI xử lý thông minh.'),

(@NhomLaptopID, @ThLgID,        N'LG Gram 16 2024', 36000000, 33000000, 7,
 N'https://images.unsplash.com/photo-1504707748692-419802cf939d?w=500&h=400&fit=crop',
 N'Core Ultra 7 155H / 16GB RAM / 1TB SSD / 16" IPS 2560x1600',
 N'Chỉ nặng 1.1kg với màn hình 16 inch cực lớn. Laptop nhẹ nhất thế giới cho người di chuyển nhiều.'),

(@NhomLaptopID, @ThMicrosoftID, N'Microsoft Surface Pro 9', 28000000, 26500000, 8,
 N'https://images.unsplash.com/photo-1554415707-6e8cfc93fe23?w=500&h=400&fit=crop',
 N'Core i5-1235U / 8GB RAM / 256GB SSD / 13" 2880x1920 120Hz',
 N'Kết hợp hoàn hảo giữa máy tính bảng và laptop. Hỗ trợ bút Surface Pen siêu nhạy.'),

(@NhomLaptopID, @ThAcerID,      N'Acer Swift Go 14 AI 2024', 22000000, 19900000, 15,
 N'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=500&h=400&fit=crop',
 N'Core Ultra 5 125H / 16GB RAM / 512GB SSD / 14" OLED 120Hz',
 N'Laptop AI giá tốt nhất hiện nay. Vỏ nhôm nguyên khối, chip AI Neural Engine tăng tốc xử lý.'),

(@NhomLaptopID, @ThDellID,      N'Dell Inspiron 15 3520', 18000000, 15900000, 20,
 N'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500&h=400&fit=crop',
 N'Core i5-1235U / 8GB RAM / 256GB SSD / 15.6" FHD',
 N'Laptop văn phòng phổ thông giá tốt. Thiết kế gọn nhẹ, pin bền bỉ cả ngày làm việc.'),

(@NhomLaptopID, @ThAsusID,      N'ASUS Vivobook 15 OLED 2024', 22000000, 19500000, 12,
 N'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=500&h=400&fit=crop',
 N'Core i5-13500H / 16GB RAM / 512GB SSD / 15.6" OLED FHD',
 N'Màn hình OLED rực rỡ, giá cả phải chăng. Lý tưởng cho sinh viên và nhân viên văn phòng.');

-- ===== PHỤ KIỆN =====
INSERT INTO SanPham (NhomSanPhamID, ThuongHieuID, TenSP, GiaGoc, GiaKhuyenMai, SoLuongTon, HinhAnhDaiDien, ThongSoKyThuat, MoTaChiTiet) VALUES
(@NhomChuotID, @ThLogitechID, N'Chuột Logitech MX Master 3S', 2500000, 2100000, 50,
 N'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=500&h=400&fit=crop',
 N'DPI 8000 / Chống ồn MagSpeed / Pin 70 ngày / Bluetooth + USB Receiver',
 N'Chuột không dây tốt nhất cho dân văn phòng. Nút cuộn từ tính siêu êm và nhanh.'),

(@NhomPhimID, @ThKeychronID, N'Bàn phím cơ Keychron K8 Pro', 2200000, 1800000, 30,
 N'https://images.unsplash.com/photo-1595225476474-87563907a212?w=500&h=400&fit=crop',
 N'Switch Gateron Brown / Bluetooth 5.1 / RGB / Layout 80% TKL',
 N'Bàn phím cơ layout 80%, hỗ trợ QMK/VIA tùy chỉnh. Trải nghiệm gõ phím mượt mà, êm ái.'),

(@NhomTaiNgheID, @ThSonyID, N'Tai nghe Sony WH-1000XM5', 7500000, 6800000, 20,
 N'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=500&h=400&fit=crop',
 N'ANC chủ động / Pin 30 giờ / Hi-Res Audio / Bluetooth 5.2',
 N'Tai nghe chụp tai chống ồn hàng đầu thế giới. Trải nghiệm âm thanh không bị gián đoạn.'),

(@NhomBaloID, @ThTucanoID, N'Balo laptop chống nước Tucano', 1200000, 950000, 40,
 N'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=400&fit=crop',
 N'Chống nước / Đựng laptop 15.6 inch / Trọng lượng 0.6kg',
 N'Balo gọn nhẹ, thời trang, chất liệu chống nước bảo vệ laptop an toàn tuyệt đối.'),

(@NhomTaiNgheID, @ThAppleID, N'Apple AirPods Pro 2nd Gen', 6000000, 5600000, 25,
 N'https://images.unsplash.com/photo-1608156688147-38680327f272?w=500&h=400&fit=crop',
 N'Chip H2 / ANC chủ động / Âm thanh không gian / Chống nước IPX4',
 N'Tai nghe True Wireless cao cấp, tích hợp chip H2 siêu mạnh, chống ồn hoàn hảo.'),

(@NhomPhimID, @ThRazerID, N'Bàn phím cơ Razer BlackWidow V4', 4500000, 3900000, 15,
 N'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=500&h=400&fit=crop',
 N'Razer Green Switch / LED Chroma RGB / Full-size / Wrist rest',
 N'Bàn phím cơ full-size cao cấp cho game thủ, đèn LED RGB từng phím, kèm kê tay bằng da.'),

(@NhomChuotID, @ThLogitechID, N'Chuột Gaming Logitech G502 X Plus', 3200000, 2800000, 20,
 N'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=500&h=400&fit=crop',
 N'Cảm biến HERO 25K / 89g / LIGHTFORCE hybrid switch / LIGHTSYNC RGB',
 N'Chuột gaming không dây hiệu năng cao với cảm biến HERO 25K chính xác tuyệt đối.');

-- Admin mẫu
INSERT INTO NhanVien (TaiKhoan, MatKhau, HoTen, Quyen) VALUES
('admin', 'admin@123', N'Quản Trị Viên Hệ Thống', 2);


PRINT N'=== Database DoAn_TMDT_Laptop đã được tạo thành công! ===';
PRINT N'- Nhóm sản phẩm: 5 nhóm';
PRINT N'- Thương hiệu: 15 thương hiệu';
PRINT N'- Sản phẩm mẫu: 20 sản phẩm (Laptop Gaming + Văn Phòng + Phụ Kiện)';
PRINT N'- Tài khoản admin: admin / admin@123';
GO
