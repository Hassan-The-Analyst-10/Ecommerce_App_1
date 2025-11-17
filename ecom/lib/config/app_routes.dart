import 'package:flutter/material.dart';

import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/auth/sign_in_screen.dart';
import '../features/auth/sign_up_screen.dart';
import '../features/auth/forgot_password_screen.dart';

import '../features/home/main_bottom_nav_screen.dart';
import '../features/home/all_products_screen.dart';

import '../features/product/product_details_screen.dart';

import '../features/cart/cart_screen.dart';
import '../features/cart/checkout_screen.dart';
import '../features/cart/order_confirmation_screen.dart';

import '../features/wishlist/wishlist_screen.dart';

import '../features/account/account_screen.dart';
import '../features/account/settings_screen.dart';
import '../features/account/notifications_screen.dart';
import '../features/account/my_orders_screen.dart';
import '../features/account/shipping_address_screen.dart';
import '../features/account/edit_profile_screen.dart';

import '../features/support/help_center_screen.dart';
import '../features/support/privacy_policy_screen.dart';
import '../features/support/contact_support_screen.dart';
import '../features/support/live_chat_screen.dart';
import '../features/support/faq_screen.dart';
import '../features/support/terms_screen.dart';

import '../common/models/product.dart';

class AppRoutes {
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const signIn = '/signin';
  static const signUp = '/signup';
  static const forgotPassword = '/forgot';

  static const main = '/main';

  static const productDetails = '/product-details';
  static const cart = '/cart';
  static const wishlist = '/wishlist';
  static const account = '/account';

  static const settings = '/settings';
  static const notifications = '/notifications';
  static const myOrders = '/my-orders';
  static const shippingAddress = '/shipping-address';
  static const editProfile = '/edit-profile';

  static const helpCenter = '/help-center';
  static const privacyPolicy = '/privacy-policy';
  static const contactSupport = '/contact-support';
  static const liveChat = '/live-chat';
  static const faq = '/faq';
  static const terms = '/terms';

  static const checkout = '/checkout';
  static const orderConfirmation = '/order-confirmation';

  static const allProducts = '/all-products';

  static Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingScreen(),
    signIn: (_) => const SignInScreen(),
    signUp: (_) => const SignUpScreen(),
    forgotPassword: (_) => const ForgotPasswordScreen(),

    main: (_) => const MainBottomNavScreen(),

    cart: (_) => const CartScreen(),
    wishlist: (_) => const WishlistScreen(),
    account: (_) => const AccountScreen(),

    settings: (_) => const SettingsScreen(),
    notifications: (_) => const NotificationsScreen(),
    myOrders: (_) => const MyOrdersScreen(),
    shippingAddress: (_) => const ShippingAddressScreen(),
    editProfile: (_) => const EditProfileScreen(),

    helpCenter: (_) => const HelpCenterScreen(),
    privacyPolicy: (_) => const PrivacyPolicyScreen(),
    contactSupport: (_) => const ContactSupportScreen(),
    liveChat: (_) => const LiveChatScreen(),
    faq: (_) => const FaqScreen(),
    terms: (_) => const TermsScreen(),

    checkout: (_) => const CheckoutScreen(),
    orderConfirmation: (_) => const OrderConfirmationScreen(),

    allProducts: (_) => const AllProductsScreen(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == productDetails) {
      final product = settings.arguments as Product;
      return MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(product: product),
      );
    }
    return null;
  }
}
