import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_app/components/cart_item_card.dart';

@NowaGenerated()
class CartPage extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const CartPage({super.key});

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.w500 : FontWeight.w400,
            color: const Color(0xFF676767),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Cart',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Shopping List',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const CartItemCard(
                      title: 'Women\'s Casual Wear',
                      imageUrl:
                          'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=400',
                      price: '34.00',
                      oldPrice: '64.00',
                      rating: 4.8,
                      quantity: 1,
                    ),
                    const CartItemCard(
                      title: 'Men\'s Jacket',
                      imageUrl:
                          'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=400',
                      price: '45.00',
                      oldPrice: '67.00',
                      rating: 4.7,
                      quantity: 1,
                    ),
                    const SizedBox(height: 24),
                    const Divider(color: Color(0xFFE5E5E5)),
                    const SizedBox(height: 16),
                    _buildSummaryRow('Subtotal', '\$ 79.00', isBold: true),
                    const SizedBox(height: 12),
                    _buildSummaryRow('Tax and Fees', '\$ 3.00', isBold: true),
                    const SizedBox(height: 12),
                    _buildSummaryRow('Delivery Fee', '\$ 2.00', isBold: true),
                    const SizedBox(height: 16),
                    const Divider(color: Color(0xFFE5E5E5)),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Order Total',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        const Text(
                          '\$ 84.00',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFF83758),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => context.push('/checkout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF83758),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Checkout',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
