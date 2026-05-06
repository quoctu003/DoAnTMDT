<%@ Page Title="Quản Lý Sản Phẩm" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["Admin"] == null)
            Response.Redirect("AdminLogin.aspx");
            
        if (!IsPostBack)
        {
            string sql = "SELECT p.ID, p.TenSP, c.TenNhom, t.TenThuongHieu, p.GiaKhuyenMai, p.SoLuongTon FROM SanPham p JOIN NhomSanPham c ON p.NhomSanPhamID = c.ID JOIN ThuongHieu t ON p.ThuongHieuID = t.ID ORDER BY p.NgayTao DESC";
            gvSanPham.DataSource = Do_AN_TMDT.Models.DBHelper.GetData(sql);
            gvSanPham.DataBind();
        }
    }
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container section-padding">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="section-title mb-0"><i class="bi bi-laptop me-2"></i>Quản Lý Sản Phẩm</h2>
            <div>
                <a href="Admin.aspx" class="btn btn-outline-secondary me-2"><i class="bi bi-arrow-left me-1"></i>Quay lại</a>
                <button type="button" class="btn btn-tech" onclick="alert('Tính năng Thêm mới đang cập nhật');"><i class="bi bi-plus-lg me-1"></i>Thêm Mới</button>
            </div>
        </div>
        
        <div class="table-responsive admin-table">
            <asp:GridView ID="gvSanPham" runat="server" CssClass="table table-hover align-middle mb-0" AutoGenerateColumns="False">
                <Columns>
                    <asp:BoundField DataField="TenSP" HeaderText="Tên Sản Phẩm" />
                    <asp:BoundField DataField="TenNhom" HeaderText="Danh Mục" />
                    <asp:BoundField DataField="TenThuongHieu" HeaderText="Thương Hiệu" />
                    <asp:BoundField DataField="GiaKhuyenMai" HeaderText="Giá Bán" DataFormatString="{0:0,0} đ" />
                    <asp:BoundField DataField="SoLuongTon" HeaderText="Tồn Kho" />
                    <asp:TemplateField HeaderText="Thao Tác">
                        <ItemTemplate>
                            <button type="button" class="btn btn-sm btn-outline-primary" onclick="alert('Đang cập nhật');"><i class="bi bi-pencil"></i></button>
                            <button type="button" class="btn btn-sm btn-outline-danger" onclick="alert('Đang cập nhật');"><i class="bi bi-trash"></i></button>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
