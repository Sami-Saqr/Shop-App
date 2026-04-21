import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:shop_app/components/product_card.dart';
import 'package:go_router/go_router.dart';

@NowaGenerated()
class RecommendedSection extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const RecommendedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Text(
            'Recommended',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.65,
            ),
            itemBuilder: (context, index) => ProductCard(
              title: 'Mens Starry',
              description: 'Mens Starry Sky Printed Shirt 100% Cotton Fabric',
              price: '₹399',
              imageUrl:
                  'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=400',
              rating: 4,
              reviews: '1,52,344',
              onTap: () => context.push('/trending-products-details'),
            ),
          ),
        ),
      ],
    );
  }
}
