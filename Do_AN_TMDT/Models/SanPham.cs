using System;

namespace Do_AN_TMDT.Models
{
    public class SanPham
    {
        public Guid ID { get; set; }
        public Guid NhomSanPhamID { get; set; }
        public Guid ThuongHieuID { get; set; }
        public string TenSP { get; set; }
        public decimal GiaGoc { get; set; }
        public decimal GiaKhuyenMai { get; set; }
        public int SoLuongTon { get; set; }
        public string HinhAnhDaiDien { get; set; }
        public string ThongSoKyThuat { get; set; }
        public string MoTaChiTiet { get; set; }
        public DateTime NgayTao { get; set; }
        public bool TrangThai { get; set; }
    }
}
