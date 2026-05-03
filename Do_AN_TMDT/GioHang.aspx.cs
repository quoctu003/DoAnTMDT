using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;
using Do_AN_TMDT.Models;

namespace Do_AN_TMDT
{
    public partial class GioHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["add"] != null)
                {
                    Guid id;
                    if (Guid.TryParse(Request.QueryString["add"], out id))
                    {
                        ThemVaoGioHang(id);
                        Response.Redirect("~/GioHang.aspx");
                    }
                }
                
                LoadGioHang();
            }
        }

        private void ThemVaoGioHang(Guid sanPhamID)
        {
            string query = "SELECT TenSP, GiaKhuyenMai, HinhAnhDaiDien FROM SanPham WHERE ID = @ID";
            SqlParameter[] paras = { new SqlParameter("@ID", sanPhamID) };
            DataTable dt = null;
            try { dt = DBHelper.GetData(query, paras); } catch { }

            string tenSP = "";
            decimal donGia = 0;
            string hinhAnh = "";
            bool found = false;

            if (dt != null && dt.Rows.Count > 0)
            {
                tenSP = dt.Rows[0]["TenSP"].ToString();
                donGia = Convert.ToDecimal(dt.Rows[0]["GiaKhuyenMai"]);
                hinhAnh = dt.Rows[0]["HinhAnhDaiDien"].ToString();
                found = true;
            }
            else
            {
                // Thử tìm trong Mock Data
                DataRow mockRow = Do_AN_TMDT.Models.MockDataStore.GetMockProduct(sanPhamID.ToString());
                if (mockRow != null)
                {
                    tenSP = mockRow["TenSP"].ToString();
                    donGia = Convert.ToDecimal(mockRow["GiaKhuyenMai"]);
                    hinhAnh = mockRow["HinhAnhDaiDien"].ToString();
                    found = true;
                }
            }

            if (found)
            {
                List<CartItem> cart = Session["Cart"] as List<CartItem>;
                if (cart == null) cart = new List<CartItem>();

                CartItem existItem = cart.FirstOrDefault(x => x.SanPhamID == sanPhamID);
                if (existItem != null)
                {
                    existItem.SoLuong++;
                }
                else
                {
                    cart.Add(new CartItem
                    {
                        SanPhamID = sanPhamID,
                        TenSP = tenSP,
                        DonGia = donGia,
                        SoLuong = 1,
                        HinhAnh = hinhAnh
                    });
                }

                Session["Cart"] = cart;
            }
        }

        private void LoadGioHang()
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart != null && cart.Count > 0)
            {
                rptCart.DataSource = cart;
                rptCart.DataBind();

                decimal tongTien = cart.Sum(x => x.ThanhTien);
                
                lblTongTien.Text = String.Format("{0:0,0}đ", tongTien);
                
                pnCart.Visible = true;
                pnEmpty.Visible = false;
            }
            else
            {
                pnCart.Visible = false;
                pnEmpty.Visible = true;
            }
        }

        protected void rptCart_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                Guid sanPhamID = Guid.Parse(e.CommandArgument.ToString());
                List<CartItem> cart = Session["Cart"] as List<CartItem>;
                if (cart != null)
                {
                    var itemToRemove = cart.FirstOrDefault(x => x.SanPhamID == sanPhamID);
                    if (itemToRemove != null)
                    {
                        cart.Remove(itemToRemove);
                        Session["Cart"] = cart;
                    }
                }
                LoadGioHang();
            }
        }
    }
}
