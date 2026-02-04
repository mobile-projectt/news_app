import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:newsapp/models/news_article.dart';
import 'package:newsapp/utils/app_colors.dart';
class NewsDetailView extends StatelessWidget {
  // 1. Ambil data artikel dari arguments
  // Get.arguments = data yang dikirim saat navigasi
  // "as NewsArticle" = cast ke tipe NewsArticle
  final NewsArticle article = Get.arguments as NewsArticle;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 2. AppBar dengan tombol back otomatis
      appBar: AppBar(
        title: Text('Detail Berita'),
        // leading: Back button (otomatis muncul)
      ),
      
      // 3. Body sederhana dulu
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ========== GAMBAR ==========
            if (article.urlToImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  article.urlToImage!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  
                  // Loading indicator
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      height: 200,
                      color: AppColors.divider,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  },
                  
                  // Error handling
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      color: AppColors.divider,
                      child: Icon(
                        Icons.broken_image,
                        size: 50,
                        color: AppColors.textHint,
                      ),
                    );
                  },
                ),
              ),
            
            SizedBox(height: 16),
            
            // ========== JUDUL ==========
            if (article.title != null)
              Text(
                article.title!,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  height: 1.3,
                ),
              ),
            
            SizedBox(height: 16),
            
            // ========== SUMBER & TANGGAL ==========
            Row(
              children: [
                if (article.source?.name != null) ...[
                  Icon(Icons.source, size: 16, color: AppColors.textSecondary),
                  SizedBox(width: 4),
                  Text(
                    article.source!.name!,
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(width: 16),
                ],
                if (article.publishedAt != null) ...[
                  Icon(Icons.access_time, size: 16, color: AppColors.textSecondary),
                  SizedBox(width: 4),
                  Text(
                    article.publishedAt!.split('T')[0],  // Ambil tanggal saja
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ],
            ),
            
            SizedBox(height: 16),
            Divider(),
            SizedBox(height: 16),
            
            // ========== DESKRIPSI ==========
            if (article.description != null)
              Text(
                article.description!,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  height: 1.5,
                ),
              ),
            
            SizedBox(height: 16),
            
            // ========== KONTEN ==========
            if (article.content != null)
              Text(
                article.content!,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
