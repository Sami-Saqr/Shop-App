import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:shop_app/components/category_item.dart';

@NowaGenerated()
class CategoryList extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const CategoryList({super.key, this.activeCategory});

  final String? activeCategory;

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'title': 'Beauty',
        'image':
            'https://images.unsplash.com/photo-1596462502278-27bfdc4033c8?w=200',
      },
      {
        'title': 'Fashion',
        'image':
            'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=200',
      },
      {
        'title': 'Kids',
        'image':
            'https://images.unsplash.com/photo-1514090458221-65bb69cf63e6?w=200',
      },
      {
        'title': 'Mens',
        'image':
            'https://images.unsplash.com/photo-1488161628813-244a2ce075ad?w=200',
      },
      {
        'title': 'Womens',
        'image':
            'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=200',
      },
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'All Featured',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: categories.length,
            itemBuilder: (context, index) => CategoryItem(
              title: categories[index]['title']!,
              imageUrl: categories[index]['image']!,
              isActive: categories[index]['title'] == activeCategory,
            ),
          ),
        ),
      ],
    );
  }
}
