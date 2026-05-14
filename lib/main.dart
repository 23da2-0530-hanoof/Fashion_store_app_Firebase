import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/theme.dart';
import 'core/routes.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'providers/user_provider.dart';
import 'providers/order_provider.dart';
import 'repositories/auth_repository.dart';
import 'repositories/product_repository.dart';
import 'repositories/user_repository.dart';
import 'repositories/order_repository.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => AuthRepository()),
        Provider(create: (_) => ProductRepository()),
        Provider(create: (_) => UserRepository()),
        Provider(create: (_) => OrderRepository()),

        ChangeNotifierProxyProvider2<
          AuthRepository,
          UserRepository,
          AuthProvider
        >(
          create: (context) => AuthProvider(
            context.read<AuthRepository>(),
            context.read<UserRepository>(),
          ),
          update: (context, authRepo, userRepo, previous) =>
              previous ?? AuthProvider(authRepo, userRepo),
        ),
        ChangeNotifierProxyProvider<ProductRepository, ProductProvider>(
          create: (context) =>
              ProductProvider(context.read<ProductRepository>()),
          update: (context, repo, previous) =>
              previous ?? ProductProvider(repo),
        ),
        ChangeNotifierProxyProvider<UserRepository, UserProvider>(
          create: (context) => UserProvider(context.read<UserRepository>()),
          update: (context, repo, previous) => previous ?? UserProvider(repo),
        ),
        ChangeNotifierProxyProvider<OrderRepository, OrderProvider>(
          create: (context) => OrderProvider(context.read<OrderRepository>()),
          update: (context, repo, previous) => previous ?? OrderProvider(repo),
        ),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const StudioBlackApp(),
    ),
  );
}

class StudioBlackApp extends StatelessWidget {
  const StudioBlackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Studio Black',
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
