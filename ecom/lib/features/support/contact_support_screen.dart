import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';
import '../../common/widgets/primary_button.dart';

class ContactSupportScreen extends StatefulWidget {
  const ContactSupportScreen({super.key});

  @override
  State<ContactSupportScreen> createState() => _ContactSupportScreenState();
}

class _ContactSupportScreenState extends State<ContactSupportScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();

  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  String? _validateRequired(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required field';
    return null;
  }

  String? _validateEmail(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Email is required';
    if (!v.contains('@')) return 'Enter a valid email';
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    await Future.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Support request sent (local demo, no backend yet).'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('Contact Support'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tell us what you need help with',
                style: AppTextStyles.h1.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 8),
              Text(
                'We usually respond within 24 hours.',
                style: AppTextStyles.body,
              ),
              const SizedBox(height: 20),

              _buildLabel('Full Name'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameCtrl,
                validator: _validateRequired,
                decoration: _inputDecoration('Your name'),
              ),
              const SizedBox(height: 16),

              _buildLabel('Email'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail,
                decoration: _inputDecoration('you@example.com'),
              ),
              const SizedBox(height: 16),

              _buildLabel('Subject'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _subjectCtrl,
                validator: _validateRequired,
                decoration: _inputDecoration('Order issue, payment, app bug...'),
              ),
              const SizedBox(height: 16),

              _buildLabel('Message'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _messageCtrl,
                maxLines: 5,
                validator: _validateRequired,
                decoration: _inputDecoration('Describe your issue in detail'),
              ),
              const SizedBox(height: 24),

              PrimaryButton(
                label: _isSubmitting ? 'Sending...' : 'Submit',
                onPressed: _isSubmitting ? null : _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTextStyles.body.copyWith(
        fontSize: 13,
        color: AppColors.textSecondary,
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor:
          Theme.of(context).inputDecorationTheme.fillColor ??
              Colors.grey.withOpacity(0.06),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
