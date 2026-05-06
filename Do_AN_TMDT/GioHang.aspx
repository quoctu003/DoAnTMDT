<%@ Page Title="Giỏ Hàng" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GioHang.aspx.cs" Inherits="Do_AN_TMDT.GioHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0,0,0,0.05);
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
        }
        .cart-item-row {
            transition: all 0.3s ease;
            border-radius: 12px;
            background: white;
        }
        .cart-item-row:hover {
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transform: translateY(-2px);
            border-color: #4361ee !important;
            z-index: 10;
            position: relative;
        }
        .btn-gradient {
            background: linear-gradient(135deg, #4361ee 0%, #3a0ca3 100%);
            color: white;
            border: none;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-gradient:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(67, 97, 238, 0.4);
            color: white;
        }
    </style>
    <div class="container section-padding my-5" style="animation: fadeIn 0.5s ease;">
        <h2 class="fw-bold mb-4" style="color: #1e293b;"><i class="bi bi-cart3 text-primary me-2"></i>Giỏ Hàng Của Bạn</h2>
        
        <!-- TRẠNG THÁI TRỐNG -->
        <asp:Panel ID="pnEmpty" runat="server" Visible="false">
            <div class="glass-card p-5 text-center my-4">
                <i class="bi bi-cart-x text-muted" style="font-size: 5rem; opacity: 0.3;"></i>
                <h3 class="fw-bold mt-4">Giỏ hàng đang trống!</h3>
                <p class="text-muted mb-4 fs-5">Hãy khám phá các sản phẩm công nghệ tuyệt vời của chúng tôi</p>
                <a href="Default.aspx" class="btn btn-gradient btn-lg rounded-pill px-5 fw-bold"><i class="bi bi-arrow-left me-2"></i>Tiếp Tục Mua Sắm</a>
            </div>
        </asp:Panel>

        <!-- BẢNG GIỎ HÀNG -->
        <asp:Panel ID="pnCart" runat="server" CssClass="row g-4">
            <div class="col-lg-8">
                <div class="glass-card p-4">
                    <div class="d-none d-md-flex text-muted fw-bold pb-3 mb-3 border-bottom">
                        <div class="col-6">Sản phẩm</div>
                        <div class="col-2 text-center">Đơn giá</div>
                        <div class="col-2 text-center">Số lượng</div>
                        <div class="col-2 text-end">Xóa</div>
                    </div>
                    
                    <asp:Repeater ID="rptCart" runat="server" OnItemCommand="rptCart_ItemCommand">
                        <ItemTemplate>
                            <div class="row align-items-center cart-item-row p-3 mb-3 border">
                                <div class="col-12 col-md-6 d-flex align-items-center mb-3 mb-md-0">
                                    <img src='<%# Eval("HinhAnh") != null && !string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? Eval("HinhAnh") : "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=80&h=60&fit=crop" %>' 
                                         alt="product" class="rounded-3 shadow-sm me-3" style="width: 80px; height: 80px; object-fit: cover;" />
                                    <div>
                                        <h6 class="fw-bold mb-1 text-dark" style="font-size: 1.05rem;"><%# Eval("TenSP") %></h6>
                                        <small class="text-muted">Mã SP: <%# Eval("SanPhamID").ToString().Substring(0, 8) %>...</small>
                                    </div>
                                </div>
                                <div class="col-4 col-md-2 text-md-center fw-bold text-danger">
                                    <%# String.Format("{0:0,0}đ", Eval("DonGia")) %>
                                </div>
                                <div class="col-4 col-md-2 text-center">
                                    <span class="badge bg-light text-dark border px-3 py-2 fs-6 rounded-pill shadow-sm"><%# Eval("SoLuong") %></span>
                                </div>
                                <div class="col-4 col-md-2 text-end">
                                    <asp:LinkButton ID="btnXoa" runat="server" CssClass="btn btn-outline-danger rounded-circle p-2" 
                                        CommandName="Remove" CommandArgument='<%# Eval("SanPhamID") %>' ToolTip="Xóa sản phẩm">
                                        <i class="bi bi-trash"></i>
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    
                    <div class="mt-4 pt-3 border-top">
                        <a href="Default.aspx" class="btn btn-outline-primary rounded-pill px-4 fw-bold"><i class="bi bi-arrow-left me-2"></i>Mua thêm sản phẩm khác</a>
                    </div>
                </div>
            </div>
            
            <div class="col-lg-4">
                <div class="glass-card p-4 position-sticky" style="top: 2rem; border-top: 5px solid #4361ee;">
                    <h5 class="fw-bold mb-4 border-bottom pb-3"><i class="bi bi-receipt me-2 text-primary"></i>Tóm tắt đơn hàng</h5>
                    <div class="d-flex justify-content-between mb-3 text-muted">
                        <span>Tạm tính:</span>
                        <span class="fw-bold text-dark"><%= string.Format("{0:0,0}đ", (Session["Cart"] as System.Collections.Generic.List<Do_AN_TMDT.Models.CartItem>)?.Sum(x => x.ThanhTien) ?? 0) %></span>
                    </div>
                    <div class="d-flex justify-content-between mb-3 text-muted border-bottom pb-3">
                        <span>Phí giao hàng:</span>
                        <span class="fw-bold text-success"><i class="bi bi-truck me-1"></i> Miễn phí</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mb-4 pt-2">
                        <span class="fs-5 fw-bold">Tổng tiền:</span>
                        <asp:Label ID="lblTongTien" runat="server" CssClass="text-danger fw-bold fs-3"></asp:Label>
                    </div>
                    
                    <a href="ThanhToan.aspx" class="btn btn-gradient btn-lg w-100 rounded-pill fw-bold shadow"><i class="bi bi-credit-card me-2"></i>Tiến Hành Đặt Hàng</a>
                    
                    <div class="text-center mt-4 small text-muted">
                        <i class="bi bi-shield-check text-success me-1"></i> Giao dịch bảo mật và an toàn 100%
                    </div>
                </div>
            </div>
        </asp:Panel>
    </div>
</asp:Content>
