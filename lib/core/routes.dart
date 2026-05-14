import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/registration_screen.dart';
import '../screens/home_screen.dart';
import '../screens/product_listing_screen.dart';
import '../screens/product_details_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/orders_screen.dart';
import '../screens/wishlist_screen.dart';
import '../screens/addresses_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/settings_screen.dart';

import '../screens/add_address_screen.dart';
import '../screens/add_payment_screen.dart';
import '../models/address_model.dart';

import '../screens/checkout_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String registration = '/registration';
  static const String home = '/home';
  static const String productListing = '/products';
  static const String productDetails = '/product-details';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String profile = '/profile';
  static const String orders = '/orders';
  static const String wishlist = '/wishlist';
  static const String addresses = '/addresses';
  static const String payment = '/payment';
  static const String settings = '/settings';
  static const String addAddress = '/add-address';
  static const String addPayment = '/add-payment';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: routeSettings,
        );
      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: routeSettings,
        );
      case registration:
        return MaterialPageRoute(
          builder: (_) => const RegistrationScreen(),
          settings: routeSettings,
        );
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: routeSettings,
        );
      case productListing:
        return MaterialPageRoute(
          builder: (_) => const ProductListingScreen(),
          settings: routeSettings,
        );
      case productDetails:
        return MaterialPageRoute(
          builder: (_) => const ProductDetailsScreen(),
          settings: routeSettings,
        );
      case cart:
        return MaterialPageRoute(
          builder: (_) => const CartScreen(),
          settings: routeSettings,
        );
      case checkout:
        return MaterialPageRoute(
          builder: (_) => const CheckoutScreen(),
          settings: routeSettings,
        );
      case profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
          settings: routeSettings,
        );
      case orders:
        return MaterialPageRoute(
          builder: (_) => const OrdersScreen(),
          settings: routeSettings,
        );
      case wishlist:
        return MaterialPageRoute(
          builder: (_) => const WishlistScreen(),
          settings: routeSettings,
        );
      case addresses:
        return MaterialPageRoute(
          builder: (_) => const AddressesScreen(),
          settings: routeSettings,
        );
      case payment:
        return MaterialPageRoute(
          builder: (_) => const PaymentScreen(),
          settings: routeSettings,
        );
      case settings:
        return MaterialPageRoute(
          builder: (_) => const SettingsScreen(),
          settings: routeSettings,
        );
      case addAddress:
        final address = routeSettings.arguments as AddressModel?;
        return MaterialPageRoute(
          builder: (_) => AddAddressScreen(address: address),
          settings: routeSettings,
        );
      case addPayment:
        return MaterialPageRoute(
          builder: (_) => const AddPaymentScreen(),
          settings: routeSettings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${routeSettings.name}'),
            ),
          ),
        );
    }
  }
}
