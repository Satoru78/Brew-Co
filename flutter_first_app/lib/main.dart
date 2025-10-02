import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/home_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/cart_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ← важно!
  final provider = CartProvider();
  await provider.loadCart(); // ← загружаем корзину

  runApp(
    ChangeNotifierProvider.value(
      value: provider,
      child: const CoffeeApp(),
    ),
  );
}


class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brew & Co',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE6B880),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5D4037)),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF5D4037),
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            color: Color(0xFF5D4037),
          ),
          bodyLarge: TextStyle(fontSize: 14, color: Color(0xFF5D4037)),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF5D4037),
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    routes: {
  '/menu': (context) => const MenuScreen(),
  '/cart': (context) => const CartScreen(),
},
    );
  }
}