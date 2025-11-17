import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_routes.dart';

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
              "Browse through common topics or contact our support team.",
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 20),

            _buildHelpTile(
              icon: Icons.help_outline,
              title: "FAQs",
              subtitle: "Common questions & quick answers",
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.faq);
              },
            ),
            _buildHelpTile(
              icon: Icons.support_agent_outlined,
              title: "Contact Support",
              subtitle: "Send us a message for help",
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.contactSupport);
              },
            ),
            _buildHelpTile(
              icon: Icons.chat_bubble_outline,
              title: "Live Support Chat",
              subtitle: "Chat with our support team",
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.liveChat);
              },
            ),
            _buildHelpTile(
              icon: Icons.privacy_tip_outlined,
              title: "Privacy Policy",
              subtitle: "How we handle your data",
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.privacyPolicy);
              },
            ),
            _buildHelpTile(
              icon: Icons.description_outlined,
              title: "Terms & Conditions",
              subtitle: "Usage of the app & services",
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.terms);
              },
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
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, size: 30),
        title: Text(
          title,
          style: AppTextStyles.h1.copyWith(fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.body.copyWith(fontSize: 13),
        ),
        onTap: onTap,
      ),
    );
  }
}
