import 'package:ecommers_app/core/utils/app_colore.dart';
import 'package:ecommers_app/core/utils/assets.dart';
import 'package:ecommers_app/features/home/views/favorites_views.dart';
import 'package:ecommers_app/features/order/views/order_views.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/helper/My_Navigator.dart';
import '../../auth/views/login_views.dart';

class ProfileViews extends StatelessWidget {
  const ProfileViews({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("تأكيد"),
        content: const Text("هل تريد تسجيل الخروج؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text("إلغاء"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text("خروج"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await FirebaseAuth.instance.signOut();
      MyNavigator.goTo(
        context,
        const LoginViews(),
        type: NavigatorType.pushAndRemoveUntil,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.oraing,
        title: const Text("Profile"),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: AppColors.lightGrey,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileItem(
              icon: AppAssets.persson,
              title: "My Profile",
              onTap: () {},
            ),
            const SizedBox(height: 10),
            _buildProfileItem(
              icon: AppAssets.Vector,
              title: "My Favorite",
              onTap: () {
                MyNavigator.goTo(context, FavoritesPage());
              },
            ),
            const SizedBox(height: 10),
            _buildProfileItem(
              icon: AppAssets.oreder,
              title: "My Orders",
              onTap: () {
                MyNavigator.goTo(context, OrdersView());
              },
            ),
            const SizedBox(height: 10),

            _buildProfileItem(
              icon: AppAssets.setingpng,
              title: "Settings",
              onTap: () {},
            ),
            const Spacer(),

            /// زرار تسجيل الخروج
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () => _logout(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(icon, width: 30, height: 30),
          const SizedBox(width: 30),
          TextButton(
            onPressed: onTap,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
