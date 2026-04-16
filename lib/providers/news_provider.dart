import 'package:flutter/material.dart';
import '../models/news_model.dart';

class NewsProvider with ChangeNotifier {
  // Dữ liệu tin tức Việt Nam thực tế
  final List<News> _vietnamNews = [
    News(
      id: 1,
      title: "Bóng đá Việt Nam thu hút tài trợ lớn",
      description: "Nhiều doanh nghiệp ký hợp đồng tài trợ dài hạn cho các giải đấu.",
      content: "Sự phát triển của bóng đá Việt Nam đang thu hút sự quan tâm từ các nhà tài trợ. Điều này giúp cải thiện cơ sở vật chất và nâng cao chất lượng giải đấu.",
      imageUrl: "https://picsum.photos/id/90/400/250",
      date: "15/04/2026",
    ),
    News(
      id: 2,
      title: "Thời tiết miền Bắc chuyển mưa dông",
      description: "Nhiệt độ giảm mạnh sau nhiều ngày nắng nóng kéo dài.",
      content: "Trung tâm dự báo khí tượng cho biết không khí lạnh đang tràn về. Người dân cần chú ý mang theo áo mưa và đề phòng sấm sét khi di chuyển.",
      imageUrl: "https://picsum.photos/id/80/400/250",
      date: "16/04/2026",

    ),
    News(
      id: 3,
      title: "Công nghệ AI hỗ trợ giáo dục tại Việt Nam",
      description: "Các trường học bắt đầu ứng dụng AI vào giảng dạy và quản lý.",
      content: "Nhiều nền tảng học tập thông minh giúp cá nhân hóa việc học cho học sinh. Giáo viên có thể theo dõi tiến độ và đánh giá năng lực học sinh chính xác hơn.",
      imageUrl: "https://picsum.photos/id/70/400/250",
      date: "13/04/2026",

    ),
    News(
      id: 4,
      title: "Giá xăng dầu giảm nhẹ từ kỳ điều hành mới",
      description: "Người dân được hưởng lợi khi giá nhiên liệu hạ nhiệt.",
      content: "Liên Bộ Công Thương - Tài chính quyết định điều chỉnh giảm giá xăng dầu. Mức giảm dao động từ 300–500 đồng/lít tùy loại. Đây là tín hiệu tích cực giúp giảm áp lực chi phí vận tải.",
      imageUrl: "https://picsum.photos/id/60/400/250",
      date: "14/04/2026",

    ),
    News(
      id: 5,
      title: "Sinh viên Hà Nội khởi nghiệp công nghệ",
      description: "Nhiều dự án startup trẻ thu hút vốn đầu tư hàng tỷ đồng.",
      content: "Các nhóm sinh viên đang phát triển ứng dụng trong lĩnh vực AI, giáo dục và thương mại điện tử. Một số dự án đã gọi vốn thành công từ các quỹ đầu tư trong và ngoài nước.",
      imageUrl: "https://picsum.photos/id/50/400/250",
      date: "15/04/2026",

    ),
    News(
      id: 6,
      title: "Thị trường chứng khoán Việt Nam khởi sắc",
      description: "VN-Index tăng mạnh nhờ nhóm cổ phiếu ngân hàng và bất động sản.",
      content: "Phiên giao dịch hôm nay ghi nhận sự bứt phá của nhiều mã cổ phiếu lớn. Thanh khoản thị trường cải thiện rõ rệt khi dòng tiền quay trở lại. Các chuyên gia nhận định xu hướng tích cực có thể tiếp diễn trong ngắn hạn.",
      imageUrl: "https://picsum.photos/id/40/400/250",
      date: "16/04/2026",

    ),
    News(
      id: 7,
      title: "U23 Việt Nam chuẩn bị cho trận ra quân",
      description: "HLV trưởng khẳng định các học trò đã sẵn sàng cho mục tiêu tiến sâu vào vòng trong.",
      content: "Chiều qua, đội tuyển U23 Việt Nam đã có buổi tập chiến thuật quan trọng. Tình hình lực lượng được đảm bảo khi không có ca chấn thương nào nghiêm trọng. Người hâm mộ đang kỳ vọng vào một kết quả có lợi trong trận mở màn tối mai.",
      imageUrl: "https://picsum.photos/id/30/400/250",
      date: "16/04/2026",

    ),
    News(
      id: 8,
      title: "Khai mạc lễ hội cà phê tại Đắk Lắk",
      description: "Hàng ngàn du khách đổ về tham gia không gian thưởng thức cà phê miễn phí.",
      content: "Lễ hội năm nay quy tụ hơn 100 gian hàng của các doanh nghiệp xuất khẩu cà phê hàng đầu. Ngoài việc thưởng thức, du khách còn được tìm hiểu về quy trình trồng trọt và chế biến hạt cà phê chuẩn xuất khẩu của nông dân vùng Tây Nguyên.",
      imageUrl: "https://picsum.photos/id/20/400/250",
      date: "14/04/2026",

    ),
    News(
      id: 9,
      title: "Du lịch Việt Nam bùng nổ dịp nghỉ lễ",
      description: "Các điểm đến như Đà Lạt, Phú Quốc, Hà Giang ghi nhận lượng khách đặt phòng tăng 200%.",
      content: "Theo Tổng cục Du lịch, kỳ nghỉ lễ sắp tới sẽ là đợt cao điểm của ngành du lịch nội địa. Các hãng hàng không đã tăng cường thêm nhiều chuyến bay đêm để phục vụ nhu cầu đi lại của nhân dân. Giá vé máy bay cũng theo đó tăng nhẹ so với ngày thường.",
      imageUrl: "https://picsum.photos/id/10/400/250",
      date: "15/04/2026",

    ),
    News(
      id: 10,
      title: "Giá vàng SJC hôm nay biến động mạnh",
      description: "Giá vàng miếng SJC bất ngờ quay đầu giảm sau chuỗi ngày tăng nóng liên tiếp.",
      content: "Sáng 16/04, giá vàng miếng SJC được các doanh nghiệp niêm yết quanh mức 82-84 triệu đồng/lượng. Thị trường vàng thế giới cũng đang có những điều chỉnh quan trọng trước các báo cáo kinh tế Mỹ. Chuyên gia khuyên người dân nên thận trọng khi giao dịch lúc này.",
      imageUrl: "https://picsum.photos/id/1/400/250",
      date: "16/04/2026",

    ),

  ];

  List<News> _items = [];
  bool _isLoading = false;

  List<News> get items => _items;
  List<News> get favoriteItems => _vietnamNews.where((n) => n.isFavorite).toList();
  bool get isLoading => _isLoading;

  // Hàm này mô phỏng việc gọi API để app vẫn có vòng xoay CircularProgressIndicator
  Future<void> fetchNews() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800)); // Giả lập độ trễ mạng
    _items = List.from(_vietnamNews);

    _isLoading = false;
    notifyListeners();
  }

  void searchNews(String query) {
    if (query.isEmpty) {
      _items = List.from(_vietnamNews);
    } else {
      _items = _vietnamNews
          .where((n) => n.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(int id) {
    final index = _vietnamNews.indexWhere((n) => n.id == id);
    if (index != -1) {
      _vietnamNews[index].isFavorite = !_vietnamNews[index].isFavorite;
      notifyListeners();
    }
  }
}