import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/news_cubit.dart';
import 'services/news_service.dart';
import 'pages/news_page.dart';

void main() {
  runApp(const MyApp());
}

/// The root initialization module of the application pipeline.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Global Sports News Feed Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
        useMaterial3: true,
      ),
      // 🌟 KUNCI UTAMA: Membungkus halaman dengan BlocProvider agar Cubit aktif secara global
      home: BlocProvider(
        // Menginisialisasi NewsCubit dan langsung memicu penarikan data API (loadSportsNews) saat aplikasi pertama kali dimuat
        create: (context) => NewsCubit(NewsService())..loadSportsNews(),
        child: const NewsPage(),
      ),
    );
  }
}