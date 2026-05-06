<%@ Page Title="Quản Lý Đơn Hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Admin"] == null)
        {
            Response.Redirect("AdminLogin.aspx");
        }
        if (!IsPostBack)
        {
            LoadDonHang();
        }
    }

    private void LoadDonHang()
    {
        string sql = "SELECT d.ID, k.HoTen, k.SoDienThoai, d.NgayDat, d.TongTien, d.TrangThaiDonHang FROM DonHang d JOIN KhachHang k ON d.KhachHangID = k.ID ORDER BY d.NgayDat DESC";
        gvDonHang.DataSource = Do_AN_TMDT.Models.DBHelper.GetData(sql);
        gvDonHang.DataBind();
    }

    protected void gvDonHang_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Duyet")
        {
            string id = e.CommandArgument.ToString();
            string sql = "UPDATE DonHang SET TrangThaiDonHang = 1 WHERE ID = @ID";
            Do_AN_TMDT.Models.DBHelper.ExecuteQuery(sql, new SqlParameter[] { new SqlParameter("@ID", id) });
            LoadDonHang();
        }
        else if (e.CommandName == "HoanThanh")
        {
            string id = e.CommandArgument.ToString();
            string sql = "UPDATE DonHang SET TrangThaiDonHang = 2, TrangThaiThanhToan = 1 WHERE ID = @ID";
            Do_AN_TMDT.Models.DBHelper.ExecuteQuery(sql, new SqlParameter[] { new SqlParameter("@ID", id) });
            LoadDonHang();
        }
    }
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container section-padding">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="section-title mb-0"><i class="bi bi-bag-check me-2"></i>Quản Lý Đơn Hàng</h2>
            <a href="Admin.aspx" class="btn btn-outline-secondary"><i class="bi bi-arrow-left me-1"></i>Quay lại</a>
        </div>
        
        <div class="table-responsive admin-table">
            <asp:GridView ID="gvDonHang" runat="server" CssClass="table table-hover align-middle mb-0" AutoGenerateColumns="False" OnRowCommand="gvDonHang_RowCommand">
                <Columns>
                    <asp:BoundField DataField="HoTen" HeaderText="Khách Hàng" />
                    <asp:BoundField DataField="SoDienThoai" HeaderText="SĐT" />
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
                            <asp:Button runat="server" CommandName="Duyet" CommandArgument='<%# Eval("ID") %>' Text="Duyệt" CssClass="btn btn-sm btn-info text-white" Visible='<%# Eval("TrangThaiDonHang").ToString() == "0" %>' />
                            <asp:Button runat="server" CommandName="HoanThanh" CommandArgument='<%# Eval("ID") %>' Text="Hoàn Thành" CssClass="btn btn-sm btn-success" Visible='<%# Eval("TrangThaiDonHang").ToString() == "1" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center py-4 text-muted">Chưa có đơn hàng nào.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
