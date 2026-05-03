using System;

namespace Do_AN_TMDT.Models
{
    public class CartItem
    {
        public Guid SanPhamID { get; set; }
        public string TenSP { get; set; }
        public decimal DonGia { get; set; }
        public int SoLuong { get; set; }
        public string HinhAnh { get; set; }
        public decimal ThanhTien
        {
            get { return DonGia * SoLuong; }
        }
    }
}
