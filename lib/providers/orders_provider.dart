import 'package:flutter/foundation.dart';
import 'package:ecommerce_app/models/order.dart';
import 'package:ecommerce_app/models/cart_item.dart';

class OrdersProvider with ChangeNotifier {
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  final List<OrderItem> _orders = [];
  List<OrderItem> get orders => [..._orders];

  OrdersProvider() {
    _loadSampleOrders();
  }

  void clearOrders() {
    _orders.clear();
    notifyListeners();
  }

  Future<void> _loadSampleOrders() async {
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
  }

  void addOrder(List<CartItem> cartProducts, double total) {
    final newOrder = OrderItem(
      id: DateTime.now().toIso8601String(),
      amount: total,
      dateTime: DateTime.now(),
      products: cartProducts
          .map((c) => OrderProduct(
                id: c.id,
                name: c.name,
                quantity: c.quantity,
                price: c.price,
                imageUrl: c.imageUrl,
              ))
          .toList(),
      status: 'Pending',
    );
    _orders.insert(0, newOrder);
    notifyListeners();
  }
}
