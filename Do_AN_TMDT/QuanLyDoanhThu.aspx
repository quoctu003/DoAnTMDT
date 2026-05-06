<%@ Page Title="Doanh Thu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Admin"] == null)
            Response.Redirect("AdminLogin.aspx");
            
        if (!IsPostBack)
        {
            string sql = "SELECT CONVERT(date, NgayDat) as Ngay, COUNT(ID) as SoDon, SUM(TongTien) as DoanhThu FROM DonHang WHERE TrangThaiThanhToan = 1 OR TrangThaiDonHang = 2 GROUP BY CONVERT(date, NgayDat) ORDER BY Ngay DESC";
            gvDoanhThu.DataSource = Do_AN_TMDT.Models.DBHelper.GetData(sql);
            gvDoanhThu.DataBind();
        }
    }
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container section-padding">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="section-title mb-0"><i class="bi bi-graph-up-arrow me-2"></i>Thống Kê Doanh Thu</h2>
            <a href="Admin.aspx" class="btn btn-outline-secondary"><i class="bi bi-arrow-left me-1"></i>Quay lại</a>
        </div>
        
        <div class="table-responsive admin-table">
            <asp:GridView ID="gvDoanhThu" runat="server" CssClass="table table-hover align-middle mb-0" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="Ngay" HeaderText="Ngày" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:BoundField DataField="SoDon" HeaderText="Số Đơn Hoàn Thành" />
                    <asp:BoundField DataField="DoanhThu" HeaderText="Doanh Thu" DataFormatString="{0:0,0} đ" />
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center py-4 text-muted">Chưa có dữ liệu doanh thu.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
