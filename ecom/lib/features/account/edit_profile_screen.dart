import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../config/app_text_styles.dart';
import '../../config/app_colors.dart';
import '../../state/app_state.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _addressCtrl;

  final ImagePicker _picker = ImagePicker();

  String? _selectedAvatarFilePath;
  String? _selectedAvatarAsset;

  bool get _canUseCamera {
    // Camera only on real mobile (Android/iOS)
    if (kIsWeb) return false;
    try {
      return Platform.isAndroid || Platform.isIOS;
    } catch (_) {
      return false;
    }
  }

  @override
  void initState() {
    super.initState();
    final profile =
        Provider.of<AppState>(context, listen: false).profile;

    _nameCtrl = TextEditingController(text: profile.name);
    _emailCtrl = TextEditingController(text: profile.email);
    _phoneCtrl = TextEditingController(text: profile.phone);
    _addressCtrl = TextEditingController(text: profile.address);

    _selectedAvatarFilePath = profile.avatarFilePath;
    _selectedAvatarAsset = profile.avatarAsset;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  // ---------- Avatar Handling ----------

  Future<void> _pickFromGallery() async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (picked != null) {
        setState(() {
          _selectedAvatarFilePath = picked.path;
          _selectedAvatarAsset = null;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open gallery on this device.'),
        ),
      );
    }
  }

  Future<void> _pickFromCamera() async {
    if (!_canUseCamera) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Camera is not supported on this device.'),
        ),
      );
      return;
    }

    try {
      final XFile? picked = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (picked != null) {
        setState(() {
          _selectedAvatarFilePath = picked.path;
          _selectedAvatarAsset = null;
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Camera is not available right now.'),
        ),
      );
    }
  }

  void _useDefaultAvatar() {
    setState(() {
      _selectedAvatarFilePath = null;
      _selectedAvatarAsset = 'assets/images/avatar.jpg';
    });
  }

  // 🔹 NEW: pick avatar from app assets
  void _pickFromAssets() async {
    final avatars = [
      'assets/images/avatar.jpg',
      'assets/images/intro.png',
      'assets/images/intro1.png',
      'assets/images/intro2.png',
      // you can add more, e.g. shoes if you want:
      // 'assets/images/shoe.jpg',
      // 'assets/images/shoe2.jpg',
    ];

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Choose Avatar'),
          content: SizedBox(
            width: double.maxFinite,
            child: GridView.builder(
              shrinkWrap: true,
              itemCount: avatars.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (_, index) {
                final asset = avatars[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedAvatarAsset = asset;
                      _selectedAvatarFilePath = null;
                    });
                    Navigator.pop(context);
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      asset,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _showAvatarOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Change Profile Photo',
                    style: AppTextStyles.h2.copyWith(fontSize: 16),
                  ),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.photo_library_outlined),
                  title: const Text('Choose from Gallery'),
                  onTap: () async {
                    Navigator.pop(context);
                    await _pickFromGallery();
                  },
                ),
                if (_canUseCamera)
                  ListTile(
                    leading: const Icon(Icons.camera_alt_outlined),
                    title: const Text('Take a Photo'),
                    onTap: () async {
                      Navigator.pop(context);
                      await _pickFromCamera();
                    },
                  ),
                ListTile(
                  leading: const Icon(Icons.image_outlined),
                  title: const Text('Choose From App Avatars'),
                  onTap: () {
                    Navigator.pop(context);
                    _pickFromAssets();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: const Text('Use Default Avatar'),
                  onTap: () {
                    Navigator.pop(context);
                    _useDefaultAvatar();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ---------- Save ----------

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    final appState = Provider.of<AppState>(context, listen: false);

    appState.updateProfile(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      address: _addressCtrl.text.trim(),
    );

    if (_selectedAvatarFilePath != null &&
        _selectedAvatarFilePath!.isNotEmpty) {
      appState.setAvatarFromFile(_selectedAvatarFilePath!);
    } else if (_selectedAvatarAsset != null &&
        _selectedAvatarAsset!.isNotEmpty) {
      appState.setAvatarFromAsset(_selectedAvatarAsset!);
    }

    Navigator.pop(context);
  }

  // ---------- UI ----------

  @override
  Widget build(BuildContext context) {
    final profile =
        Provider.of<AppState>(context, listen: false).profile;

    ImageProvider avatarImage;
    if (_selectedAvatarFilePath != null &&
        _selectedAvatarFilePath!.isNotEmpty) {
      avatarImage = FileImage(File(_selectedAvatarFilePath!));
    } else if (_selectedAvatarAsset != null &&
        _selectedAvatarAsset!.isNotEmpty) {
      avatarImage = AssetImage(_selectedAvatarAsset!);
    } else if (profile.avatarFilePath != null &&
        profile.avatarFilePath!.isNotEmpty) {
      avatarImage = FileImage(File(profile.avatarFilePath!));
    } else {
      avatarImage = AssetImage(
        profile.avatarAsset ?? 'assets/images/avatar.jpg',
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // ----- Header Card -----
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 40,
                                  backgroundImage: avatarImage,
                                  backgroundColor: Colors.grey.shade200,
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: InkWell(
                                    onTap: _showAvatarOptions,
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.camera_alt_outlined,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _nameCtrl.text.isEmpty
                                        ? 'Your Name'
                                        : _nameCtrl.text,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.h2
                                        .copyWith(fontSize: 18),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _emailCtrl.text.isEmpty
                                        ? 'you@example.com'
                                        : _emailCtrl.text,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.body.copyWith(
                                      fontSize: 13,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Tap camera icon to update photo',
                                    style: AppTextStyles.body.copyWith(
                                      fontSize: 12,
                                      color: AppColors.textSecondary
                                          .withOpacity(0.8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ----- Personal Info -----
                    _SectionHeader(title: 'Personal Information'),
                    const SizedBox(height: 8),
                    _buildLabel('Full Name'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _nameCtrl,
                      decoration: _inputDecoration(
                        hint: 'Your full name',
                        icon: Icons.person_outline,
                      ),
                      validator: (v) =>
                          v == null || v.trim().isEmpty
                              ? 'Name is required'
                              : null,
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 20),

                    // ----- Contact Info -----
                    _SectionHeader(title: 'Contact Details'),
                    const SizedBox(height: 8),
                    _buildLabel('Email Address'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: _inputDecoration(
                        hint: 'you@example.com',
                        icon: Icons.email_outlined,
                      ),
                      validator: (v) {
                        final value = v?.trim() ?? '';
                        if (value.isEmpty) return 'Email is required';
                        if (!value.contains('@')) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 12),
                    _buildLabel('Phone Number'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _phoneCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: _inputDecoration(
                        hint: '+2547...',
                        icon: Icons.phone_outlined,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ----- Address -----
                    _SectionHeader(title: 'Shipping Address'),
                    const SizedBox(height: 8),
                    _buildLabel('Address'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _addressCtrl,
                      maxLines: 3,
                      decoration: _inputDecoration(
                        hint: 'House / Apartment, Street, City',
                        icon: Icons.location_on_outlined,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),

          // ----- Bottom Save Button -----
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black.withOpacity(0.05),
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: _saveProfile,
                child: const Text(
                  'Save Changes',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Helpers ----------

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: AppTextStyles.body.copyWith(
          fontSize: 13,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    IconData? icon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: icon != null ? Icon(icon) : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: AppColors.primary,
          width: 1.4,
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: AppTextStyles.h2.copyWith(fontSize: 16),
      ),
    );
  }
}
