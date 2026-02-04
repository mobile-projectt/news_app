import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:newsapp/app/modules/home/controllers/news_controller.dart';
import 'package:newsapp/app/routes/app_pages.dart';
import 'package:newsapp/utils/app_colors.dart';
import 'package:newsapp/widgets/news_card.dart';
import 'package:newsapp/widgets/category_chip.dart';
import 'package:newsapp/widgets/loading_shimmer.dart';


class HomeView extends GetView<NewsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('News App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () => _showSearchDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Categories
          Container(
            height: 60,
            color: Colors.white,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                final category = controller.categories[index];
                return Obx(
                  () => CategoryChip(
                    label: category.capitalize ?? category,
                    isSelected: controller.selectedCategory == category,
                    onTap: () => controller.selectCategory(category),
                  ),
                );
              },
            ),
          ),


          // News List
          Expanded(
            child: Obx(() {
              if (controller.isLoading) {
                return LoadingShimmer();
              }


              if (controller.error.isNotEmpty) {
                return _buildErrorWidget();
              }


              if (controller.articles.isEmpty) {
                return _buildEmptyWidget();
              }


              return RefreshIndicator(
                onRefresh: controller.refreshNews,
                child: ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: controller.articles.length,
                  itemBuilder: (context, index) {
                    final article = controller.articles[index];
                    return NewsCard(
                      article: article,
                      onTap:
                          () => Get.toNamed(
                            Routes.NEWS_DETAIL,
                            arguments: article,
                          ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }


  Widget _buildErrorWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: AppColors.error),
          SizedBox(height: 16),
          Text(
            'Something went wrong',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Please check your internet connection',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: controller.refreshNews,
            child: Text('Retry'),
          ),
        ],
      ),
    );
  }


  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.newspaper, size: 64, color: AppColors.textHint),
          SizedBox(height: 16),
          Text(
            'No news available',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Please try again later',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }


  void _showSearchDialog(BuildContext context) {
    final TextEditingController searchController = TextEditingController();


    // 1. Menggunakan BottomSheet agar tampilan modal muncul dari bawah
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, // Ukuran menyesuaikan konten
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 2. Judul Modal
            Text(
              'Search News',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),


            // 3. Input Field Pencarian
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Enter keyword...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              autofocus: true, // Keyboard langsung muncul
              onSubmitted: (value) {
                if (value.isNotEmpty) {
                  controller.searchNews(value);
                  Get.back(); // Tutup modal
                }
              },
            ),
            SizedBox(height: 20),


            // 4. Tombol Search Full Width
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (searchController.text.isNotEmpty) {
                    controller.searchNews(searchController.text);
                    Get.back();
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text('Search'),
              ),
            ),
            SizedBox(height: 10), // Safe area margin
          ],
        ),
      ),
    );
  }
}
