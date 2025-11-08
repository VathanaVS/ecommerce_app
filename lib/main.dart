import 'package:ecommerce_app/providers/orders_provider.dart';
import 'package:ecommerce_app/screens/orders_screen.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:ecommerce_app/providers/product_provider.dart';
import 'package:device_preview/device_preview.dart';
import 'package:ecommerce_app/screens/cart_screen.dart';
import 'package:ecommerce_app/screens/home_screen.dart';
import 'package:ecommerce_app/screens/product_detail_screen.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/screens/contact_support_screen.dart';
import 'providers/user_provider.dart';
import 'screens/login_screen.dart';
import 'screens/wishlist_screen.dart';

void main() {
  runApp(DevicePreview(enabled: true, builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (ctx) => ProductProvider()),
        ChangeNotifierProvider(create: (ctx) => CartProvider()),
        ChangeNotifierProvider(create: (ctx) => OrdersProvider()), // added
        ChangeNotifierProvider(create: (ctx) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'V-ShopEase',
        routes: {
          HomeScreen.routeName: (ctx) => const HomeScreen(),
          CartScreen.routeName: (ctx) => const CartScreen(),
          OrdersScreen.routeName: (ctx) => const OrdersScreen(),
          ProductDetailScreen.routeName: (ctx) => const ProductDetailScreen(),
          WishlistScreen.routeName: (ctx) => const WishlistScreen(),
          LoginScreen.routeName: (ctx) => const LoginScreen(),
          ContactSupportScreen.routeName: (ctx) => const ContactSupportScreen(),
          // other routes...
        },
        // home: const HomeScreen(),
        home: const LoginScreen(),
      ),
    );
  }
}
