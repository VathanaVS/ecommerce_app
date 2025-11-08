import 'package:flutter/material.dart';
import 'package:ecommerce_app/providers/product_provider.dart';
import 'package:ecommerce_app/screens/cart_screen.dart';
import 'package:ecommerce_app/screens/product_detail_screen.dart';
import 'package:ecommerce_app/screens/user_screen.dart';
import 'package:ecommerce_app/widgets/cart_badge.dart';
import 'package:ecommerce_app/widgets/product_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';

  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool _isCartPressed = false;

  void _onCartTapped() {
    setState(() => _selectedIndex = 1);
  }
 
  Widget _homePage(ProductProvider productProvider) {
    final products = productProvider.items;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome to V-ShopEase'),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTapDown: (_) {
              setState(() {
                _isCartPressed = true;
              });
            },
            onTapUp: (_) {
              setState(() {
                _isCartPressed = false;
              });
              _onCartTapped();
            },
            onTapCancel: () {
              setState(() {
                _isCartPressed = false;
              });
            },
            child: Transform.scale(
              scale: _isCartPressed ? 1.2 : 1.0,
              child: const CartBadge(
                onPressed:
                    null,  
                child: Icon(Icons.shopping_cart),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {},
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Featured Products',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: products.length,
                        itemBuilder: (ctx, i) => GestureDetector(
                          onTap: () {
                            try {
                              Navigator.of(context).pushNamed(
                                ProductDetailScreen.routeName,
                                arguments: products[i].id,
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error: $e')),
                              );
                            }
                          },
                          child: ProductCard(product: products[i]),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  List<Widget> _pages(ProductProvider productProvider) => [
        _homePage(productProvider),
        const CartScreen(),
        const UserScreen(),
      ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages(productProvider),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
