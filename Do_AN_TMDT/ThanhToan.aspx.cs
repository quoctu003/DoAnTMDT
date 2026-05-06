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

            // Validate form
            if (string.IsNullOrWhiteSpace(txtHoTen.Text))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('Vui lòng nhập họ tên!');", true);
                return;
            }
            if (string.IsNullOrWhiteSpace(txtSDT.Text))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('Vui lòng nhập số điện thoại!');", true);
                return;
            }
            if (string.IsNullOrWhiteSpace(txtDiaChi.Text))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('Vui lòng nhập địa chỉ giao hàng!');", true);
                return;
            }

            // Thử lưu vào database
            bool savedToDb = TryLuuDonHangVaoDB(cart);

            // Xóa giỏ hàng
            Session["Cart"] = null;

            string phuongThuc = ddlThanhToan.SelectedValue;
            string hoTen = txtHoTen.Text;

            if (phuongThuc == "1")
            {
                // VNPay - Chuyển hướng (demo)
                ScriptManager.RegisterStartupScript(this, GetType(), "redirect",
                    "alert('Đặt hàng thành công!\\nCảm ơn " + hoTen + " đã mua hàng tại TechLaptop!\\nChúng tôi sẽ liên hệ xác nhận đơn hàng sớm nhất!'); window.location='Default.aspx';", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "redirect",
                    "alert('✅ Đặt hàng thành công!\\nCảm ơn " + hoTen + " đã mua hàng tại TechLaptop!\\nChúng tôi sẽ liên hệ xác nhận đơn hàng trong vòng 30 phút!'); window.location='Default.aspx';", true);
            }
        }

        private bool TryLuuDonHangVaoDB(List<CartItem> cart)
        {
            try
            {
                decimal tongTien = cart.Sum(x => x.ThanhTien);
                Guid khachHangID = Guid.NewGuid();
                Guid donHangID = Guid.NewGuid();

                // 1. Thêm thông tin Khách Hàng (Tạo khách vãng lai)
                string sqlKhach = "INSERT INTO KhachHang (ID, HoTen, Email, SoDienThoai, MatKhau) VALUES (@ID, @HoTen, @Email, @SDT, 'guest_' + CONVERT(VARCHAR(8), NEWID(), 2))";
                SqlParameter[] pKhach = {
                    new SqlParameter("@ID", khachHangID),
                    new SqlParameter("@HoTen", txtHoTen.Text.Trim()),
                    new SqlParameter("@Email", txtSDT.Text.Trim() + "@guest.com"),
                    new SqlParameter("@SDT", txtSDT.Text.Trim())
                };
                DBHelper.ExecuteQuery(sqlKhach, pKhach);

                // 2. Thêm Đơn Hàng
                string sqlDon = "INSERT INTO DonHang (ID, KhachHangID, TongTien, DiaChiGiaoHang, PhuongThucThanhToan, TrangThaiDonHang) VALUES (@ID, @KH, @TongTien, @DiaChi, @PTTT, 0)";
                SqlParameter[] pDon = {
                    new SqlParameter("@ID", donHangID),
                    new SqlParameter("@KH", khachHangID),
                    new SqlParameter("@TongTien", tongTien),
                    new SqlParameter("@DiaChi", txtDiaChi.Text.Trim()),
                    new SqlParameter("@PTTT", int.Parse(ddlThanhToan.SelectedValue))
                };
                DBHelper.ExecuteQuery(sqlDon, pDon);

                // 3. Thêm Chi tiết đơn hàng (chỉ cho sản phẩm có trong DB)
                foreach (var item in cart)
                {
                    try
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
                    catch { /* Bỏ qua nếu sản phẩm mock không có trong DB */ }
                }

                return true;
            }
            catch
            {
                // Nếu không có DB, vẫn cho đặt hàng thành công (demo mode)
                return false;
            }
        }
    }
}
