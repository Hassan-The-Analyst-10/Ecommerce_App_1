import 'package:flutter/foundation.dart';
import '../common/models/product.dart';

class SupportMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  SupportMessage({
    required this.text,
    required this.isUser,
    required this.time,
  });
}

class UserProfile {
  String name;
  String email;
  String phone;
  String address;

  /// If avatarFilePath is not null, we use a local file image.
  String? avatarFilePath;

  /// If avatarAsset is not null and filePath is null, we use an asset image.
  String? avatarAsset;

  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    this.avatarFilePath,
    this.avatarAsset,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });
}

class AppState extends ChangeNotifier {
  AppState() {
    // Initial system message for Live Chat
    addSystemMessage('Hi 👋 How can we help you today?');
  }

  // ---- AUTH + PROFILE ----
  String? _registeredEmail;
  String? _registeredPassword;
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  UserProfile _profile = UserProfile(
    name: 'Guest User',
    email: 'guest@example.com',
    phone: '',
    address: '',
    avatarAsset: 'assets/images/avatar.jpg', // default avatar
  );

  UserProfile get profile => _profile;

  void register({
    required String name,
    required String email,
    required String password,
  }) {
    _registeredEmail = email;
    _registeredPassword = password;
    _isLoggedIn = true;
    _profile = UserProfile(
      name: name,
      email: email,
      phone: _profile.phone,
      address: _profile.address,
      avatarFilePath: _profile.avatarFilePath,
      avatarAsset: _profile.avatarAsset,
    );
    notifyListeners();
  }

  bool signIn({
    required String email,
    required String password,
  }) {
    if (_registeredEmail == null) {
      // First time → register on the fly
      register(name: _profile.name, email: email, password: password);
      return true;
    }

    final ok = email == _registeredEmail && password == _registeredPassword;
    if (ok) {
      _isLoggedIn = true;
      notifyListeners();
    }
    return ok;
  }

  void signOut() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile({
    String? name,
    String? email,
    String? phone,
    String? address,
  }) {
    _profile = UserProfile(
      name: name ?? _profile.name,
      email: email ?? _profile.email,
      phone: phone ?? _profile.phone,
      address: address ?? _profile.address,
      avatarFilePath: _profile.avatarFilePath,
      avatarAsset: _profile.avatarAsset,
    );
    _registeredEmail = _profile.email;
    notifyListeners();
  }

  // 🔹 Set avatar from device file
  void setAvatarFromFile(String path) {
    _profile = UserProfile(
      name: _profile.name,
      email: _profile.email,
      phone: _profile.phone,
      address: _profile.address,
      avatarFilePath: path,
      avatarAsset: null,
    );
    notifyListeners();
  }

  // 🔹 Set avatar from an asset
  void setAvatarFromAsset(String assetPath) {
    _profile = UserProfile(
      name: _profile.name,
      email: _profile.email,
      phone: _profile.phone,
      address: _profile.address,
      avatarFilePath: null,
      avatarAsset: assetPath,
    );
    notifyListeners();
  }

  // ---- WISHLIST ----
  final List<Product> _wishlist = [];
  List<Product> get wishlist => List.unmodifiable(_wishlist);

  bool isInWishlist(Product product) {
    return _wishlist.any((p) => p.id == product.id);
  }

  void toggleWishlist(Product product) {
    final index = _wishlist.indexWhere((p) => p.id == product.id);
    if (index == -1) {
      _wishlist.add(product);
    } else {
      _wishlist.removeAt(index);
    }
    notifyListeners();
  }

  // ---- CART ----
  final List<CartItem> _cart = [];
  List<CartItem> get cartItems => List.unmodifiable(_cart);

  void addToCart(Product product) {
    final index = _cart.indexWhere((item) => item.product.id == product.id);
    if (index == -1) {
      _cart.add(CartItem(product: product, quantity: 1));
    } else {
      _cart[index].quantity++;
    }
    notifyListeners();
  }

  void increaseCartQuantity(Product product) {
    final index = _cart.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _cart[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseCartQuantity(Product product) {
    final index = _cart.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      if (_cart[index].quantity > 1) {
        _cart[index].quantity--;
      } else {
        _cart.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeFromCart(Product product) {
    _cart.removeWhere((item) => item.product.id == product.id);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  double get cartSubtotal {
    return _cart.fold(
      0,
      (sum, item) => sum + item.product.price * item.quantity,
    );
  }

  double get cartDeliveryFee => _cart.isEmpty ? 0 : 5;
  double get cartTotal => cartSubtotal + cartDeliveryFee;

  // =======================
  // LIVE SUPPORT CHAT STATE
  // =======================

  final List<SupportMessage> _supportMessages = [];

  List<SupportMessage> get supportMessages =>
      List.unmodifiable(_supportMessages);

  /// User sends a message + bot auto-replies
  void sendUserMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    // 1) Add user message
    _supportMessages.add(
      SupportMessage(
        text: trimmed,
        isUser: true,
        time: DateTime.now(),
      ),
    );

    // 2) Build and add bot reply
    final reply = _buildSupportReply(trimmed);
    _supportMessages.add(
      SupportMessage(
        text: reply,
        isUser: false,
        time: DateTime.now(),
      ),
    );

    notifyListeners();
  }

  /// Add system / support message manually (used on app start)
  void addSystemMessage(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    _supportMessages.add(
      SupportMessage(
        text: trimmed,
        isUser: false,
        time: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void clearChat() {
    _supportMessages.clear();
    notifyListeners();
  }

  // Simple rule-based reply logic
  String _buildSupportReply(String text) {
    final lower = text.toLowerCase();

    if (lower.contains('hello') ||
        lower.contains('hi') ||
        lower.contains('hey')) {
      return 'Hello 😄 Thanks for reaching out to Fashion Store support. How can we help you today?';
    }

    if (lower.contains('order') || lower.contains('tracking')) {
      return '🧾 About your order: please check "My Orders" in the Account section to view status and details. If you still have issues, share your order ID here.';
    }

    if (lower.contains('shipping') ||
        lower.contains('delivery') ||
        lower.contains('when will i get') ||
        lower.contains('how long')) {
      return '🚚 Our standard delivery is 2–5 business days depending on your location. You can see estimated dates at checkout and in My Orders.';
    }

    if (lower.contains('payment') ||
        lower.contains('mpesa') ||
        lower.contains('card') ||
        lower.contains('refund')) {
      return '💳 We support common card payments and local options (like mobile money where available). Refunds are processed within 3–7 business days after approval.';
    }

    if (lower.contains('account') ||
        lower.contains('profile') ||
        lower.contains('password')) {
      return '👤 You can manage your profile, address and security under the Account section. For password issues, use "Forgot Password" on the sign-in screen.';
    }

    if (lower.contains('contact') || lower.contains('agent') || lower.contains('human')) {
      return '👨‍💻 Our team will review your message soon. Meanwhile, you can continue chatting here and share more details about your issue.';
    }

    // Default generic reply (echo)
    return 'Thanks for your message 🙏\n\n'
        'You said: "$text"\n\n'
        'We’ve received it and will use this information to assist you. '
        'If it’s about orders, shipping, payments, or your account, you can also check the relevant sections in the app while we help you.';
  }
}
