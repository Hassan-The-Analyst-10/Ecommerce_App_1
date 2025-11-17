import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Help Center"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "How can we help you?",
              style: AppTextStyles.h1.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 8),
            Text(
              "Browse through common questions or contact our support team.",
              style: AppTextStyles.body,
            ),

            const SizedBox(height: 20),

            _buildHelpTile(
              icon: Icons.local_shipping_outlined,
              title: "Track My Orders",
              subtitle: "Check delivery status & order updates",
            ),
            _buildHelpTile(
              icon: Icons.lock_outline,
              title: "Account & Security",
              subtitle: "Password reset, login issues, account help",
            ),
            _buildHelpTile(
              icon: Icons.payment_outlined,
              title: "Payments & Refunds",
              subtitle: "Refund requests, failed payments, receipts",
            ),
            _buildHelpTile(
              icon: Icons.support_agent_outlined,
              title: "Contact Support",
              subtitle: "Reach our support team via email",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Support coming soon")),
                );
              },
            ),

            const SizedBox(height: 25),
            Text(
              "Frequently Asked Questions",
              style: AppTextStyles.h1.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 12),

            _buildFAQ(
              q: "How long does delivery take?",
              a: "Delivery usually takes 2–5 business days depending on your location.",
            ),
            _buildFAQ(
              q: "What payment methods do you accept?",
              a: "We accept M-Pesa, Visa, Mastercard and PayPal.",
            ),
            _buildFAQ(
              q: "Can I cancel an order?",
              a: "Yes, you can cancel before the order is shipped.",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpTile({
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: Icon(icon, size: 30),
      title: Text(title, style: AppTextStyles.h1.copyWith(fontSize: 16)),
      subtitle: Text(subtitle, style: AppTextStyles.body),
      onTap: onTap,
    );
  }

  Widget _buildFAQ({required String q, required String a}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(q,
              style: AppTextStyles.h1.copyWith(
                fontSize: 16,
              )),
          const SizedBox(height: 4),
          Text(a, style: AppTextStyles.body),
        ],
      ),
    );
  }
}
