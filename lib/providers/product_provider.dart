import 'package:flutter/foundation.dart';
import 'package:ecommerce_app/models/product.dart';

class ProductProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;
  final List<Product> _items = [
    Product(
      id: 'p1',
      name: 'Phones',
      description: 'High-quality phones with noise cancellation',
      price: 199.99,
      imageUrl: 'assets/phone.jpg',
      category: 'Electronics',
      rating: 4,
    ),
    Product(
      id: 'p2',
      name: 'Smart Watch',
      description: 'Latest smartwatch with health monitoring features',
      price: 299.99,
      imageUrl: 'assets/watch.jpg',
      category: 'Electronics',
      rating: 5,
    ),
    Product(
      id: 'p3',
      name: 'Running Shoes',
      description: 'Comfortable running shoes for daily exercise',
      price: 89.99,
      imageUrl: 'assets/shoes.jpg',
      category: 'Fashion',
      rating: 4,
    ),
    Product(
      id: 'p4',
      name: 'Coffee Maker',
      description: 'Automatic coffee maker for perfect brew every time',
      price: 149.99,
      imageUrl: 'assets/coffee.jpg',
      category: 'Home',
      rating: 4,
    ),
    Product(
      id: 'p5',
      name: 'Wireless Earbuds',
      description: 'True wireless earbuds with premium sound quality',
      price: 159.99,
      imageUrl: 'assets/earbuds.jpg',
      category: 'Electronics',
      rating: 5,
    ),
    Product(
      id: 'p6',
      name: 'Smart Speaker',
      description: 'Voice-controlled smart speaker with rich sound',
      price: 129.99,
      imageUrl: 'assets/speaker.jpg',
      category: 'Electronics',
      rating: 4,
    ),
  ];

  List<Product> get items {
    return [..._items];
  }

  Product findById(String id) {
    return _items.firstWhere((product) => product.id == id);
  }

  ProductProvider() {
    _init();
  }

  Future<void> _init() async {
    // simulate load / fetch delay; replace with real fetch if needed
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;
    notifyListeners();
  }

  List<Product> get favoriteItems {
    return _items.where((product) => product.isFavorite).toList();
  }

  void toggleFavoriteStatus(String id) {
    final existingProductIndex =
        _items.indexWhere((product) => product.id == id);
    if (existingProductIndex >= 0) {
      _items[existingProductIndex] = Product(
        id: _items[existingProductIndex].id,
        name: _items[existingProductIndex].name,
        description: _items[existingProductIndex].description,
        price: _items[existingProductIndex].price,
        imageUrl: _items[existingProductIndex].imageUrl,
        category: _items[existingProductIndex].category,
        rating: _items[existingProductIndex].rating,
        isFavorite: !_items[existingProductIndex].isFavorite,
      );
      notifyListeners();
    }
  }
}
