<%@ Page Title="Thanh Toán" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ThanhToan.aspx.cs" Inherits="Do_AN_TMDT.ThanhToan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(0,0,0,0.05);
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.05);
        }
        .checkout-steps {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 3rem;
        }
        .step-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
            color: #94a3b8;
        }
        .step-item.active {
            color: #4361ee;
        }
        .step-item.done {
            color: #10b981;
        }
        .step-num {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #f1f5f9;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }
        .step-item.active .step-num {
            background: #4361ee;
            color: white;
            box-shadow: 0 0 15px rgba(67, 97, 238, 0.4);
        }
        .step-item.done .step-num {
            background: #10b981;
            color: white;
        }
        .step-connector {
            flex-grow: 1;
            height: 2px;
            background: #e2e8f0;
            margin: 0 20px;
            max-width: 100px;
        }
        .form-control, .form-select {
            border-radius: 10px;
            padding: 0.8rem 1.2rem;
            border: 1px solid #e2e8f0;
            background: #f8fafc;
            transition: all 0.3s;
        }
        .form-control:focus, .form-select:focus {
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.15);
            border-color: #4361ee;
            background: white;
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
        <!-- STEP INDICATORS -->
        <div class="checkout-steps">
            <div class="step-item done">
                <span class="step-num"><i class="bi bi-check"></i></span>
                <span>Giỏ hàng</span>
            </div>
            <div class="step-connector"></div>
            <div class="step-item active">
                <span class="step-num">2</span>
                <span>Thanh toán</span>
            </div>
            <div class="step-connector"></div>
            <div class="step-item">
                <span class="step-num">3</span>
                <span>Hoàn tất</span>
            </div>
        </div>

        <div class="row g-4">
            <!-- FORM THÔNG TIN -->
            <div class="col-lg-7">
                <div class="glass-card p-4 p-md-5">
                    <h4 class="fw-bold mb-4" style="color: #1e293b;"><i class="bi bi-geo-alt text-primary me-2"></i>Thông Tin Giao Hàng</h4>
                    
                    <div class="mb-4">
                        <label class="form-label fw-semibold text-secondary"><i class="bi bi-person me-1"></i>Họ tên khách hàng</label>
                        <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" placeholder="Nhập họ và tên..." Required="true"></asp:TextBox>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold text-secondary"><i class="bi bi-telephone me-1"></i>Số điện thoại</label>
                        <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control" placeholder="Nhập số điện thoại..." Required="true"></asp:TextBox>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-semibold text-secondary"><i class="bi bi-house-door me-1"></i>Địa chỉ nhận hàng</label>
                        <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Số nhà, đường, phường/xã, quận/huyện, tỉnh/thành phố..." Required="true"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold text-secondary"><i class="bi bi-wallet2 me-1"></i>Phương thức thanh toán</label>
                        <asp:DropDownList ID="ddlThanhToan" runat="server" CssClass="form-select form-select-lg fw-bold text-dark">
                            <asp:ListItem Value="0">💵 Thanh toán khi nhận hàng (COD)</asp:ListItem>
                            <asp:ListItem Value="1">💳 Thanh toán Online qua thẻ / VNPay</asp:ListItem>
                            <asp:ListItem Value="2">🏦 Chuyển khoản ngân hàng</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
            </div>
            
            <!-- TÓM TẮT ĐƠN HÀNG -->
            <div class="col-lg-5">
                <div class="glass-card p-4 p-md-5 position-sticky" style="top: 2rem; border-top: 5px solid #4361ee;">
                    <h5 class="fw-bold mb-4 border-bottom pb-3"><i class="bi bi-receipt me-2 text-primary"></i>Đơn Hàng Của Bạn</h5>
                    
                    <div class="mb-4" style="max-height: 300px; overflow-y: auto; padding-right: 10px;">
                        <asp:Repeater ID="rptSummary" runat="server">
                            <ItemTemplate>
                                <div class="d-flex justify-content-between mb-3 pb-3" style="border-bottom: 1px dashed #e2e8f0;">
                                    <div class="pe-3">
                                        <h6 class="fw-bold text-dark mb-1 lh-base"><%# Eval("TenSP") %></h6>
                                        <small class="text-primary fw-bold bg-light px-2 py-1 rounded">SL: <%# Eval("SoLuong") %></small>
                                    </div>
                                    <strong class="text-danger"><%# String.Format("{0:0,0}đ", Eval("ThanhTien")) %></strong>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                    
                    <div class="d-flex justify-content-between mb-2 text-muted">
                        <span>Tạm tính:</span>
                        <span class="fw-bold text-dark"><%= string.Format("{0:0,0}đ", (Session["Cart"] as System.Collections.Generic.List<Do_AN_TMDT.Models.CartItem>)?.Sum(x => x.ThanhTien) ?? 0) %></span>
                    </div>
                    <div class="d-flex justify-content-between mb-3 text-muted border-bottom pb-3">
                        <span>Phí giao hàng:</span>
                        <span class="fw-bold text-success">Miễn phí</span>
                    </div>
                    <div class="d-flex justify-content-between align-items-center mb-4 pt-2">
                        <span class="fs-5 fw-bold text-dark">Tổng thanh toán:</span>
                        <asp:Label ID="lblTongTien" runat="server" CssClass="text-danger fw-bold fs-3"></asp:Label>
                    </div>
                    
                    <asp:Button ID="btnDatHang" runat="server" Text="✅ XÁC NHẬN ĐẶT HÀNG" 
                        CssClass="btn btn-gradient w-100 mt-2 btn-lg rounded-pill shadow fw-bold" OnClick="btnDatHang_Click" 
                        style="font-size: 1.1rem; padding: 1rem;" />
                    
                    <a href="GioHang.aspx" class="btn btn-outline-secondary w-100 mt-3 rounded-pill fw-bold">
                        <i class="bi bi-arrow-left me-1"></i> Quay lại giỏ hàng
                    </a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
