import 'package:flutter/material.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';
import '../../common/widgets/primary_button.dart';

class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({super.key});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _cityCtrl.dispose();
    super.dispose();
  }

  String? _required(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    await Future.delayed(const Duration(milliseconds: 600));

    if (!mounted) return;
    setState(() => _isSaving = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Address saved (local only, no backend yet).'),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('Shipping Address'),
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
                'Add your delivery details',
                style: AppTextStyles.h1.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 8),
              Text(
                'This address will be used for your orders.',
                style: AppTextStyles.body,
              ),
              const SizedBox(height: 20),

              _label('Full Name'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _fullNameCtrl,
                validator: _required,
                decoration: _inputDecoration('Your full name'),
              ),
              const SizedBox(height: 16),

              _label('Phone Number'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                validator: _required,
                decoration: _inputDecoration('+2547...'),
              ),
              const SizedBox(height: 16),

              _label('Address'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _addressCtrl,
                validator: _required,
                decoration: _inputDecoration('Street / estate / house no.'),
              ),
              const SizedBox(height: 16),

              _label('City / Town'),
              const SizedBox(height: 6),
              TextFormField(
                controller: _cityCtrl,
                validator: _required,
                decoration: _inputDecoration('Nairobi, Garissa, Mombasa...'),
              ),
              const SizedBox(height: 24),

              PrimaryButton(
                label: _isSaving ? 'Saving...' : 'Save Address',
                onPressed: _isSaving ? null : _save,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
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
