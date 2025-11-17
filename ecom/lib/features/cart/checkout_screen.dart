import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';
import '../../common/widgets/primary_button.dart';
import '../../config/app_routes.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // demo totals – later you can pass real values from Cart
    const double subtotal = 180;
    const double delivery = 5;
    const double total = subtotal + delivery;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Shipping Address', style: AppTextStyles.h2.copyWith(fontSize: 16)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black.withOpacity(0.04),
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hassan Issack', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text('Garissa, Kenya'),
                  SizedBox(height: 2),
                  Text('+2547XXXXXXXX'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text('Payment Method', style: AppTextStyles.h2.copyWith(fontSize: 16)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black.withOpacity(0.04),
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/mastercard.png',
                    width: 40,
                    height: 30,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 12),
                  const Text('Mastercard •••• 4589'),
                  const Spacer(),
                  const Icon(Icons.keyboard_arrow_right),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text('Order Summary', style: AppTextStyles.h2.copyWith(fontSize: 16)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black.withOpacity(0.04),
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: const [
                  _SummaryRow(label: 'Subtotal', value: '\$180'),
                  SizedBox(height: 4),
                  _SummaryRow(label: 'Delivery', value: '\$5'),
                  Divider(height: 16),
                  _SummaryRow(
                    label: 'Total',
                    value: '\$185',
                    isBold: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            PrimaryButton(
              label: 'Place Order',
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.orderConfirmation,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = isBold
        ? AppTextStyles.h2.copyWith(fontSize: 16)
        : AppTextStyles.body.copyWith(fontSize: 14);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style),
      ],
    );
  }
}
