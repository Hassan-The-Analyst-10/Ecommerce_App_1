import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Terms & Conditions',
              style: AppTextStyles.h1.copyWith(fontSize: 24),
            ),
            const SizedBox(height: 10),
            Text(
              'Please read these terms carefully before using the app.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 20),

            _sectionTitle('1. Acceptance of Terms'),
            _sectionContent(
              'By creating an account or using this app, you agree to these Terms & Conditions.',
            ),

            _sectionTitle('2. Use of the App'),
            _sectionContent(
              'You agree to use the app only for lawful purposes and not to misuse the services.',
            ),

            _sectionTitle('3. Account Responsibility'),
            _sectionContent(
              'You are responsible for maintaining the confidentiality of your account credentials.',
            ),

            _sectionTitle('4. Orders & Payments'),
            _sectionContent(
              'All orders placed are subject to availability and confirmation of payment.',
            ),

            _sectionTitle('5. Returns & Refunds'),
            _sectionContent(
              'Return and refund rules may vary depending on the product and seller.',
            ),

            _sectionTitle('6. Limitation of Liability'),
            _sectionContent(
              'We are not liable for any indirect, incidental, or consequential damages.',
            ),

            _sectionTitle('7. Changes to Terms'),
            _sectionContent(
              'We may update these terms from time to time. Continued use means you accept the changes.',
            ),

            const SizedBox(height: 25),
            Text(
              'If you have questions about these terms, please contact support.',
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
