// lib/screens/contact_support_screen.dart
import 'package:flutter/material.dart';

class ContactSupportScreen extends StatelessWidget {
  static const routeName = '/contact-support';

  const ContactSupportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Support'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Text(
                'Our Team',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Meet the developers behind V-ShopEase',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 24),

              // Team Members Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.65,
                children: [
                  _buildTeamMember(
                    context: context,
                    name: 'Khov Bunnvathana',
                    role: 'Project Manager',
                    email: 'vathana.ar@gmail.com',
                    imageAsset: 'assets/vathana.jpg',
                    fit: BoxFit.cover, // Your profile image
                    clipBehavior: Clip.hardEdge,
                  ),
                  _buildTeamMember(
                    context: context,
                    name: 'Piseth Ratheany',
                    role: 'Backend Developer',
                    email: 'ratheany@gmail.com',
                    imageAsset: 'assets/ratheany.jpg',
                    fit: BoxFit.fill,
                    clipBehavior: Clip.antiAlias,
                  ),
                  _buildTeamMember(
                    context: context,
                    name: 'Pech Chanmean',
                    role: 'UI/UX Designer',
                    email: 'chanmean@gmail.com',
                    imageAsset: 'assets/mean.jpg',
                    fit: BoxFit.fitHeight,
                    clipBehavior: Clip.antiAlias,
                  ),
                  _buildTeamMember(
                    context: context,
                    name: 'Kruy Rina',
                    role: 'Frontend Developer',
                    email: 'rina@gmail.com',
                    imageAsset: 'assets/rina.png',
                    fit: BoxFit.cover,
                    clipBehavior: Clip.antiAlias,
                  ),
                  _buildTeamMember(
                    context: context,
                    name: 'Kong Sokunlyza',
                    role: 'DevOps Engineer',
                    email: 'sokunlyza@gmail.com',
                    imageAsset: 'assets/lyza.jpg',
                    fit: BoxFit.cover,
                    clipBehavior: Clip.antiAlias,
                  ),
                  _buildTeamMember(
                    context: context,
                    name: 'Thoul Vannarun',
                    role: 'QA Engineer',
                    email: 'vannarun@gmail.com',
                    imageAsset: 'assets/run.jpg',
                    fit: BoxFit.cover,
                    clipBehavior: Clip.antiAlias,
                  ),
                  _buildTeamMember(
                    context: context,
                    name: 'Chhoeurng Sreynith',
                    role: 'Full-Stack Developer',
                    email: 'sreynith@gmail.com',
                    imageAsset: 'assets/nith.jpg',
                    fit: BoxFit.cover,
                    clipBehavior: Clip.antiAlias,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamMember({
    // required BuildContext context,
    // required String name,
    // required String role,
    // required String email,
    // required String imageAsset,
    // required BoxFit fit,
    // required Clip clipBehavior,
    required BuildContext context,
    required String name,
    required String role,
    required String email,
    required String imageAsset,
    required BoxFit fit,
    required Clip clipBehavior,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Keep only one image container
          AspectRatio(
            aspectRatio: 1, // Makes container square
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
              child: imageAsset.startsWith('http')
                  ? Image.network(
                      imageAsset,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.person, size: 60),
                    )
                  : Image.asset(
                      imageAsset,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.person, size: 60),
                    ),
            ),
          ),
          // Member Info
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  role,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  email,
                  style: const TextStyle(
                    color: Colors.blue,
                    fontSize: 11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
