import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Policy"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Privacy Policy",
              style: AppTextStyles.h1.copyWith(fontSize: 24),
            ),
            const SizedBox(height: 10),
            Text(
              "Your privacy is important to us. This policy explains how we collect, use, and protect your information.",
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 20),

            _sectionTitle("1. Information We Collect"),
            _sectionContent(
              "• Name, email, phone number\n"
              "• Shipping address\n"
              "• Payment information\n"
              "• Order and browsing history\n"
              "• Device and app usage data",
            ),

            _sectionTitle("2. How We Use Your Information"),
            _sectionContent(
              "• Process orders and payments\n"
              "• Improve our services\n"
              "• Personalize shopping experience\n"
              "• Provide customer support\n"
              "• Send updates, offers, and notifications",
            ),

            _sectionTitle("3. Sharing of Information"),
            _sectionContent(
              "We only share data with trusted partners such as payment processors and delivery companies. We do not sell your data.",
            ),

            _sectionTitle("4. Data Security"),
            _sectionContent(
              "We use industry-standard encryption and security practices to protect your information.",
            ),

            _sectionTitle("5. Your Rights"),
            _sectionContent(
              "You can request to update or delete your account data anytime via the app settings.",
            ),

            const SizedBox(height: 25),
            Text(
              "If you have any questions about this policy, feel free to contact us.",
              style: AppTextStyles.body.copyWith(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 6),
      child: Text(
        title,
        style: AppTextStyles.h1.copyWith(fontSize: 18),
      ),
    );
  }

  Widget _sectionContent(String text) {
    return Text(
      text,
      style: AppTextStyles.body.copyWith(fontSize: 14),
    );
  }
}
