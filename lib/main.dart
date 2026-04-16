import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import các Providers
import 'providers/news_provider.dart';
import 'providers/settings_provider.dart';

// Import các Screen
import 'screens/welcome_screen.dart';

void main() {
  runApp(
    // Sử dụng MultiProvider để quản lý nhiều trạng thái cùng lúc
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NewsProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Lấy trạng thái cài đặt từ SettingsProvider
    final settings = Provider.of<SettingsProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App Hậu - 20223439',

      // --- CẤU HÌNH THEME (GIAO DIỆN) ---
      // Nếu isDarkMode là true thì dùng theme tối, ngược lại dùng theme sáng
      themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // Giao diện sáng (Light Mode)
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),

      // Giao diện tối (Dark Mode)
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        primarySwatch: Colors.blue,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[900],
          centerTitle: true,
        ),
      ),

      // Màn hình khởi đầu ứng dụng
      home: WelcomeScreen(),
    );
  }
}