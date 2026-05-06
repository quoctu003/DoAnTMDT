<%@ Page Title="Quản Lý Khách Hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Admin"] == null)
            Response.Redirect("AdminLogin.aspx");
            
        if (!IsPostBack)
        {
            string sql = "SELECT ID, HoTen, Email, SoDienThoai, NgayTao FROM KhachHang ORDER BY NgayTao DESC";
            gvKhachHang.DataSource = Do_AN_TMDT.Models.DBHelper.GetData(sql);
            gvKhachHang.DataBind();
        }
    }
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container section-padding">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="section-title mb-0"><i class="bi bi-people me-2"></i>Quản Lý Khách Hàng</h2>
            <a href="Admin.aspx" class="btn btn-outline-secondary"><i class="bi bi-arrow-left me-1"></i>Quay lại</a>
        </div>
        
        <div class="table-responsive admin-table">
            <asp:GridView ID="gvKhachHang" runat="server" CssClass="table table-hover align-middle mb-0" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="HoTen" HeaderText="Họ Tên" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="SoDienThoai" HeaderText="Số Điện Thoại" />
                    <asp:BoundField DataField="NgayTao" HeaderText="Ngày Tham Gia" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:TemplateField HeaderText="Thao Tác">
                        <ItemTemplate>
                            <button type="button" class="btn btn-sm btn-outline-info" onclick="alert('Đang cập nhật');"><i class="bi bi-eye"></i></button>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="text-center py-4 text-muted">Chưa có khách hàng nào.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
