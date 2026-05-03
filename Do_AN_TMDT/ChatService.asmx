<%@ WebService Language="C#" Class="Do_AN_TMDT.ChatService" %>
using System;
using System.Web.Services;

namespace Do_AN_TMDT
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [System.Web.Script.Services.ScriptService] 
    public class ChatService : System.Web.Services.WebService
    {
        [WebMethod]
        [System.Web.Script.Services.ScriptMethod(ResponseFormat = System.Web.Script.Services.ResponseFormat.Json)]
        public string SendMessage(string message)
        {
            try
            {
                return GetOfflineBotResponse(message);
            }
            catch (Exception ex)
            {
                return "Lỗi AI: " + ex.Message;
            }
        }

        private string GetOfflineBotResponse(string input)
        {
            if (string.IsNullOrEmpty(input)) return "Dạ bạn cần hỏi gì ạ?";
            
            input = input.ToLower();
            
            if (input.Contains("chào") || input.Contains("hello") || input.Contains("hi"))
                return "Dạ TechLaptop xin chào bạn! Mình là trợ lý ảo, mình có thể giúp gì cho bạn hôm nay ạ?";
                
            if (input.Contains("giá") || input.Contains("bao nhiêu"))
                return "Dạ bên mình có rất nhiều mẫu laptop từ 20 triệu đến hơn 70 triệu. Bạn đang tìm laptop văn phòng hay laptop gaming để mình báo giá tốt nhất ạ?";
                
            if (input.Contains("gaming") || input.Contains("chơi game") || input.Contains("game"))
                return "Dạ với nhu cầu chơi game, bên mình đang có các mẫu cực HOT như ASUS ROG Strix, Acer Predator Helios và Alienware m18 R2. Bạn nhấn vào mục 'Laptop Gaming' để xem nhé!";
                
            if (input.Contains("văn phòng") || input.Contains("macbook") || input.Contains("nhẹ") || input.Contains("văn"))
                return "Dạ với nhu cầu văn phòng mỏng nhẹ, bạn tham khảo MacBook Air M3, Dell XPS 13 Plus hoặc Lenovo ThinkPad X1 Carbon nhé. Pin trâu và thiết kế siêu sang luôn ạ!";
                
            if (input.Contains("phụ kiện") || input.Contains("chuột") || input.Contains("phím") || input.Contains("tai nghe") || input.Contains("balo"))
                return "Dạ TechLaptop có đầy đủ chuột Logitech, phím cơ Keychron, tai nghe Sony chống ồn cao cấp và Balo Tucano. Bạn có thể xem ngay ở danh sách sản phẩm bên dưới ạ.";
                
            if (input.Contains("bảo hành") || input.Contains("đổi trả"))
                return "Dạ toàn bộ sản phẩm tại TechLaptop đều được bảo hành chính hãng 12-24 tháng và hỗ trợ 1 đổi 1 trong 30 ngày đầu tiên nếu có lỗi từ nhà sản xuất ạ.";
                
            if (input.Contains("cảm ơn") || input.Contains("thanks") || input.Contains("ok") || input.Contains("dạ"))
                return "Dạ TechLaptop cảm ơn bạn rất nhiều! Chúc bạn một ngày thật vui vẻ nhé. Cần gì bạn cứ nhắn mình ạ.";
                
            return "Dạ mình chưa hiểu rõ ý bạn lắm. Bạn có thể hỏi cụ thể hơn về Laptop Gaming, Laptop Văn Phòng, Phụ Kiện hoặc chính sách bảo hành không ạ?";
        }
    }
}
