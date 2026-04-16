import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import các Provider và Screen cần thiết
import '../providers/news_provider.dart';
import 'detail_screen.dart';
import 'favorite_screen.dart';
import 'welcome_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Tự động tải dữ liệu khi vừa vào màn hình
    Future.delayed(Duration.zero, () {
      Provider.of<NewsProvider>(context, listen: false).fetchNews();
    });
  }

  @override
  Widget build(BuildContext context) {
    final newsProv = Provider.of<NewsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tin Tức Mới"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FavoriteScreen()),
            ),
          )
        ],
      ),

      // --- MENU BÊN TRÁI (DRAWER) ---
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text(
                "Hồ Sỹ Hậu",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text("MSSV: 20223439"),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Text("H", style: TextStyle(fontSize: 24, color: Colors.blue)),
              ),
              decoration: const BoxDecoration(color: Colors.blueAccent),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.blue),
              title: const Text("Trang chủ tin tức"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.red),
              title: const Text("Tin yêu thích"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => FavoriteScreen()));
              },
            ),

            // Kết nối trang Cài đặt hệ thống
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.grey),
              title: const Text("Cài đặt hệ thống"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
              },
            ),

            const Divider(),

            // Nút quay lại màn hình Welcome
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.orange),
              title: const Text("Quay về màn hình chào"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => WelcomeScreen()),
                );
              },
            ),

            const Spacer(),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Phiên bản 1.0.1", style: TextStyle(color: Colors.grey, fontSize: 12)),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // THANH TÌM KIẾM
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm kiếm tiêu đề tin tức...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => newsProv.searchNews(value),
            ),
          ),

          // DANH SÁCH TIN TỨC VIỆT NAM
          Expanded(
            child: newsProv.isLoading
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
              onRefresh: () => newsProv.fetchNews(),
              child: ListView.builder(
                itemCount: newsProv.items.length,
                itemBuilder: (ctx, i) {
                  final item = newsProv.items[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    elevation: 2,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          item.imageUrl,
                          width: 90,
                          height: 70,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(width: 90, color: Colors.grey[300], child: const Icon(Icons.image_not_supported)),
                        ),
                      ),
                      title: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      // Đã sửa lỗi: dùng .description thay vì .body
                      subtitle: Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DetailScreen(news: item)),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}