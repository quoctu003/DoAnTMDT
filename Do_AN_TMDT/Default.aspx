<%@ Page Title="Trang Chủ" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Do_AN_TMDT._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* Tối ưu CSS Giao Diện & Hiệu Ứng */
        .hover-lift {
            transition: transform 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275), box-shadow 0.3s ease;
        }
        .hover-lift:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            z-index: 2;
        }
        
        .product-card {
            border: 1px solid #eaeaea;
            border-radius: 16px;
            background: #ffffff;
            transition: all 0.3s ease;
            overflow: hidden;
        }
        .product-card:hover {
            box-shadow: 0 12px 30px rgba(0,0,0,0.08);
            transform: translateY(-5px);
            border-color: #4361ee;
        }
        
        .product-img-wrapper {
            overflow: hidden;
            display: block;
        }
        
        .product-img-hover {
            transition: transform 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        }
        .product-card:hover .product-img-hover {
            transform: scale(1.08);
        }
        
        .category-card {
            border-radius: 16px;
            padding: 1.5rem 1rem;
            text-align: center;
            background: #fff;
            border: 1px solid #f0f0f0;
            height: 100%;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        .category-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; width: 100%; height: 4px;
            background: linear-gradient(90deg, #4361ee, #4cc9f0);
            transform: scaleX(0);
            transition: transform 0.3s ease;
            transform-origin: left;
        }
        .category-card:hover::before {
            transform: scaleX(1);
        }
        .category-card:hover {
            border-color: #d7e3fc;
            box-shadow: 0 8px 20px rgba(67, 97, 238, 0.1);
        }
        
        .btn-cart-hover {
            transition: all 0.4s ease;
            background-size: 200% auto;
        }
        .btn-cart-hover:hover {
            background-image: linear-gradient(to right, #4361ee 0%, #4cc9f0 51%, #4361ee 100%);
            color: white !important;
            border-color: transparent;
            box-shadow: 0 4px 15px rgba(67, 97, 238, 0.4);
        }
        
        .card-title-link {
            color: #2b2d42;
            transition: color 0.2s;
        }
        .card-title-link:hover {
            color: #4361ee;
        }
        
        .trust-item {
            text-align: center;
            padding: 1.2rem;
            border-radius: 16px;
            transition: all 0.3s ease;
            background: #fff;
            border: 1px solid transparent;
        }
        .trust-item:hover {
            background: #f8f9fa;
            border-color: #e9ecef;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .hero-badge {
            display: inline-block;
            padding: 6px 16px;
            background: rgba(255,255,255,0.2);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            color: #fff;
            font-size: 0.9rem;
            margin-bottom: 1rem;
            border: 1px solid rgba(255,255,255,0.3);
        }
    </style>

    <!-- HERO SECTION — Landing Page -->
    <section class="hero-section" style="background: linear-gradient(rgba(15, 23, 42, 0.85), rgba(30, 41, 59, 0.9)), url('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=1600&h=800&fit=crop') center/cover no-repeat; color: white; padding: 6rem 0 8rem 0; position: relative;">
        <div class="container hero-content position-relative" style="z-index: 2;">
            <div class="row align-items-center">
                <div class="col-lg-8">
                    <div class="hero-badge mb-3 d-inline-block px-3 py-1 rounded-pill" style="background: rgba(255,255,255,0.1); border: 1px solid rgba(255,255,255,0.2); backdrop-filter: blur(10px);"><i class="bi bi-stars me-1 text-warning"></i> Cập nhật xu hướng công nghệ mới nhất</div>
                    <h1 class="hero-title fw-bold" style="font-size: 4rem; line-height: 1.15; margin-bottom: 1.5rem; text-shadow: 0 4px 20px rgba(0,0,0,0.5);">Định Hình Phong Cách<br/><span style="background: linear-gradient(90deg, #4facfe 0%, #00f2fe 100%); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">Sống Hiện Đại</span></h1>
                    <p class="hero-desc" style="max-width: 600px; font-size: 1.15rem; color: #e2e8f0; line-height: 1.7; text-shadow: 0 2px 10px rgba(0,0,0,0.5);">Khám phá bộ sưu tập laptop văn phòng, gaming & phụ kiện cao cấp. Hỗ trợ trả góp 0%, ưu đãi độc quyền cho Học sinh Sinh viên.</p>
                    <div class="d-flex gap-3 mt-4 flex-wrap">
                        <a href="#sanpham" class="btn btn-lg rounded-pill px-5 fw-bold shadow-lg" style="background: linear-gradient(90deg, #4361ee 0%, #3f37c9 100%); color: white; border: none; transition: transform 0.3s;" onmouseover="this.style.transform='translateY(-3px)'" onmouseout="this.style.transform='translateY(0)'"><i class="bi bi-bag-heart me-2"></i>Khám Phá Ngay</a>
                        <a href="?cat=tragop#sanpham" class="btn btn-outline-light btn-lg rounded-pill px-4" style="backdrop-filter: blur(5px); transition: transform 0.3s;" onmouseover="this.style.transform='translateY(-3px)'" onmouseout="this.style.transform='translateY(0)'"><i class="bi bi-credit-card me-1"></i> Trả góp 0%</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="scroll-indicator position-absolute w-100 text-center" style="bottom: 30px;">
            <a href="#trust" class="text-white opacity-75 hover-lift d-inline-block" style="font-size: 1.8rem;"><i class="bi bi-chevron-double-down"></i></a>
        </div>
    </section>

    <!-- BANNER RTX NVIDIA -->
    <section style="background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%); padding: 3rem 0; overflow: hidden; border-top: 3px solid #76b900;">
        <div class="container">
            <div class="row align-items-center reveal">
                <div class="col-md-5 text-center mb-4 mb-md-0 position-relative">
                    <a href="?cat=gaming#sanpham" class="d-block hover-lift">
                        <img src="https://images.unsplash.com/photo-1591488320449-011701bb6704?w=500&h=350&fit=crop" 
                             alt="NVIDIA RTX GPU" 
                             class="img-fluid"
                             style="border-radius: 16px; box-shadow: 0 10px 40px rgba(118,185,0,0.4);" />
                    </a>
                </div>
                <div class="col-md-7 text-white ps-md-5">
                    <span style="color: #76b900; font-weight: 800; font-size: 0.9rem; letter-spacing: 2px;"><i class="bi bi-nvidia me-1"></i> NVIDIA® GEFORCE RTX™</span>
                    <h2 class="fw-bold mt-2" style="font-size: 2.2rem; line-height: 1.3;">Laptop Gaming Trang Bị<br/><span style="color: #76b900;">RTX 4050 / 4060</span> Mới Nhất</h2>
                    <p style="color: rgba(255,255,255,0.7); font-size: 1.05rem; margin-top: 1rem; line-height: 1.6;">Ray Tracing, DLSS 3.0, hiệu suất gaming vượt trội. Sẵn sàng chiến mọi tựa game AAA ở cài đặt đồ họa cao nhất.</p>
                    <a href="?cat=gaming#sanpham" class="btn mt-3" style="background: #76b900; color: white; font-weight: 700; border-radius: 50px; padding: 0.7rem 2rem; transition: all 0.3s;">Xem Laptop Gaming <i class="bi bi-arrow-right ms-1"></i></a>
                </div>
            </div>
        </div>
    </section>

    <!-- TRUST BAR — Cam kết -->
    <section id="trust" class="section-padding" style="padding-top: 3rem; padding-bottom: 2rem;">
        <div class="container">
            <div class="trust-bar reveal">
                <div class="row g-4">
                    <div class="col-md-3 col-6">
                        <a href="#" class="text-decoration-none text-dark">
                            <div class="trust-item">
                                <div class="trust-icon mb-2 text-primary" style="font-size: 2rem;"><i class="bi bi-patch-check-fill"></i></div>
                                <h6 class="fw-bold mb-1">Chính hãng 100%</h6>
                                <small class="text-muted">Tem bảo hành nhà SX</small>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-3 col-6">
                        <a href="#" class="text-decoration-none text-dark">
                            <div class="trust-item">
                                <div class="trust-icon mb-2 text-success" style="font-size: 2rem;"><i class="bi bi-truck"></i></div>
                                <h6 class="fw-bold mb-1">Miễn phí giao hàng</h6>
                                <small class="text-muted">Đơn từ 500.000đ</small>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-3 col-6">
                        <a href="#" class="text-decoration-none text-dark">
                            <div class="trust-item">
                                <div class="trust-icon mb-2 text-warning" style="font-size: 2rem;"><i class="bi bi-arrow-repeat"></i></div>
                                <h6 class="fw-bold mb-1">Đổi trả 30 ngày</h6>
                                <small class="text-muted">Miễn phí 1 đổi 1</small>
                            </div>
                        </a>
                    </div>
                    <div class="col-md-3 col-6">
                        <a href="Contact.aspx" class="text-decoration-none text-dark">
                            <div class="trust-item">
                                <div class="trust-icon mb-2 text-info" style="font-size: 2rem;"><i class="bi bi-headset"></i></div>
                                <h6 class="fw-bold mb-1">Hỗ trợ 24/7</h6>
                                <small class="text-muted">Tư vấn viên + AI Bot</small>
                            </div>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- DANH MỤC -->
    <section class="section-padding" style="padding-top: 1rem;">
        <div class="container">
            <h3 class="fw-bold mb-4">Danh Mục Nổi Bật</h3>
            <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-4 stagger-children">
                <div class="col">
                    <a href="?cat=gaming#sanpham" class="text-decoration-none">
                        <div class="category-card shadow-sm border-0 h-100">
                            <div class="icon-circle mb-3 d-inline-flex align-items-center justify-content-center rounded-circle" style="width:65px; height:65px; background:#e0e7ff; color:#4361ee; font-size:1.6rem;"><i class="bi bi-controller"></i></div>
                            <h6 class="fw-bold mb-1 text-dark" style="font-size:1rem;">Laptop Gaming</h6>
                            <small class="text-muted" style="font-size:0.85rem;">Hiệu năng cao</small>
                        </div>
                    </a>
                </div>
                <div class="col">
                    <a href="?cat=vanphong#sanpham" class="text-decoration-none">
                        <div class="category-card shadow-sm border-0 h-100">
                            <div class="icon-circle mb-3 d-inline-flex align-items-center justify-content-center rounded-circle" style="width:65px; height:65px; background:#d1fae5; color:#059669; font-size:1.6rem;"><i class="bi bi-briefcase"></i></div>
                            <h6 class="fw-bold mb-1 text-dark" style="font-size:1rem;">Laptop Văn Phòng</h6>
                            <small class="text-muted" style="font-size:0.85rem;">Mỏng nhẹ, bền bỉ</small>
                        </div>
                    </a>
                </div>
                <div class="col">
                    <a href="?cat=phukien#sanpham" class="text-decoration-none">
                        <div class="category-card shadow-sm border-0 h-100">
                            <div class="icon-circle mb-3 d-inline-flex align-items-center justify-content-center rounded-circle" style="width:65px; height:65px; background:#f3e8ff; color:#9333ea; font-size:1.6rem;"><i class="bi bi-mouse2"></i></div>
                            <h6 class="fw-bold mb-1 text-dark" style="font-size:1rem;">Phụ Kiện</h6>
                            <small class="text-muted" style="font-size:0.85rem;">Chuột, phím, tai nghe</small>
                        </div>
                    </a>
                </div>
                <div class="col">
                    <a href="?cat=hssv#sanpham" class="text-decoration-none">
                        <div class="category-card shadow-sm border-0 h-100" style="position: relative; overflow: hidden;">
                            <div class="position-absolute top-0 end-0 bg-danger text-white px-2 py-1" style="font-size: 0.7rem; font-weight: bold; border-bottom-left-radius: 8px;">HOT</div>
                            <div class="icon-circle mb-3 d-inline-flex align-items-center justify-content-center rounded-circle" style="width:65px; height:65px; background:#fee2e2; color:#dc2626; font-size:1.6rem;"><i class="bi bi-mortarboard-fill"></i></div>
                            <h6 class="fw-bold mb-1 text-dark" style="font-size:1rem;">Giảm giá HSSV</h6>
                            <small class="text-muted" style="font-size:0.85rem;">Trợ giá đến 10%</small>
                        </div>
                    </a>
                </div>
                <div class="col">
                    <a href="?cat=tragop#sanpham" class="text-decoration-none">
                        <div class="category-card shadow-sm border-0 h-100">
                            <div class="icon-circle mb-3 d-inline-flex align-items-center justify-content-center rounded-circle" style="width:65px; height:65px; background:#fef3c7; color:#d97706; font-size:1.6rem;"><i class="bi bi-credit-card-2-front-fill"></i></div>
                            <h6 class="fw-bold mb-1 text-dark" style="font-size:1rem;">Trả Góp 0%</h6>
                            <small class="text-muted" style="font-size:0.85rem;">Duyệt hồ sơ nhanh</small>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </section>

    <!-- SẢN PHẨM NỔI BẬT -->
    <section id="sanpham" class="section-padding bg-light" style="padding: 4rem 0;">
        <div class="container">
            <div class="d-flex justify-content-between align-items-center mb-4 reveal">
                <h2 class="section-title mb-0 fw-bold">
                    <span class="text-danger me-2"><i class="bi bi-fire"></i></span>
                    Sản Phẩm Nổi Bật
                </h2>
                <a href="Default.aspx#sanpham" class="btn btn-outline-primary rounded-pill px-4 fw-bold hover-lift">Xem tất cả <i class="bi bi-arrow-right ms-1"></i></a>
            </div>
            <asp:Label ID="lblError" runat="server" CssClass="text-danger fw-bold mb-3 d-block"></asp:Label>
            
            <div class="row g-4 stagger-children">
                <asp:Repeater ID="rptSanPham" runat="server" OnItemCommand="rptSanPham_ItemCommand">
                    <ItemTemplate>
                        <div class="col-lg-3 col-md-4 col-sm-6">
                            <div class="product-card h-100 d-flex flex-column">
                                <a href='ChiTiet.aspx?id=<%# Eval("ID") %>' class="product-img-wrapper position-relative text-decoration-none">
                                    <span class="position-absolute top-0 start-0 m-2 badge bg-danger rounded-pill z-1 px-2 py-1">HOT</span>
                                    <span class="position-absolute top-0 end-0 m-2 badge bg-warning text-dark rounded-pill z-1 px-2 py-1 fw-bold">-<%# Math.Round((1 - Convert.ToDouble(Eval("GiaKhuyenMai")) / Convert.ToDouble(Eval("GiaGoc"))) * 100) %>%</span>
                                    
                                    <div style="height: 200px; padding: 1rem;" class="d-flex align-items-center justify-content-center bg-white">
                                        <img src='<%# Eval("HinhAnhDaiDien") != DBNull.Value && !string.IsNullOrEmpty(Eval("HinhAnhDaiDien").ToString()) ? Eval("HinhAnhDaiDien") : "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400&h=300&fit=crop" %>' 
                                             alt='<%# Eval("TenSP") %>' 
                                             class="img-fluid product-img-hover" style="max-height: 100%; object-fit: contain;">
                                    </div>
                                </a>
                                
                                <div class="card-body d-flex flex-column p-3 pt-4 border-top">
                                    <a href='ChiTiet.aspx?id=<%# Eval("ID") %>' class="text-decoration-none card-title-link">
                                        <h5 class="card-title fw-bold mb-2 text-truncate" title='<%# Eval("TenSP") %>' style="font-size: 1.05rem;"><%# Eval("TenSP") %></h5>
                                    </a>
                                    
                                    <div class="mb-3 d-flex align-items-center flex-wrap">
                                        <span class="fw-bold text-danger fs-5 me-2"><%# String.Format("{0:0,0}đ", Eval("GiaKhuyenMai")) %></span>
                                        <span class="text-muted text-decoration-line-through small"><%# String.Format("{0:0,0}đ", Eval("GiaGoc")) %></span>
                                    </div>
                                    
                                    <p class="text-muted small mb-3" style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; height: 2.8em;">
                                        <i class="bi bi-cpu me-1"></i><%# Eval("ThongSoKyThuat") %>
                                    </p>
                                    
                                    <div class="mt-auto">
                                        <asp:Button ID="btnThemGio" runat="server" Text="Thêm giỏ hàng" CssClass="btn btn-outline-primary w-100 rounded-pill fw-bold btn-cart-hover" CommandArgument='<%# Eval("ID") %>' />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <!-- TẠI SAO CHỌN TECHLAPTOP -->
    <section class="section-padding" style="padding: 4rem 0;">
        <div class="container">
            <h2 class="section-title text-center w-100 d-block mb-5 reveal fw-bold" style="justify-content:center;">
                <span class="text-warning me-2"><i class="bi bi-award-fill"></i></span>
                Tại Sao Chọn TechLaptop?
            </h2>
            <div class="row g-4 stagger-children">
                <div class="col-md-4">
                    <div class="feature-card text-center p-4 border rounded-4 bg-white hover-lift h-100">
                        <div class="feature-icon d-inline-flex align-items-center justify-content-center rounded-circle mb-3 text-white shadow" style="background: linear-gradient(135deg, #4361ee, #3a0ca3); width: 70px; height: 70px; font-size: 2rem;"><i class="bi bi-shield-check"></i></div>
                        <h5 class="fw-bold mt-2">Bảo Hành Chính Hãng</h5>
                        <p class="text-muted mb-0">Cam kết 12-24 tháng bảo hành tại hãng. Chế độ đổi mới ngay lập tức trong 30 ngày đầu nếu phát sinh lỗi từ nhà sản xuất.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card text-center p-4 border rounded-4 bg-white hover-lift h-100">
                        <div class="feature-icon d-inline-flex align-items-center justify-content-center rounded-circle mb-3 text-white shadow" style="background: linear-gradient(135deg, #059669, #10b981); width: 70px; height: 70px; font-size: 2rem;"><i class="bi bi-rocket-takeoff"></i></div>
                        <h5 class="fw-bold mt-2">Giao Hàng Siêu Tốc</h5>
                        <p class="text-muted mb-0">Hỏa tốc nội thành trong 2 giờ. Chuyển phát nhanh toàn quốc 1-3 ngày. Đặc biệt miễn phí vận chuyển cho đơn hàng từ 500K.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="feature-card text-center p-4 border rounded-4 bg-white hover-lift h-100">
                        <div class="feature-icon d-inline-flex align-items-center justify-content-center rounded-circle mb-3 text-white shadow" style="background: linear-gradient(135deg, #dc2626, #ef4444); width: 70px; height: 70px; font-size: 2rem;"><i class="bi bi-robot"></i></div>
                        <h5 class="fw-bold mt-2">AI Chatbot Tư Vấn 24/7</h5>
                        <p class="text-muted mb-0">Tiên phong tích hợp trợ lý ảo thông minh. Hỗ trợ bạn tìm kiếm và chọn cấu hình phù hợp nhất theo nhu cầu bất cứ lúc nào.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
