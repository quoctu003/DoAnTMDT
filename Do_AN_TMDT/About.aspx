<%@ Page Title="Giới Thiệu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="Do_AN_TMDT.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- HERO -->
    <section class="hero-section" style="padding: 3rem 0;">
        <div class="container position-relative" style="z-index: 2;">
            <h1 style="font-size: 2.5rem;">Về TechLaptop</h1>
            <p class="mt-2">Đơn vị phân phối laptop và phụ kiện công nghệ hàng đầu Việt Nam</p>
        </div>
    </section>

    <section class="section-padding">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6">
                    <h2 class="section-title">Câu Chuyện Của Chúng Tôi</h2>
                    <p class="text-muted">TechLaptop được thành lập với sứ mệnh mang đến cho khách hàng những sản phẩm công nghệ chính hãng với mức giá hợp lý nhất. Chúng tôi tin rằng mọi người đều xứng đáng sở hữu những thiết bị công nghệ tốt nhất.</p>
                    <p class="text-muted">Với đội ngũ tư vấn viên giàu kinh nghiệm và hệ thống AI Chatbot thông minh, chúng tôi cam kết hỗ trợ bạn 24/7 để tìm được chiếc laptop phù hợp nhất.</p>
                    
                    <div class="row g-3 mt-3">
                        <div class="col-6">
                            <div class="text-center p-3" style="background: var(--gray-100); border-radius: var(--radius);">
                                <h3 class="fw-bold text-primary mb-0">500+</h3>
                                <small class="text-muted">Sản phẩm</small>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="text-center p-3" style="background: var(--gray-100); border-radius: var(--radius);">
                                <h3 class="fw-bold text-primary mb-0">10K+</h3>
                                <small class="text-muted">Khách hàng</small>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="text-center p-3" style="background: var(--gray-100); border-radius: var(--radius);">
                                <h3 class="fw-bold text-primary mb-0">99%</h3>
                                <small class="text-muted">Hài lòng</small>
                            </div>
                        </div>
                        <div class="col-6">
                            <div class="text-center p-3" style="background: var(--gray-100); border-radius: var(--radius);">
                                <h3 class="fw-bold text-primary mb-0">24/7</h3>
                                <small class="text-muted">Hỗ trợ</small>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 text-center">
                    <div style="background: var(--gradient-primary); border-radius: var(--radius-lg); padding: 4rem 2rem; color: white;">
                        <i class="bi bi-laptop" style="font-size: 6rem; opacity: 0.8;"></i>
                        <h4 class="mt-3 fw-bold">Công Nghệ Cho Mọi Người</h4>
                        <p class="opacity-75">Laptop chính hãng - Giá tốt nhất</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ĐỘI NGŨ -->
    <section class="section-padding" style="background: white;">
        <div class="container">
            <h2 class="section-title text-center w-100 d-block">Giá Trị Cốt Lõi</h2>
            <div class="row g-4 mt-2 justify-content-center">
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon" style="background: linear-gradient(135deg, #667eea, #764ba2);">
                            <i class="bi bi-gem"></i>
                        </div>
                        <h5 class="fw-bold mt-3">Chất Lượng</h5>
                        <p class="text-muted mb-0">100% sản phẩm chính hãng, có tem bảo hành từ nhà sản xuất.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon" style="background: linear-gradient(135deg, #00b894, #00cec9);">
                            <i class="bi bi-hand-thumbs-up"></i>
                        </div>
                        <h5 class="fw-bold mt-3">Uy Tín</h5>
                        <p class="text-muted mb-0">Hàng nghìn khách hàng tin tưởng và quay lại mua hàng.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card">
                        <div class="feature-icon" style="background: linear-gradient(135deg, #e84393, #fd79a8);">
                            <i class="bi bi-lightning-charge"></i>
                        </div>
                        <h5 class="fw-bold mt-3">Tốc Độ</h5>
                        <p class="text-muted mb-0">Giao hàng nhanh trong 24h nội thành, 2-3 ngày toàn quốc.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
