import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.coffee, size: 60, color: Color(0xFF5D4037)),
            const SizedBox(height: 10),
            const Text(
              'Brew & Co',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Свежий кофе с любовью',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/menu');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5D4037),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text('Наше меню', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 10),
           Consumer<CartProvider>(
  builder: (context, cart, child) {
    return TextButton(
      onPressed: cart.itemCount > 0
          ? () {
              Navigator.pushNamed(context, '/cart');
            }
          : null,
      child: Text(
        'Корзина: ${cart.itemCount} шт. | ${cart.totalAmount} ₽',
        style: const TextStyle(fontSize: 16),
      ),
    );
  },
),
          ],
        ),
      ),
    );
  }
}