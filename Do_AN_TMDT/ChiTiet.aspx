<%@ Page Title="Chi Tiết Sản Phẩm" Language="C#" MasterPageFile="~/Site.Master" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="Do_AN_TMDT.Models" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadChiTiet();
        }
    }

    private void LoadChiTiet()
    {
        if (Request.QueryString["id"] != null)
        {
            string id = Request.QueryString["id"];
            DataTable dt = null;
            try
            {
                string query = "SELECT * FROM SanPham WHERE ID = @ID";
                SqlParameter[] param = new SqlParameter[] {
                    new SqlParameter("@ID", id)
                };
                dt = DBHelper.GetData(query, param);
            }
            catch { }

            if (dt != null && dt.Rows.Count > 0)
            {
                BindData(dt.Rows[0]);
            }
            else
            {
                // Tìm trong mock data
                DataRow mockRow = Do_AN_TMDT.Models.MockDataStore.GetMockProduct(id);
                if (mockRow != null)
                {
                    BindData(mockRow);
                }
                else
                {
                    lblError.Text = "Không tìm thấy sản phẩm hoặc sản phẩm đã ngừng kinh doanh!";
                }
            }
        }
        else
        {
            lblError.Text = "Mã sản phẩm không hợp lệ!";
        }
    }

    private void BindData(DataRow row)
    {
        pnlProduct.Visible = true;
        
        lblTenSP.Text = row["TenSP"].ToString();
        
        decimal giaKhuyenMai = Convert.ToDecimal(row["GiaKhuyenMai"]);
        decimal giaGoc = Convert.ToDecimal(row["GiaGoc"]);
        
        lblGiaKhuyenMai.Text = string.Format("{0:0,0} đ", giaKhuyenMai);
        lblGiaGoc.Text = string.Format("{0:0,0} đ", giaGoc);
        
        lblThongSo.Text = row["ThongSoKyThuat"].ToString();
        lblMoTa.Text = row["MoTaChiTiet"].ToString();
        
        string hinhAnh = row["HinhAnhDaiDien"].ToString();
        if (string.IsNullOrEmpty(hinhAnh))
            hinhAnh = "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=600&h=400&fit=crop";
            
        imgProduct.ImageUrl = hinhAnh;
    }

    protected void btnThemGio_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["id"] != null)
        {
            string id = Request.QueryString["id"];
            Response.Redirect("~/GioHang.aspx?add=" + id);
        }
    }
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container my-5" style="animation: fadeIn 0.5s ease;">
        <asp:Label ID="lblError" runat="server" CssClass="text-danger fw-bold d-block mb-3 fs-5 text-center"></asp:Label>
        
        <asp:Panel ID="pnlProduct" runat="server" Visible="false">
            <div class="row bg-white p-4 p-md-5 rounded-4 shadow" style="border-top: 5px solid #4361ee;">
                <!-- Hình ảnh sản phẩm -->
                <div class="col-md-5 text-center mb-4 mb-md-0 d-flex align-items-center justify-content-center">
                    <asp:Image ID="imgProduct" runat="server" CssClass="img-fluid rounded border p-3 w-100 shadow-sm" style="max-height: 450px; object-fit: contain; transition: transform 0.3s;" onmouseover="this.style.transform='scale(1.05)'" onmouseout="this.style.transform='scale(1)'" />
                </div>
                
                <!-- Thông tin sản phẩm -->
                <div class="col-md-7 ps-md-5">
                    <span class="badge bg-danger rounded-pill mb-3 px-3 py-2 fs-6"><i class="bi bi-fire"></i> HOT TREND</span>
                    <h1 class="fw-bold mb-3" style="color: #1e293b;"><asp:Label ID="lblTenSP" runat="server"></asp:Label></h1>
                    
                    <div class="d-flex align-items-center mb-4 border-bottom pb-4">
                        <span class="text-danger fw-bold me-3" style="font-size: 2.2rem;"><asp:Label ID="lblGiaKhuyenMai" runat="server"></asp:Label></span>
                        <span class="text-muted text-decoration-line-through fs-5 mt-2"><asp:Label ID="lblGiaGoc" runat="server"></asp:Label></span>
                    </div>
                    
                    <div class="mb-4">
                        <h5 class="fw-bold mb-3"><i class="bi bi-cpu text-primary"></i> Thông số kỹ thuật nổi bật:</h5>
                        <p class="text-secondary bg-light p-3 rounded-3 border-start border-primary border-4" style="font-size: 1.1rem;"><asp:Label ID="lblThongSo" runat="server"></asp:Label></p>
                    </div>
                    
                    <div class="mb-5">
                        <h5 class="fw-bold mb-3"><i class="bi bi-info-circle text-info"></i> Mô tả chi tiết:</h5>
                        <p class="text-secondary" style="line-height: 1.8; font-size: 1.05rem;"><asp:Label ID="lblMoTa" runat="server"></asp:Label></p>
                    </div>
                    
                    <div class="d-flex align-items-center gap-3">
                        <asp:Button ID="btnThemGio" runat="server" Text="🛒 Thêm vào giỏ hàng" CssClass="btn btn-primary btn-lg rounded-pill px-5 shadow fw-bold" OnClick="btnThemGio_Click" style="background: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%); border: none; transition: transform 0.2s;" onmouseover="this.style.transform='translateY(-3px)'" onmouseout="this.style.transform='translateY(0)'" />
                        <a href="Default.aspx" class="btn btn-outline-secondary btn-lg rounded-pill px-4 fw-bold">Quay lại</a>
                    </div>
                </div>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
