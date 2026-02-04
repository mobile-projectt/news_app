import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:newsapp/app/modules/home/bindings/app_binding.dart';
import 'package:newsapp/app/routes/app_pages.dart';
import 'package:newsapp/utils/app_colors.dart';
import 'package:get/get.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  runApp(
    GetMaterialApp(
      title: "News App",
      debugShowCheckedModeBanner: false,
      // Mengatur Tema Aplikasi secara Global
      theme: ThemeData(
        // Mengatur warna utama aplikasi
        primarySwatch: Colors.blue,
        primaryColor: AppColors.primary, // Pakai warna dari app_colors.dart
        
        // Default warna background Scaffold (halaman)
        scaffoldBackgroundColor: AppColors.background,

        // Tema default untuk semua AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary, // Background Biru
          foregroundColor: Colors.white, // Teks/Icon Putih
          elevation: 0, // Tidak ada bayangan (Flat)
        ),

        // Tema default untuk ElevatedButton
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      initialBinding: AppBinding(),

    ),
  );
}