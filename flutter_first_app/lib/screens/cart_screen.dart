import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final items = cart.items;

    return Scaffold(
      appBar: AppBar(title: const Text('Ваш заказ')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Список напитков
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Text('Ваша корзина пуста'),
                    )
                  : ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        final itemTotal = item.price * item.quantity;

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                // Иконка кофе
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF8D6E63),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.coffee, color: Colors.white, size: 20),
                                ),
                                const SizedBox(width: 12),

                                // Название и размер
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                      Text('${item.size} • ${item.price} ₽ × ${item.quantity}'),
                                    ],
                                  ),
                                ),

                                // Общая цена за позицию
                                Text(
                                  '$itemTotal ₽',
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),

                                const SizedBox(width: 8),

                                // Кнопка уменьшения
                                IconButton(
                                  icon: const Icon(Icons.remove, size: 18),
                                  onPressed: () {
                                    cart.removeItem(item.name, item.size);
                                  },
                                ),

                                // Кнопка увеличения
                                IconButton(
                                  icon: const Icon(Icons.add, size: 18),
                                  onPressed: () {
                                    cart.addItem(item.name, item.price, item.size);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Разделитель
            if (items.isNotEmpty) const Divider(),

            // Итого
            if (items.isNotEmpty)
              Text(
                'Итого: ${cart.totalAmount} ₽',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4037),
                ),
              ),

            const SizedBox(height: 20),

            // Кнопка "Оформить заказ"
            if (items.isNotEmpty)
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Заказ оформлен!'),
                      content: const Text('Спасибо! Ваш заказ скоро будет готов.'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(ctx); // закрыть диалог
                            Navigator.pop(context); // вернуться назад
                            cart.clear(); // очистить корзину
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5D4037),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: const Text('Оформить заказ', style: TextStyle(color: Colors.white)),
              ),
          ],
        ),
      ),
    );
  }
}