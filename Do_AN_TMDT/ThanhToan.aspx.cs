using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using Do_AN_TMDT.Models;

namespace Do_AN_TMDT
{
    public partial class ThanhToan : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTongQuan();
            }
        }

        private void LoadTongQuan()
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart == null || cart.Count == 0)
            {
                Response.Redirect("~/GioHang.aspx");
                return;
            }

            rptSummary.DataSource = cart;
            rptSummary.DataBind();

            lblTongTien.Text = String.Format("{0:0,0} VNĐ", cart.Sum(x => x.ThanhTien));
        }

        protected void btnDatHang_Click(object sender, EventArgs e)
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart == null || cart.Count == 0) return;

            try
            {
                decimal tongTien = cart.Sum(x => x.ThanhTien);
                Guid khachHangID = Guid.NewGuid();
                Guid donHangID = Guid.NewGuid();

                // 1. Thêm thông tin Khách Hàng (Tạo khách vãng lai)
                string sqlKhach = "INSERT INTO KhachHang (ID, HoTen, Email, SoDienThoai, MatKhau) VALUES (@ID, @HoTen, @Email, @SDT, 'guest_pass')";
                SqlParameter[] pKhach = {
                    new SqlParameter("@ID", khachHangID),
                    new SqlParameter("@HoTen", txtHoTen.Text),
                    new SqlParameter("@Email", txtSDT.Text + "@guest.com"), // Demo email ảo
                    new SqlParameter("@SDT", txtSDT.Text)
                };
                DBHelper.ExecuteQuery(sqlKhach, pKhach);

                // 2. Thêm Đơn Hàng
                string sqlDon = "INSERT INTO DonHang (ID, KhachHangID, TongTien, DiaChiGiaoHang, PhuongThucThanhToan, TrangThaiDonHang) VALUES (@ID, @KH, @TongTien, @DiaChi, @PTTT, 0)";
                SqlParameter[] pDon = {
                    new SqlParameter("@ID", donHangID),
                    new SqlParameter("@KH", khachHangID),
                    new SqlParameter("@TongTien", tongTien),
                    new SqlParameter("@DiaChi", txtDiaChi.Text),
                    new SqlParameter("@PTTT", ddlThanhToan.SelectedValue)
                };
                DBHelper.ExecuteQuery(sqlDon, pDon);

                // 3. Thêm Chi tiết đơn hàng
                foreach (var item in cart)
                {
                    string sqlCT = "INSERT INTO ChiTietDonHang (DonHangID, SanPhamID, SoLuong, DonGia) VALUES (@DH, @SP, @SL, @Gia)";
                    SqlParameter[] pCT = {
                        new SqlParameter("@DH", donHangID),
                        new SqlParameter("@SP", item.SanPhamID),
                        new SqlParameter("@SL", item.SoLuong),
                        new SqlParameter("@Gia", item.DonGia)
                    };
                    DBHelper.ExecuteQuery(sqlCT, pCT);
                }

                // Đặt hàng thành công -> Xóa giỏ hàng
                Session["Cart"] = null;

                if (ddlThanhToan.SelectedValue == "1")
                {
                    // Nếu chọn VNPay
                    Response.Write("<script>alert('Sẽ chuyển hướng sang cổng VNPay. Hệ thống đã lưu đơn hàng!'); window.location='Default.aspx';</script>");
                }
                else
                {
                    Response.Write("<script>alert('Đặt hàng thành công! Chúng tôi sẽ liên hệ sớm nhất.'); window.location='Default.aspx';</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Có lỗi xảy ra: " + ex.Message + "');</script>");
            }
        }
    }
}
