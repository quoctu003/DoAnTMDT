using System;
using System.Data;

namespace Do_AN_TMDT.Models
{
    public class MockDataStore
    {
        public static DataTable GetMockTable()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("ID", typeof(Guid));
            dt.Columns.Add("TenSP", typeof(string));
            dt.Columns.Add("GiaGoc", typeof(decimal));
            dt.Columns.Add("GiaKhuyenMai", typeof(decimal));
            dt.Columns.Add("HinhAnhDaiDien", typeof(string));
            dt.Columns.Add("ThongSoKyThuat", typeof(string));
            dt.Columns.Add("MoTaChiTiet", typeof(string));

            // 1. Laptop Gaming
            AddProduct(dt, "00000000-0000-0000-0000-000000000000", "ASUS ROG Strix SCAR 18", 50000000, 45000000, "https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=500&h=400&fit=crop", "Core i9 / 32GB RAM / RTX 4080", "Laptop gaming cấu hình siêu khủng, thiết kế hầm hố với dải đèn LED RGB đỉnh cao. Chơi mượt mà tất cả các tựa game AAA hiện nay.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000001", "Acer Predator Helios 16", 45000000, 41000000, "https://images.unsplash.com/photo-1537498425277-c283d32ef9db?w=500&h=400&fit=crop", "Core i7 / 16GB RAM / RTX 4070", "Sức mạnh vượt trội từ tản nhiệt quạt tản nhiệt kim loại AeroBlade 3D. Máy có thiết kế hiện đại và bền bỉ.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000002", "MSI Titan GT77 HX", 80000000, 75000000, "https://images.unsplash.com/photo-1618424181497-157f25b6ce5c?w=500&h=400&fit=crop", "Core i9 / 64GB RAM / RTX 4090", "Quái vật phòng game đích thực. Không có tựa game hay ứng dụng thiết kế 3D nào làm khó được chiếc máy này.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000003", "Alienware m18 R2", 60000000, 56000000, "https://images.unsplash.com/photo-1625842268584-8f3296236761?w=500&h=400&fit=crop", "Ryzen 9 / 32GB RAM / RTX 4080", "Trải nghiệm hình ảnh cực đỉnh từ ngoài hành tinh. Hệ thống tản nhiệt Cryo-tech độc quyền giúp máy luôn mát mẻ.");
            
            // 2. Laptop Văn Phòng
            AddProduct(dt, "00000000-0000-0000-0000-000000000004", "MacBook Air M3 13-inch", 27000000, 25000000, "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500&h=400&fit=crop", "Apple M3 / 8GB RAM / 256GB SSD", "Siêu phẩm mỏng nhẹ, thiết kế sang trọng bằng nhôm nguyên khối. Pin cực kỳ trâu, thoải mái làm việc văn phòng suốt cả ngày.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000005", "Dell XPS 13 Plus", 35000000, 32000000, "https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=500&h=400&fit=crop", "Core i7 / 16GB RAM / 512GB SSD", "Đỉnh cao thiết kế tinh giản. Bàn phím tràn viền cùng touchpad tàng hình bằng kính phản hồi rung cực nhạy.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000006", "HP Spectre x360 14", 38000000, 34000000, "https://images.unsplash.com/photo-1525547719571-a2d4ac8945e2?w=500&h=400&fit=crop", "Core Ultra 7 / 16GB RAM / OLED", "Bản lề xoay gập 360 độ cực kỳ linh hoạt, hô biến laptop thành tablet cảm ứng mượt mà. Màn hình OLED hiển thị siêu sắc nét.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000007", "Lenovo ThinkPad X1 Carbon", 42000000, 39000000, "https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=500&h=400&fit=crop", "Core i7 / 32GB RAM / 1TB SSD", "Biểu tượng của doanh nhân. Độ bền tiêu chuẩn quân đội, bàn phím gõ êm ái nhất trong thế giới laptop.");
            AddProduct(dt, "00000000-0000-0000-0000-00000000000C", "ASUS Zenbook 14 OLED", 26000000, 24500000, "https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=500&h=400&fit=crop", "Core Ultra 5 / 16GB RAM / 512GB", "Thiết kế gốm nhôm Plasma tinh tế, màn hình Lumina OLED cực kỳ rực rỡ, tích hợp AI.");
            AddProduct(dt, "00000000-0000-0000-0000-00000000000D", "LG Gram 16 2024", 36000000, 33000000, "https://images.unsplash.com/photo-1504707748692-419802cf939d?w=500&h=400&fit=crop", "Core Ultra 7 / 16GB / 1TB SSD", "Chỉ nặng 1.1kg cho màn hình 16 inch cực lớn. Laptop nhẹ nhất thế giới dành cho di chuyển nhiều.");
            AddProduct(dt, "00000000-0000-0000-0000-00000000000E", "Microsoft Surface Pro 9", 28000000, 26500000, "https://images.unsplash.com/photo-1554415707-6e8cfc93fe23?w=500&h=400&fit=crop", "Core i5 / 8GB / 256GB / 13 inch", "Sự kết hợp hoàn hảo giữa máy tính bảng và laptop. Hỗ trợ bút cảm ứng mượt mà và chân đế tiện dụng.");
            AddProduct(dt, "00000000-0000-0000-0000-00000000000F", "Acer Swift Go 14 AI", 22000000, 19900000, "https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=500&h=400&fit=crop", "Core Ultra 5 / 16GB / 512GB", "Lựa chọn laptop AI giá rẻ tốt nhất hiện nay. Vỏ nhôm nguyên khối, chip AI tích hợp tăng tốc độ xử lý.");

            // 3. Phụ Kiện (Accessories)
            AddProduct(dt, "00000000-0000-0000-0000-000000000008", "Chuột Logitech MX Master 3S", 2500000, 2100000, "https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=500&h=400&fit=crop", "DPI 8000 / Chống ồn / Pin 70 ngày", "Chuột không dây tốt nhất cho dân văn phòng và coder. Nút cuộn từ tính MagSpeed siêu nhanh và êm.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000009", "Bàn phím cơ Keychron K8 Pro", 2200000, 1800000, "https://images.unsplash.com/photo-1595225476474-87563907a212?w=500&h=400&fit=crop", "Gateron Brown / Bluetooth / RGB", "Bàn phím cơ layout 80%, hỗ trợ QMK/VIA. Trải nghiệm gõ phím mượt mà, âm thanh êm ái.");
            AddProduct(dt, "00000000-0000-0000-0000-00000000000A", "Tai nghe Sony WH-1000XM5", 7500000, 6800000, "https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=500&h=400&fit=crop", "Chống ồn ANC / Pin 30H / Hi-Res", "Tai nghe chụp tai chống ồn hàng đầu. Trải nghiệm âm nhạc không bị gián đoạn dù ở nơi ồn ào nhất.");
            AddProduct(dt, "00000000-0000-0000-0000-00000000000B", "Balo laptop chống nước Tucano", 1200000, 950000, "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&h=400&fit=crop", "Chống nước / Đựng laptop 15.6 inch", "Balo gọn nhẹ, thời trang, chất liệu chống nước bảo vệ laptop của bạn an toàn tuyệt đối khi đi mưa.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000010", "Tai nghe Apple AirPods Pro 2", 6000000, 5600000, "https://images.unsplash.com/photo-1608156688147-38680327f272?w=500&h=400&fit=crop", "Chống ồn chủ động / Âm thanh không gian", "Tai nghe True Wireless cao cấp của Apple, tích hợp chip H2, mang lại âm thanh cực kỳ sống động và chống ồn hoàn hảo.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000011", "Bàn phím cơ Razer BlackWidow V4", 4500000, 3900000, "https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?w=500&h=400&fit=crop", "Green Switch / LED Chroma RGB", "Bàn phím cơ full size cao cấp cho game thủ, đèn LED RGB từng phím, đi kèm kê tay bằng da chống mỏi.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000012", "Sạc dự phòng Anker 737 PowerCore 24K", 3500000, 3200000, "https://images.unsplash.com/photo-1609091839311-d5365f9ff1c5?w=500&h=400&fit=crop", "Dung lượng 24000mAh / Sạc nhanh 140W", "Quái vật năng lượng có thể sạc đầy MacBook Pro ở tốc độ tối đa. Màn hình OLED theo dõi công suất thông minh.");
            AddProduct(dt, "00000000-0000-0000-0000-000000000013", "Giá đỡ laptop tản nhiệt MOFT", 800000, 650000, "https://images.unsplash.com/photo-1593640408182-31c70c8268f5?w=500&h=400&fit=crop", "Nhôm nguyên khối / Gấp gọn tàng hình", "Giá đỡ siêu mỏng dính thẳng vào mặt lưng laptop. Có 2 chế độ nghiêng giúp giảm đau lưng và mỏi cổ.");

            return dt;
        }

        private static void AddProduct(DataTable dt, string id, string ten, decimal giaGoc, decimal giaKM, string hinhAnh, string thongSo, string moTa)
        {
            DataRow row = dt.NewRow();
            row["ID"] = Guid.Parse(id);
            row["TenSP"] = ten;
            row["GiaGoc"] = giaGoc;
            row["GiaKhuyenMai"] = giaKM;
            row["HinhAnhDaiDien"] = hinhAnh;
            row["ThongSoKyThuat"] = thongSo;
            row["MoTaChiTiet"] = moTa;
            dt.Rows.Add(row);
        }

        public static DataRow GetMockProduct(string id)
        {
            var dt = GetMockTable();
            foreach(DataRow row in dt.Rows)
            {
                if (row["ID"].ToString().ToLower() == id.ToLower())
                    return row;
            }
            return null;
        }
    }
}
