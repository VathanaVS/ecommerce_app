import 'package:ecommerce_app/screens/home_screen.dart';
// import 'package:ecommerce_app/screens/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/providers/orders_provider.dart';
import 'package:ecommerce_app/models/order.dart';

class OrdersScreen extends StatelessWidget {
  
  static const routeName = '/orders';

  const OrdersScreen({Key? key}) : super(key: key);

  String _formatDate(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }
  

  @override
  Widget build(BuildContext context) {
    final ordersProvider = Provider.of<OrdersProvider>(context);
    final orders = ordersProvider.orders;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Ensure we always return to HomeScreen even if this screen
            // replaced previous routes during checkout.
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const HomeScreen()),
              (route) => false,
            );
          },
        ),
        actions: [
    if (orders.isNotEmpty) // Only show clear button if there are orders
      IconButton(
        icon: const Icon(Icons.delete_outline),
        tooltip: 'Clear All Orders',
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Clear All Orders'),
              content: const Text(
                'Are you sure you want to clear all orders? This action cannot be undone.',
              ),
              actions: [
                TextButton(
                  child: const Text('Cancel'),
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
                TextButton(
                  child: const Text(
                    'Clear All',
                    style: TextStyle(color: Colors.red),
                  ),
                  onPressed: () {
                    ordersProvider.clearOrders();
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('All orders have been cleared'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
  ],
      ),
      body: ordersProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : orders.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.receipt_long_outlined,
                          size: 64, color: Colors.grey),
                      SizedBox(height: 12),
                      Text('No orders yet', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: orders.length,
                  itemBuilder: (ctx, i) {
                    final OrderItem order = orders[i];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        title: Text('Order #${order.id}'),
                        subtitle: Text(
                            '${_formatDate(order.dateTime)} • ${order.products.length} items'),
                        trailing: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('\$${order.amount.toStringAsFixed(2)}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: order.status == 'Delivered'
                                    ? Colors.green.shade50
                                    : order.status == 'Shipped'
                                        ? Colors.orange.shade50
                                        : Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                order.status,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: order.status == 'Delivered'
                                      ? Colors.green
                                      : order.status == 'Shipped'
                                          ? Colors.orange
                                          : Colors.blue,
                                ),
                              ),
                            ),
                          ],
                        ),
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(12)),
                            ),
                            builder: (ctx) {
                              return Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Order #${order.id}',
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold)),
                                        Text(_formatDate(order.dateTime),
                                            style: const TextStyle(
                                                color: Colors.black54)),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    ...order.products.map((p) {
                                      return ListTile(
                                        leading: p.imageUrl.isNotEmpty
                                            ? Image.asset(p.imageUrl,
                                                width: 50,
                                                height: 50,
                                                fit: BoxFit.cover,
                                                errorBuilder: (c, e, s) =>
                                                    const Icon(Icons
                                                        .image_not_supported))
                                            : const SizedBox(
                                                width: 50, height: 50),
                                        title: Text(p.name),
                                        subtitle: Text('Qty: ${p.quantity}'),
                                        trailing: Text(
                                            '\$${(p.price * p.quantity).toStringAsFixed(2)}'),
                                      );
                                    }).toList(),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        const Text('Total: ',
                                            style: TextStyle(
                                                color: Colors.black54)),
                                        const SizedBox(width: 8),
                                        Text(
                                            '\$${order.amount.toStringAsFixed(2)}',
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold)),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}
