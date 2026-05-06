<%@ Page Title="Đăng Nhập Quản Trị" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["Admin"] != null)
            {
                Response.Redirect("Admin.aspx");
            }
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text.Trim();
        string password = txtPassword.Text.Trim();

        if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
        {
            lblError.Text = "Vui lòng nhập đầy đủ tài khoản và mật khẩu.";
            return;
        }

        try
        {
            string query = "SELECT HoTen FROM NhanVien WHERE TaiKhoan = @TaiKhoan AND MatKhau = @MatKhau";
            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@TaiKhoan", username),
                new SqlParameter("@MatKhau", password)
            };

            DataTable dt = Do_AN_TMDT.Models.DBHelper.GetData(query, parameters);

            if (dt.Rows.Count > 0)
            {
                Session["Admin"] = username;
                Session["AdminName"] = dt.Rows[0]["HoTen"].ToString();
                Response.Redirect("Admin.aspx");
            }
            else
            {
                lblError.Text = "Tài khoản hoặc mật khẩu không chính xác!";
            }
        }
        catch (Exception ex)
        {
            lblError.Text = "Lỗi kết nối cơ sở dữ liệu: " + ex.Message;
        }
    }
</script>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container section-padding" style="max-width: 500px; margin-top: 50px; margin-bottom: 50px;">
        <div class="card shadow-lg" style="border-radius: 15px; border: none;">
            <div class="card-header text-center" style="background: var(--primary); color: white; border-radius: 15px 15px 0 0; padding: 20px;">
                <h3 class="mb-0"><i class="bi bi-shield-lock me-2"></i>Đăng Nhập Quản Trị</h3>
            </div>
            <div class="card-body p-4">
                <asp:Label ID="lblError" runat="server" CssClass="text-danger d-block mb-3 fw-bold"></asp:Label>
                
                <div class="mb-3">
                    <label class="form-label fw-bold">Tài khoản</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light"><i class="bi bi-person"></i></span>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Nhập tài khoản admin..."></asp:TextBox>
                    </div>
                </div>
                
                <div class="mb-4">
                    <label class="form-label fw-bold">Mật khẩu</label>
                    <div class="input-group">
                        <span class="input-group-text bg-light"><i class="bi bi-key"></i></span>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Nhập mật khẩu..."></asp:TextBox>
                    </div>
                </div>
                
                <asp:Button ID="btnLogin" runat="server" Text="Đăng Nhập" CssClass="btn btn-tech w-100 py-2 fw-bold" OnClick="btnLogin_Click" />
            </div>
        </div>
    </div>
</asp:Content>
