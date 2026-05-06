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
            // Lấy mock data trước (luôn có)
            DataTable mockDt = MockDataStore.GetMockTable();
            DataTable dt = null;
            bool dbConnected = false;

            // Thử kết nối database
            try
            {
                string query = "SELECT TOP 20 ID, TenSP, GiaGoc, GiaKhuyenMai, HinhAnhDaiDien, ThongSoKyThuat FROM SanPham WHERE TrangThai = 1 ORDER BY NgayTao DESC";
                dt = DBHelper.GetData(query);
                if (dt != null && dt.Rows.Count > 0)
                    dbConnected = true;
            }
            catch { /* Bỏ qua lỗi kết nối, dùng mock data */ }

            // Nếu không kết nối được DB hoặc DB trống → dùng Mock Data
            if (!dbConnected || dt == null || dt.Rows.Count == 0)
            {
                dt = mockDt;
                // Hiển thị thông báo nhỏ (không phải lỗi) - chỉ hiển thị nếu có lblError
                if (lblError != null)
                    lblError.Text = ""; // Không hiển thị lỗi, mock data đủ dùng
            }
            else
            {
                // Hợp nhất Mock Data vào dữ liệu DB (thêm sản phẩm mock chưa có trong DB)
                foreach (DataRow row in mockDt.Rows)
                {
                    bool exists = false;
                    foreach (DataRow dbRow in dt.Rows)
                    {
                        if (dbRow["TenSP"].ToString() == row["TenSP"].ToString())
                        {
                            exists = true;
                            break;
                        }
                    }
                    if (!exists)
                    {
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

            // Lọc theo danh mục hoặc tìm kiếm
            string cat = Request.QueryString["cat"];
            string search = Request.QueryString["search"];

            if (!string.IsNullOrEmpty(cat) || !string.IsNullOrEmpty(search))
            {
                DataTable filteredDt = dt.Clone();
                foreach (DataRow row in dt.Rows)
                {
                    string name = row["TenSP"].ToString().ToLower();
                    string spec = row["ThongSoKyThuat"].ToString().ToLower();
                    bool match = false;

                    if (!string.IsNullOrEmpty(cat))
                    {
                        switch (cat)
                        {
                            case "gaming":
                                match = name.Contains("rog") || name.Contains("predator") || name.Contains("titan") 
                                     || name.Contains("alienware") || name.Contains("legion") || name.Contains("scar")
                                     || name.Contains("helios") || name.Contains("msi") || spec.Contains("rtx");
                                break;
                            case "vanphong":
                                match = name.Contains("macbook") || name.Contains("xps") || name.Contains("spectre")
                                     || name.Contains("thinkpad") || name.Contains("zenbook") || name.Contains("gram")
                                     || name.Contains("surface") || name.Contains("swift") || name.Contains("inspiron")
                                     || name.Contains("vivobook") || name.Contains("studio");
                                break;
                            case "phukien":
                                match = name.Contains("chuột") || name.Contains("phím") || name.Contains("tai nghe")
                                     || name.Contains("balo") || name.Contains("airpods") || name.Contains("sạc")
                                     || name.Contains("giá đỡ") || name.Contains("logitech") || name.Contains("keychron")
                                     || name.Contains("sony") || name.Contains("anker") || name.Contains("razer")
                                     || name.Contains("tucano") || name.Contains("moft");
                                break;
                            case "hssv":
                                match = name.Contains("swift") || name.Contains("zenbook") || name.Contains("vivobook")
                                     || name.Contains("macbook air") || name.Contains("chuột") || name.Contains("balo")
                                     || name.Contains("inspiron") || name.Contains("gram");
                                break;
                            case "tragop":
                                try { match = Convert.ToDecimal(row["GiaKhuyenMai"]) > 20000000; } catch { }
                                break;
                            case "flashsale":
                                match = name.Contains("rog") || name.Contains("macbook") || name.Contains("xps")
                                     || name.Contains("chuột") || name.Contains("predator");
                                break;
                        }
                    }
                    else if (!string.IsNullOrEmpty(search))
                    {
                        string keyword = search.ToLower();
                        match = name.Contains(keyword) || spec.Contains(keyword);
                    }

                    if (match) filteredDt.ImportRow(row);
                }
                dt = filteredDt;
            }

            rptSanPham.DataSource = dt;
            rptSanPham.DataBind();
        }

        protected void rptSanPham_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string sanPhamID = e.CommandArgument.ToString();
            Response.Redirect("~/GioHang.aspx?add=" + sanPhamID);
        }
    }
}