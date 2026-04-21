import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:shop_app/components/home_header.dart';
import 'package:shop_app/components/custom_search_bar.dart';
import 'package:shop_app/components/category_list.dart';
import 'package:shop_app/components/promo_banner.dart';
import 'package:shop_app/components/recommended_section.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_app/components/home_bottom_nav_bar.dart';

@NowaGenerated()
class HomePage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: null,
      body: SafeArea(
        child: Column(
          children: [
            const HomeHeader(),
            Expanded(
              child: Stack(
                children: [
                  const SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomSearchBar(),
                        CategoryList(),
                        PromoBanner(),
                        RecommendedSection(),
                        SizedBox(height: 100),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: FloatingActionButton(
                      onPressed: () => context.push('/cart-page'),
                      backgroundColor: const Color(0xFFF83758),
                      shape: const CircleBorder(),
                      elevation: 4,
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const HomeBottomNavBar(selectedIndex: 0),
          ],
        ),
      ),
    );
  }
}
