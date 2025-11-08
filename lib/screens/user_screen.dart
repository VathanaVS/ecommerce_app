import 'package:ecommerce_app/screens/contact_support_screen.dart';
import 'package:flutter/material.dart';
// Add this at the top of user_screen.dart
import 'package:ecommerce_app/screens/orders_screen.dart';
import 'package:ecommerce_app/screens/wishlist_screen.dart';
import 'package:ecommerce_app/screens/login_screen.dart';
import 'package:ecommerce_app/providers/user_provider.dart';
import 'package:provider/provider.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({Key? key}) : super(key: key);

  Widget _buildTile(BuildContext context,
      {required IconData icon,
      required String title,
      String? subtitle,
      VoidCallback? onTap,
      Color? iconColor}) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor:
            (iconColor ?? Theme.of(context).primaryColor).withOpacity(0.12),
        child: Icon(icon, color: iconColor ?? Theme.of(context).primaryColor),
      ),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final userName = userProvider.userName ?? 'Guest User';
    final userEmail = userProvider.userEmail ?? 'guest@example.com';
    const avatarAsset = null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        centerTitle: true,
        elevation: 1,
      ),
      body: Column(
        children: [
          Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: Colors.grey[200],
                  backgroundImage:
                      avatarAsset != null ? AssetImage(avatarAsset) : null,
                  child: avatarAsset == null
                      ? const Icon(Icons.person,
                          size: 40, color: Colors.black54)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userName,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(userEmail,
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black54)),
                      const SizedBox(height: 8),
                    ],
                  ),
                )
              ],
            ),
          ),

          // quick stats
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Replace values with real data
                // orders, wishlist, addresses
                // use helper to keep code concise
              ],
            ),
          ),

          // Use Expanded list for tiles so bottom nav remains visible
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const Divider(height: 1),
                _buildTile(context,
                    icon: Icons.shopping_bag_outlined,
                    title: 'My Orders',
                    subtitle: 'View your order history', onTap: () {
                  Navigator.of(context).pushNamed(OrdersScreen.routeName);
                }),
                _buildTile(context,
                    icon: Icons.favorite_border,
                    title: 'Wishlist',
                    subtitle: 'Items you saved', onTap: () {
                  Navigator.of(context).pushNamed(WishlistScreen.routeName);
                }),
                const Divider(),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('Support',
                      style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w600)),
                ),
                // In user_screen.dart
                _buildTile(context,
                    icon: Icons.chat_bubble_outline,
                    title: 'Contact Support', onTap: () {
                  Navigator.of(context)
                      .pushNamed(ContactSupportScreen.routeName);
                }),
                const SizedBox(height: 8),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    icon: const Icon(Icons.logout),
                    label: const Text('Logout'),
                    onPressed: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        LoginScreen.routeName,
                        (route) => false,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
