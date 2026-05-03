using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Do_AN_TMDT.Models;

namespace Do_AN_TMDT
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSanPham();
            }
        }

        private void LoadSanPham()
        {
            string query = "SELECT TOP 12 ID, TenSP, GiaGoc, GiaKhuyenMai, HinhAnhDaiDien, ThongSoKyThuat FROM SanPham ORDER BY NgayTao DESC";
            DataTable dt = null;
            
            try { 
                dt = DBHelper.GetData(query); 
            } 
            catch { }

            DataTable mockDt = Do_AN_TMDT.Models.MockDataStore.GetMockTable();

            if (dt == null || dt.Rows.Count == 0)
            {
                dt = mockDt;
            }
            else
            {
                // Hợp nhất dữ liệu Mock (Phụ kiện, Văn phòng mới) vào dữ liệu DB
                foreach (DataRow row in mockDt.Rows)
                {
                    bool exists = false;
                    foreach(DataRow dbRow in dt.Rows) {
                         if (dbRow["TenSP"].ToString() == row["TenSP"].ToString()) { exists = true; break; }
                    }
                    if (!exists) {
                         DataRow newRow = dt.NewRow();
                         newRow["ID"] = row["ID"];
                         newRow["TenSP"] = row["TenSP"];
                         newRow["GiaGoc"] = row["GiaGoc"];
                         newRow["GiaKhuyenMai"] = row["GiaKhuyenMai"];
                         newRow["HinhAnhDaiDien"] = row["HinhAnhDaiDien"];
                         newRow["ThongSoKyThuat"] = row["ThongSoKyThuat"];
                         dt.Rows.Add(newRow);
                    }
                }
            }

            string cat = Request.QueryString["cat"];
            string search = Request.QueryString["search"];
            
            if (!string.IsNullOrEmpty(cat) || !string.IsNullOrEmpty(search))
            {
                DataTable filteredDt = dt.Clone();
                foreach (DataRow row in dt.Rows)
                {
                    string name = row["TenSP"].ToString().ToLower();
                    bool match = false;

                    if (!string.IsNullOrEmpty(cat))
                    {
                        if (cat == "gaming" && (name.Contains("rog") || name.Contains("predator") || name.Contains("titan") || name.Contains("alienware") || name.Contains("legion"))) match = true;
                        if (cat == "vanphong" && (name.Contains("macbook") || name.Contains("xps") || name.Contains("spectre") || name.Contains("thinkpad") || name.Contains("văn phòng") || name.Contains("nhẹ") || name.Contains("studio") || name.Contains("zenbook") || name.Contains("gram") || name.Contains("surface") || name.Contains("swift"))) match = true;
                        if (cat == "phukien" && (name.Contains("chuột") || name.Contains("phím") || name.Contains("tai nghe") || name.Contains("balo") || name.Contains("airpods") || name.Contains("sạc") || name.Contains("giá đỡ"))) match = true;
                        if (cat == "hssv" && (name.Contains("swift") || name.Contains("zenbook") || name.Contains("macbook air") || name.Contains("chuột") || name.Contains("balo"))) match = true;
                        if (cat == "tragop" && (Convert.ToDecimal(row["GiaKhuyenMai"]) > 20000000)) match = true;
                        if (cat == "flashsale" && (name.Contains("rog") || name.Contains("macbook") || name.Contains("xps") || name.Contains("chuột"))) match = true;
                    }
                    else if (!string.IsNullOrEmpty(search))
                    {
                        if (name.Contains(search.ToLower()) || row["ThongSoKyThuat"].ToString().ToLower().Contains(search.ToLower())) match = true;
                    }
                    
                    if (match) filteredDt.ImportRow(row);
                }
                dt = filteredDt; // Áp dụng bộ lọc
            }

            rptSanPham.DataSource = dt;
            rptSanPham.DataBind();
        }

        protected void rptSanPham_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            // Xử lý khi bấm nút Thêm Giỏ Hàng
            string sanPhamID = e.CommandArgument.ToString();
            Response.Redirect("~/GioHang.aspx?add=" + sanPhamID);
        }
    }
}