import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqData = [
      _FaqCategory(
        title: 'Orders & Delivery',
        items: [
          _FaqItem(
            q: 'How long does delivery take?',
            a: 'Usually 2–5 business days depending on your location.',
          ),
          _FaqItem(
            q: 'Can I change my delivery address?',
            a: 'You can change it before the order is shipped.',
          ),
        ],
      ),
      _FaqCategory(
        title: 'Payments',
        items: [
          _FaqItem(
            q: 'What payment methods do you accept?',
            a: 'We support M-Pesa, Visa, Mastercard and PayPal.',
          ),
          _FaqItem(
            q: 'My payment failed, what should I do?',
            a: 'Check your balance or card details. If the issue continues, contact support.',
          ),
        ],
      ),
      _FaqCategory(
        title: 'Account & Security',
        items: [
          _FaqItem(
            q: 'I forgot my password.',
            a: 'Use the "Forgot Password" option on the sign in screen to reset.',
          ),
          _FaqItem(
            q: 'How do I delete my account?',
            a: 'You can request account deletion from the support team.',
          ),
        ],
      ),
      _FaqCategory(
        title: 'App & Features',
        items: [
          _FaqItem(
            q: 'How do I track my order?',
            a: 'You will be able to track from the "My Orders" screen once tracking is added.',
          ),
          _FaqItem(
            q: 'Why is this demo not saving data online?',
            a: 'Currently this is a local demo app without backend. Data is stored only in memory.',
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('FAQs'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: faqData.length,
        itemBuilder: (context, index) {
          final category = faqData[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              title: Text(
                category.title,
                style: AppTextStyles.h1.copyWith(fontSize: 16),
              ),
              children: category.items.map((item) {
                return ListTile(
                  title: Text(
                    item.q,
                    style: AppTextStyles.h1.copyWith(fontSize: 14),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      item.a,
                      style: AppTextStyles.body.copyWith(fontSize: 13),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

class _FaqCategory {
  final String title;
  final List<_FaqItem> items;

  _FaqCategory({required this.title, required this.items});
}

class _FaqItem {
  final String q;
  final String a;

  _FaqItem({required this.q, required this.a});
}
