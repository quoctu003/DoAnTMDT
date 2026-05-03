<%@ Page Title="Liên Hệ" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Do_AN_TMDT.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- HERO -->
    <section class="hero-section" style="padding: 3rem 0;">
        <div class="container position-relative" style="z-index: 2;">
            <h1 style="font-size: 2.5rem;">Liên Hệ Với Chúng Tôi</h1>
            <p class="mt-2">Chúng tôi luôn sẵn sàng hỗ trợ bạn</p>
        </div>
    </section>

    <section class="section-padding">
        <div class="container">
            <div class="row g-4">
                <!-- THÔNG TIN LIÊN HỆ -->
                <div class="col-lg-5">
                    <h2 class="section-title">Thông Tin</h2>
                    
                    <div class="d-flex align-items-start gap-3 mb-4">
                        <div class="feature-icon" style="background: linear-gradient(135deg, #667eea, #764ba2); min-width: 50px; width: 50px; height: 50px; font-size: 1.2rem;">
                            <i class="bi bi-geo-alt"></i>
                        </div>
                        <div>
                            <h6 class="fw-bold mb-1">Địa chỉ</h6>
                            <p class="text-muted mb-0">123 Đường ABC, Quận 1, TP. Hồ Chí Minh</p>
                        </div>
                    </div>
                    
                    <div class="d-flex align-items-start gap-3 mb-4">
                        <div class="feature-icon" style="background: linear-gradient(135deg, #00b894, #00cec9); min-width: 50px; width: 50px; height: 50px; font-size: 1.2rem;">
                            <i class="bi bi-telephone"></i>
                        </div>
                        <div>
                            <h6 class="fw-bold mb-1">Hotline</h6>
                            <p class="text-muted mb-0">1900.xxxx (8:00 - 21:00)</p>
                        </div>
                    </div>
                    
                    <div class="d-flex align-items-start gap-3 mb-4">
                        <div class="feature-icon" style="background: linear-gradient(135deg, #e84393, #fd79a8); min-width: 50px; width: 50px; height: 50px; font-size: 1.2rem;">
                            <i class="bi bi-envelope"></i>
                        </div>
                        <div>
                            <h6 class="fw-bold mb-1">Email</h6>
                            <p class="text-muted mb-0">info@techlaptop.vn</p>
                        </div>
                    </div>

                    <div class="mt-4">
                        <h6 class="fw-bold mb-2">Theo dõi chúng tôi</h6>
                        <a href="#" class="social-icon" style="background: var(--primary);"><i class="bi bi-facebook"></i></a>
                        <a href="#" class="social-icon" style="background: #dc3545;"><i class="bi bi-youtube"></i></a>
                        <a href="#" class="social-icon" style="background: #333;"><i class="bi bi-tiktok"></i></a>
                        <a href="#" class="social-icon" style="background: #e84393;"><i class="bi bi-instagram"></i></a>
                    </div>
                </div>

                <!-- FORM LIÊN HỆ -->
                <div class="col-lg-7">
                    <div class="checkout-card">
                        <h4 class="fw-bold mb-4"><i class="bi bi-chat-left-text text-primary me-2"></i>Gửi Tin Nhắn</h4>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Họ và tên</label>
                                <input type="text" class="form-control form-control-lg" placeholder="Nhập họ tên..." />
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Email</label>
                                <input type="email" class="form-control form-control-lg" placeholder="email@example.com" />
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-semibold">Chủ đề</label>
                                <input type="text" class="form-control form-control-lg" placeholder="Tôi muốn hỏi về..." />
                            </div>
                            <div class="col-12">
                                <label class="form-label fw-semibold">Nội dung</label>
                                <textarea class="form-control form-control-lg" rows="5" placeholder="Nhập nội dung tin nhắn..."></textarea>
                            </div>
                            <div class="col-12">
                                <button type="button" class="btn btn-tech btn-lg px-5"><i class="bi bi-send me-2"></i>Gửi Tin Nhắn</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
