<%@ Page Title="Trang Quản Trị" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Admin"] == null)
        {
            Response.Redirect("AdminLogin.aspx");
            return;
        }

        if (!IsPostBack)
        {
            LoadDonHang();
            LoadThongKe();
        }
    }

    private void LoadDonHang()
    {
        try
        {
            string sql = "SELECT TOP 10 d.ID, k.HoTen, d.NgayDat, d.TongTien, d.TrangThaiDonHang FROM DonHang d JOIN KhachHang k ON d.KhachHangID = k.ID ORDER BY d.NgayDat DESC";
            gvDonHang.DataSource = Do_AN_TMDT.Models.DBHelper.GetData(sql);
            gvDonHang.DataBind();
        }
        catch (Exception ex)
        {
            lblError.Text = ex.Message;
        }
    }

    private void LoadThongKe()
    {
        try
        {
            // Sản phẩm
            var dtSP = Do_AN_TMDT.Models.DBHelper.GetData("SELECT COUNT(ID) FROM SanPham");
            if (dtSP.Rows.Count > 0) lblTotalProducts.Text = dtSP.Rows[0][0].ToString();

            // Đơn hàng
            var dtDH = Do_AN_TMDT.Models.DBHelper.GetData("SELECT COUNT(ID) FROM DonHang");
            if (dtDH.Rows.Count > 0) lblTotalOrders.Text = dtDH.Rows[0][0].ToString();

            // Khách hàng
            var dtKH = Do_AN_TMDT.Models.DBHelper.GetData("SELECT COUNT(ID) FROM KhachHang");
            if (dtKH.Rows.Count > 0) lblTotalCustomers.Text = dtKH.Rows[0][0].ToString();

            // Doanh thu (Tính tổng tiền các đơn hàng đã thanh toán hoặc hoàn thành, giả sử TrangThaiThanhToan = 1 hoặc TrangThaiDonHang = 2)
            var dtDT = Do_AN_TMDT.Models.DBHelper.GetData("SELECT SUM(TongTien) FROM DonHang WHERE TrangThaiThanhToan = 1");
            if (dtDT.Rows.Count > 0 && dtDT.Rows[0][0] != DBNull.Value)
            {
                decimal total = Convert.ToDecimal(dtDT.Rows[0][0]);
                if (total >= 1000000)
                    lblTotalRevenue.Text = (total / 1000000).ToString("0.##") + "M";
                else
                    lblTotalRevenue.Text = total.ToString("N0") + "đ";
            }
        }
        catch (Exception ex)
        {
            lblError.Text += " Lỗi thống kê: " + ex.Message;
        }
    }
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container section-padding">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="section-title mb-0"><i class="bi bi-speedometer2 me-2"></i>Bảng Điều Khiển</h2>
            <div class="d-flex align-items-center gap-3">
                <span class="fw-bold"><i class="bi bi-person-circle me-1"></i> Xin chào, <%= Session["AdminName"] != null ? Session["AdminName"].ToString() : "Admin" %></span>
                <a href="Logout.aspx" class="btn btn-outline-danger btn-sm"><i class="bi bi-box-arrow-right me-1"></i>Đăng Xuất</a>
            </div>
        </div>
        
        <!-- STAT CARDS -->
        <div class="row g-4 mb-5">
            <div class="col-md-3 col-6">
                <div class="stat-card stat-products">
                    <i class="bi bi-laptop stat-icon"></i>
                    <div class="stat-label">Sản Phẩm</div>
                    <div class="stat-number"><asp:Label ID="lblTotalProducts" runat="server">0</asp:Label></div>
                    <a href="QuanLySanPham.aspx" class="btn btn-sm mt-2" style="background: rgba(255,255,255,0.2); color: white; border-radius: 20px;">Quản lý →</a>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card stat-orders">
                    <i class="bi bi-bag-check stat-icon"></i>
                    <div class="stat-label">Đơn Hàng</div>
                    <div class="stat-number"><asp:Label ID="lblTotalOrders" runat="server">0</asp:Label></div>
                    <a href="QuanLyDonHang.aspx" class="btn btn-sm mt-2" style="background: rgba(255,255,255,0.2); color: white; border-radius: 20px;">Quản lý →</a>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card stat-customers">
                    <i class="bi bi-people stat-icon"></i>
                    <div class="stat-label">Khách Hàng</div>
                    <div class="stat-number"><asp:Label ID="lblTotalCustomers" runat="server">0</asp:Label></div>
                    <a href="QuanLyKhachHang.aspx" class="btn btn-sm mt-2" style="background: rgba(255,255,255,0.2); color: white; border-radius: 20px;">Quản lý →</a>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card stat-revenue">
                    <i class="bi bi-graph-up-arrow stat-icon"></i>
                    <div class="stat-label">Doanh Thu</div>
                    <div class="stat-number"><asp:Label ID="lblTotalRevenue" runat="server">0đ</asp:Label></div>
                    <a href="QuanLyDoanhThu.aspx" class="btn btn-sm mt-2" style="background: rgba(255,255,255,0.2); color: white; border-radius: 20px;">Chi tiết →</a>
                </div>
            </div>
        </div>

        <!-- BẢNG ĐƠN HÀNG -->
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 class="fw-bold mb-0"><i class="bi bi-table me-2"></i>10 Đơn Hàng Mới Nhất</h4>
        </div>
        <asp:Label ID="lblError" runat="server" CssClass="text-danger fw-bold d-block mb-3"></asp:Label>
        <div class="table-responsive admin-table">
            <asp:GridView ID="gvDonHang" runat="server" CssClass="table table-hover align-middle mb-0" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="HoTen" HeaderText="Khách Hàng" />
                    <asp:BoundField DataField="NgayDat" HeaderText="Ngày Đặt" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                    <asp:BoundField DataField="TongTien" HeaderText="Tổng Tiền" DataFormatString="{0:0,0} đ" />
                    <asp:TemplateField HeaderText="Trạng Thái">
                        <ItemTemplate>
                            <span class='badge rounded-pill <%# Eval("TrangThaiDonHang").ToString() == "0" ? "bg-warning text-dark" : Eval("TrangThaiDonHang").ToString() == "1" ? "bg-info text-white" : "bg-success" %>' style="padding: 0.4em 1em;">
                                <%# Eval("TrangThaiDonHang").ToString() == "0" ? "⏳ Chờ duyệt" : Eval("TrangThaiDonHang").ToString() == "1" ? "🚚 Đang giao" : "✅ Hoàn thành" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Thao Tác">
                        <ItemTemplate>
                            <button type="button" class="btn btn-sm btn-outline-tech">
                                <i class="bi bi-eye me-1"></i>Xem
                            </button>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
