# HƯỚNG DẪN GIẢI THÍCH ĐỒ ÁN VỚI GIÁO VIÊN

Tài liệu này ghi chú lại từng bước thực hiện dự án "Website Bán Laptop & Phụ kiện có Chatbot", giúp bạn hiểu rõ logic code để báo cáo và giải đáp thắc mắc của giáo viên hướng dẫn.

---

## BƯỚC 1: XÂY DỰNG CƠ SỞ DỮ LIỆU (DATABASE)

**1. Tại sao lại cần file `Database.sql`?**
* Để ứng dụng có thể lưu trữ thông tin sản phẩm, đơn hàng, khách hàng, chúng ta cần một cơ sở dữ liệu (CSDL). Hệ quản trị CSDL được chọn là **MS SQL Server** (phù hợp nhất với ASP.NET C#).
* File `Database.sql` chứa các lệnh SQL (T-SQL) để tạo bảng tự động. Khi mang đồ án lên trường, bạn chỉ cần mở SQL Server Management Studio (SSMS), chạy file này là sẽ có ngay database đầy đủ để chấm điểm.

**2. Giải thích cấu trúc các bảng chính:**
* Khóa chính (Primary Key - PK) được sử dụng là kiểu `UNIQUEIDENTIFIER` (Guid).
  * *Câu hỏi của thầy:* Tại sao dùng Guid mà không dùng int tự tăng (Identity)?
  * *Câu trả lời:* Guid giúp mã hóa ID an toàn hơn, không bị đoán được số lượng đơn hàng hay khách hàng (ví dụ id=1, 2, 3), và cực kỳ hữu ích khi phải gộp dữ liệu từ nhiều database khác nhau mà không lo trùng lặp ID.

* **Bảng `NhomSanPham` và `ThuongHieu`**: Chứa dữ liệu danh mục (VD: Laptop, Chuột) và hãng (Dell, Asus). Bảng `SanPham` sẽ liên kết khóa ngoại (Foreign Key) tới 2 bảng này để phân loại.
* **Bảng `DonHang` và `ChiTietDonHang`**: 
  * *Câu hỏi của thầy:* Tại sao phải tách làm 2 bảng?
  * *Câu trả lời:* Để đảm bảo chuẩn hóa dữ liệu (Normal Form 1, 2, 3). Một đơn hàng có thể có nhiều sản phẩm. Bảng `DonHang` lưu thông tin chung (tổng tiền, ngày đặt, địa chỉ), còn `ChiTietDonHang` lưu danh sách các mặt hàng trong đơn đó kèm giá tại thời điểm mua.

---

## BƯỚC 2: KẾT NỐI DATABASE VÀO PROJECT

**1. Web.config (Chuỗi kết nối)**
* *Hành động:* Mình đã thêm thẻ `<connectionStrings>` vào file `Web.config`.
* *Giải thích:* Đây là nơi khai báo địa chỉ của Server SQL. Tham số `Data Source=.;Initial Catalog=DoAn_TMDT_Laptop` có nghĩa là kết nối tới SQL Server ở máy hiện tại (dấu chấm `.`) và chọn database tên là `DoAn_TMDT_Laptop`.

**2. Thư mục `Models` và file `DBHelper.cs`**
* *Câu hỏi của thầy:* Code tương tác với SQL Server như thế nào?
* *Câu trả lời:* Dự án sử dụng mô hình ADO.NET cơ bản thay vì Entity Framework để dễ quản lý câu lệnh SQL trực tiếp. Lớp `DBHelper.cs` chứa hàm `GetData()` (chạy `SELECT`) và `ExecuteQuery()` (chạy `INSERT, UPDATE, DELETE`).

---

## BƯỚC 3 & 4: TẠO CLASS MÔ HÌNH VÀ GIAO DIỆN CHÍNH

* Mình tạo các POCO Class (như `SanPham.cs`) đại diện cho các bảng trong CSDL.
* Mình sửa file `Site.Master` để tạo thanh Menu (Navbar) dùng chung cho mọi trang web, giúp code không bị lặp lại.

## BƯỚC 5: TRANG CHỦ (DEFAULT.ASPX)

* *Câu hỏi của thầy:* Dữ liệu hiển thị ra trang chủ bằng cách nào?
* *Câu trả lời:* Ở code-behind `Default.aspx.cs`, em lấy dữ liệu bằng câu lệnh SQL `SELECT TOP 6 * FROM SanPham`, sau đó gán dữ liệu đó vào một vòng lặp `asp:Repeater` ở file HTML. Cú pháp `<%# Eval("TenSP") %>` sẽ tự động bóc tách và in tên sản phẩm ra thẻ HTML.

---

## BƯỚC 6 & 7: GIỎ HÀNG VÀ THANH TOÁN

* **Giỏ Hàng:** Em dùng **Session** của trình duyệt web (cú pháp `Session["Cart"]`) để lưu danh sách các món đồ khách chọn. Session lưu tạm thời ở Server, tốc độ rất nhanh, và khi khách chưa đặt hàng thì chưa cần lưu xuống Database để tránh rác CSDL.
* **Thanh Toán (Checkout):** Khi ấn Đặt hàng, code ở `ThanhToan.aspx.cs` sẽ thực thi 3 lệnh INSERT tuần tự: (1) Lưu Khách hàng, (2) Lưu Đơn hàng tổng, (3) Lưu Chi tiết từng mặt hàng khách đã chọn trong Giỏ Session.

---

## BƯỚC 8: TÍCH HỢP AI CHATBOT BẰNG GEMINI 2.5 FLASH

* *Hành động:* Tạo WebService `ChatService.asmx` và thêm Widget Chatbot vào thẻ `<body>` của file `Site.Master`.
* *Câu hỏi của thầy:* Chatbot của em hoạt động như thế nào? Em dùng mô hình gì?
* *Câu trả lời:* 
  1. Em sử dụng **API Gemini 2.5 Flash** của Google (mô hình AI tiên tiến nhất hiện tại dành cho phản hồi siêu tốc).
  2. Ở phía Frontend (`Site.Master`), em vẽ một giao diện Chatbot bằng HTML/CSS và dùng JavaScript (AJAX) để gửi tin nhắn ngầm (không cần tải lại trang).
  3. Tin nhắn được gửi vào Backend là file `ChatService.asmx`. Tại đây, em dùng `HttpClient` tạo một request HTTPS, đính kèm `GeminiApiKey` (nằm trong Web.config), và cấu hình lời nhắc ẩn (Prompt) cho bot. Cuối cùng, bóc tách chuỗi JSON trả về và hiển thị ra màn hình cho khách hàng.

---

## BƯỚC 9: NÂNG CẤP TOÀN BỘ GIAO DIỆN (UI/UX OVERHAUL)

Sau khi hoàn thành chức năng cơ bản, em tiến hành nâng cấp toàn bộ giao diện người dùng (UI) và trải nghiệm người dùng (UX) để đạt chuẩn thương mại điện tử hiện đại.

### 9.1. Thiết kế lại hệ thống CSS — File `Content/Site.css`

**Trước đó:** File CSS chỉ có 22 dòng mặc định. Input bị giới hạn `max-width: 280px` gây vỡ form.

**Sau khi sửa:** Viết lại toàn bộ ~400 dòng CSS theo phương pháp **Design System**.

* *Câu hỏi của thầy:* Design System là gì?
* *Câu trả lời:* Là cách tổ chức CSS chuyên nghiệp. Em khai báo tất cả màu sắc, bo góc, hiệu ứng vào **CSS Custom Properties** (biến CSS) ở `:root`, sau đó toàn bộ trang web chỉ cần gọi `var(--primary)`, `var(--shadow-md)` thay vì viết giá trị cứng. Khi muốn đổi màu chủ đạo, chỉ cần sửa 1 dòng duy nhất.

**Các kỹ thuật CSS quan trọng em sử dụng:**

| Kỹ thuật | Giải thích | Ví dụ |
|----------|-----------|-------|
| **CSS Variables** | Biến CSS tái sử dụng | `--primary: #1a73e8;` rồi dùng `var(--primary)` |
| **Linear Gradient** | Chuyển màu mượt mà | `linear-gradient(135deg, #1a73e8, #6c5ce7)` |
| **Box Shadow** | Bóng đổ cho card, nút | `0 4px 16px rgba(0,0,0,0.12)` |
| **CSS Transition** | Hiệu ứng chuyển đổi khi hover | `transition: all 0.3s cubic-bezier(...)` |
| **Keyframe Animation** | Hiệu ứng xuất hiện, lơ lửng | `@keyframes fadeInUp`, `@keyframes float` |
| **Google Fonts** | Font chữ chuyên nghiệp | Font Inter từ Google Fonts |

* *Câu hỏi của thầy:* Tại sao dùng `cubic-bezier` trong transition?
* *Câu trả lời:* `cubic-bezier(0.4, 0, 0.2, 1)` là đường cong gia tốc theo chuẩn **Material Design** của Google, tạo cảm giác chuyển động tự nhiên hơn so với `ease` mặc định.

---

### 9.2. Nâng cấp Layout chung — File `Site.Master`

**Site.Master** là file Master Page — "khung" dùng chung cho tất cả trang.

**a) Thanh điều hướng (Navbar):**
* Thay `bg-primary` bằng **gradient** (xanh dương sang tím).
* Thêm **Search Bar** với hiệu ứng mở rộng khi focus.
* Thêm Bootstrap Icons (`bi-cart3`, `bi-person-circle`).
* Thêm `sticky-top` để Navbar dính trên đầu khi cuộn.
* Badge đỏ trên icon giỏ hàng hiển thị số lượng SP.

* *Câu hỏi:* `sticky-top` khác `fixed-top` thế nào?
* *Trả lời:* `fixed-top` luôn cố định và đè nội dung. `sticky-top` chỉ dính khi cuộn qua vị trí ban đầu, tự nhiên hơn.

**b) Footer:** Thay 1 dòng text mặc định bằng Footer 3 cột: Giới thiệu + Link nhanh + Liên hệ + Icon mạng xã hội. Dùng `margin-top: auto` (Flexbox) để footer luôn dính đáy trang.

**c) Sửa Bootstrap JS:** Đổi sang `bootstrap.bundle.js` — bản bundle có Popper.js, cần cho dropdown/tooltip.

---

### 9.3. Trang Chủ — File `Default.aspx`

Trang chủ có 4 section rõ ràng:

**a) Hero Banner:** Gradient tối (`#0f0c29 -> #302b63`), tạo cảm giác cao cấp. Dùng CSS pseudo-elements `::before`/`::after` tạo hình tròn mờ — hiệu ứng Glassmorphism. Badge khuyến mãi + animation `fadeInUp`.

**b) Thanh Danh Mục:** 4 category cards (Gaming, Văn Phòng, Phụ Kiện, Khuyến Mãi) với icon gradient, hover nổi lên 8px.

**c) Product Cards:** Badge "HOT", ảnh zoom khi hover, giá gốc gạch ngang + giá KM đỏ, nút gradient.

* *Câu hỏi:* Hình ảnh sản phẩm lấy từ đâu?
* *Trả lời:* Ảnh mặc định từ **Unsplash** (miễn phí bản quyền). Khi DB có trường `HinhAnhDaiDien`, hệ thống ưu tiên ảnh từ DB.

**d) "Tại sao chọn TechLaptop?":** 3 Feature Cards (Giao hàng miễn phí, Bảo hành 12 tháng, Hỗ trợ 24/7) tạo tin tưởng cho khách.

---

### 9.4. Trang Giỏ Hàng — File `GioHang.aspx`

**a) Empty State:** Dùng `asp:Panel ID="pnEmpty"` hiển thị khi giỏ rỗng — icon lơ lửng (animation float) + nút "Khám Phá SP".

* *Câu hỏi:* Tại sao dùng `asp:Panel` thay vì `div`?
* *Trả lời:* `asp:Panel` cho phép điều khiển `Visible = true/false` từ C# code-behind (server-side).

**b) Bảng SP:** Header gradient, thêm cột ảnh thu nhỏ, badge số lượng, nút Xóa hình tròn.

---

### 9.5. Trang Thanh Toán — File `ThanhToan.aspx`

**a) Step Indicators:** 3 bước `Giỏ hàng -> Thanh toán -> Hoàn tất`. Đây là UX Pattern phổ biến trong e-commerce giúp giảm tỷ lệ bỏ giỏ hàng.

**b) Form:** Card trắng bo góc, label có icon Bootstrap, input kích thước lớn, dropdown có emoji.

**c) Order Summary Card:** Header gradient, viền xanh nổi bật, sản phẩm phân cách bằng đường nét đứt.

---

### 9.6. Trang Quản Trị — File `Admin.aspx`

**a) 4 Stat Cards:** Gradient riêng biệt (tím, xanh lá, cam, hồng), icon lớn nửa trong suốt, hover nổi lên. Thêm card Doanh Thu.

**b) Bảng đơn hàng:** Header tối, badge trạng thái dạng pill với emoji (Chờ duyệt, Đang giao, Hoàn thành).

---

### 9.7. Thêm dữ liệu mẫu — File `Database.sql`

Thêm 3 sản phẩm laptop (Dell Inspiron, Asus Vivobook OLED, Asus TUF Gaming) — tổng **6 SP** để trang chủ hiển thị đầy đủ 2 hàng x 3 cột (SQL `SELECT TOP 6`).

---

### 9.8. Trang Giới Thiệu — File `About.aspx`

**Trước đó:** Nội dung mặc định "Your application description page" từ template Visual Studio.

**Sau khi sửa:**
* Hero section nhỏ với gradient giống trang chủ (nhất quán UI).
* Phần "Câu chuyện của chúng tôi" với 4 stat boxes (500+ SP, 10K+ Khách, 99% Hài lòng, 24/7 Hỗ trợ).
* Card gradient lớn với icon laptop — tạo ấn tượng thị giác.
* Phần "Giá Trị Cốt Lõi" — 3 feature cards (Chất lượng, Uy tín, Tốc độ).

### 9.9. Trang Liên Hệ — File `Contact.aspx`

**Trước đó:** Nội dung mặc định "One Microsoft Way, Redmond" từ template.

**Sau khi sửa:**
* Thông tin liên hệ với icon gradient (Địa chỉ, Hotline, Email).
* Icon mạng xã hội (Facebook, YouTube, TikTok, Instagram).
* Form liên hệ chuyên nghiệp trong checkout-card (Họ tên, Email, Chủ đề, Nội dung).

---

### TÓM TẮT CÔNG NGHỆ SỬ DỤNG

| Công nghệ | Vai trò |
|-----------|---------|
| **HTML5** | Cấu trúc trang web |
| **CSS3** | Thiết kế giao diện (gradient, animation, flexbox) |
| **Bootstrap 5** | Framework CSS responsive, grid 12 cột |
| **Bootstrap Icons** | Thư viện icon vector miễn phí |
| **Google Fonts (Inter)** | Font chữ hiện đại |
| **ASP.NET Web Forms** | Backend (Master Page, Repeater, Session) |
| **ADO.NET** | Kết nối và truy vấn SQL Server |
| **AJAX (jQuery)** | Gửi/nhận dữ liệu chatbot không tải lại trang |
