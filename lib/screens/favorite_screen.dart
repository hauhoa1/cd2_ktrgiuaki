import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart'; // ✅ đúng

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final favs = Provider.of<NewsProvider>(context).favoriteItems;

    return Scaffold(
      appBar: AppBar(title: const Text("Tin Yêu Thích")),
      body: favs.isEmpty
          ? const Center(child: Text("Bạn chưa có tin tức yêu thích nào."))
          : ListView.builder(
        itemCount: favs.length,
        itemBuilder: (ctx, i) => ListTile(
          leading: const Icon(Icons.article, color: Colors.blue),
          title: Text(favs[i].title, maxLines: 1),

          // 🔥 THÊM ĐOẠN NÀY
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailScreen(news: favs[i]),
              ),
            );
          },

          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () => Provider.of<NewsProvider>(context, listen: false)
                .toggleFavorite(favs[i].id),
          ),
        ),
      ),
    );
  }
}