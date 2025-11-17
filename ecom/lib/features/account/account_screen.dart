import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../state/app_state.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<AppState>(context).profile;

    ImageProvider avatarImage;
    if (profile.avatarFilePath != null &&
        profile.avatarFilePath!.isNotEmpty) {
      avatarImage = FileImage(File(profile.avatarFilePath!));
    } else {
      avatarImage = AssetImage(
        profile.avatarAsset ?? 'assets/images/avatar.jpg',
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: avatarImage,
                backgroundColor: Colors.grey.shade200,
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(profile.name, style: AppTextStyles.h2),
                  const SizedBox(height: 4),
                  Text(
                    profile.email,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          Text('Account', style: AppTextStyles.h2.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          _AccountMenuTile(
            icon: Icons.person_outline,
            title: 'Edit Profile',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.editProfile);
            },
          ),
          _AccountMenuTile(
            icon: Icons.location_on_outlined,
            title: 'Shipping Address',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.shippingAddress);
            },
          ),
          _AccountMenuTile(
            icon: Icons.receipt_long_outlined,
            title: 'My Orders',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.myOrders);
            },
          ),
          const SizedBox(height: 16),

          Text('Support', style: AppTextStyles.h2.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          _AccountMenuTile(
            icon: Icons.help_outline,
            title: 'Help Center',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.helpCenter);
            },
          ),
          _AccountMenuTile(
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.privacyPolicy);
            },
          ),
          const SizedBox(height: 16),

          Text('Other', style: AppTextStyles.h2.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          _AccountMenuTile(
            icon: Icons.logout,
            title: 'Sign Out',
            iconColor: Colors.red,
            onTap: () {
              Provider.of<AppState>(context, listen: false).signOut();
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.signIn,
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AccountMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? iconColor;
  final VoidCallback onTap;

  const _AccountMenuTile({
    required this.icon,
    required this.title,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 18,
          backgroundColor: AppColors.primary.withOpacity(0.08),
          child: Icon(
            icon,
            size: 18,
            color: iconColor ?? AppColors.primary,
          ),
        ),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
