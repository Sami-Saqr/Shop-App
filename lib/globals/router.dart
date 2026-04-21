import 'package:go_router/go_router.dart';
import 'package:shop_app/pages/home_page.dart';
import 'package:shop_app/pages/trending_products.dart';
import 'package:shop_app/pages/trending_products_details.dart';
import 'package:shop_app/pages/cart_page.dart';
import 'package:shop_app/pages/checkout.dart';
import 'package:shop_app/pages/active_order.dart';
import 'package:shop_app/pages/completed_order.dart';
import 'package:shop_app/pages/search.dart';
import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
final GoRouter appRouter = GoRouter(
  initialLocation: '/home-page',
  routes: [
    GoRoute(path: '/home-page', builder: (context, state) => const HomePage()),
    GoRoute(
      path: '/trending-products',
      builder: (context, state) => const TrendingProducts(),
    ),
    GoRoute(
      path: '/trending-products-details',
      builder: (context, state) => const TrendingProductsDetails(),
    ),
    GoRoute(path: '/cart-page', builder: (context, state) => const CartPage()),
    GoRoute(path: '/checkout', builder: (context, state) => const Checkout()),
    GoRoute(
      path: '/active-order',
      builder: (context, state) => const ActiveOrder(),
    ),
    GoRoute(
      path: '/completed-order',
      builder: (context, state) => const CompletedOrder(),
    ),
    GoRoute(path: '/search', builder: (context, state) => const Search()),
  ],
);
