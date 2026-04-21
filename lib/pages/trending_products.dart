import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:shop_app/components/home_header.dart';
import 'package:shop_app/components/category_list.dart';
import 'package:shop_app/components/product_card.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_app/components/home_bottom_nav_bar.dart';

@NowaGenerated()
class TrendingProducts extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const TrendingProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: null,
      body: SafeArea(
        child: Column(
          children: [
            const HomeHeader(),
            const CategoryList(activeCategory: 'Beauty'),
            Expanded(
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'Products',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Expanded(
                          child: GridView.builder(
                            itemCount: 8,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 16,
                                  crossAxisSpacing: 16,
                                  childAspectRatio: 0.65,
                                ),
                            itemBuilder: (context, index) => ProductCard(
                              title: 'Mens Starry',
                              description:
                                  'Mens Starry Sky Printed Shirt 100% Cotton Fabric',
                              price: '₹399',
                              imageUrl:
                                  'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400',
                              rating: 4,
                              reviews: '1,52,344',
                              showWishlist: true,
                              onTap: () =>
                                  context.push('/trending-products-details'),
                            ),
                          ),
                        ),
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
            const HomeBottomNavBar(selectedIndex: 1),
          ],
        ),
      ),
    );
  }
}
