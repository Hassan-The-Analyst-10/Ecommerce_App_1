import 'package:flutter/material.dart';
import '../../common/models/product.dart';
import '../../config/app_text_styles.dart';
import 'widgets/home_banner_slider.dart';
import 'widgets/home_category_list.dart';
import 'widgets/home_product_grid.dart';
import '../../config/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: const Text('ShopX'),
          actions: [
            IconButton(
              icon: const Icon(Icons.grid_view_outlined),
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.allProducts);
              },
            ),
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello 👋', style: AppTextStyles.h2),
              const SizedBox(height: 4),
              const Text('Find the best shoes for you today'),
              const SizedBox(height: 16),

              // Banner slider
              const HomeBannerSlider(),
              const SizedBox(height: 20),

              // Categories
              const HomeCategoryList(),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Popular Shoes', style: AppTextStyles.h2),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.allProducts);
                    },
                    child: const Text('See All'),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Product grid
              HomeProductGrid(products: demoProducts),
            ],
          ),
        ),
      ),
    );
  }
}
