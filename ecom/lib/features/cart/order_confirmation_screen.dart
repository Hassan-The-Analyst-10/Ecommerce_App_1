import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';
import '../../common/widgets/primary_button.dart';
import '../../config/app_routes.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Order Placed'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 16),
            // Lottie success animation
            Expanded(
              child: Center(
                child: Lottie.asset(
                  'assets/animations/order_success.json',
                  repeat: false,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Order Successful 🎉',
              style: AppTextStyles.h1.copyWith(fontSize: 22),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Your order has been placed successfully.\nYou can track it from the My Orders section.',
              style: AppTextStyles.body.copyWith(fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Go to Home',
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.main,
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.myOrders,
                    (route) => false,
                  );
                },
                child: const Text('View My Orders'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
