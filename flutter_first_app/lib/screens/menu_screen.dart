import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final List<String> names = ['Эспрессо', 'Латте', 'Капучино', 'Айс-Латте'];
  final List<int> prices = [120, 180, 160, 200];
  final List<String> descriptions = [
    'Крепкий и насыщенный',
    'Молоко и нежный кофе',
    'Пышная пенка и аромат',
    'Освежающий холодный напиток'
  ];
void _showSizeDialog(BuildContext context, String name, int basePrice) {
  String selectedSize = 'M';
  int price = basePrice;

  // Список доступных размеров и цен
  final Map<String, int> sizePrices = {
    'M': basePrice,
    'L': (basePrice * 1.2).round(), // L на 20% дороже
  };

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Выберите размер: $name'),
        content: StatefulBuilder(
          builder: (context, setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...sizePrices.entries.map((entry) {
                  final size = entry.key;
                  var price = entry.value;
                  return RadioListTile(
                    title: Text('$size — $price ₽'),
                    value: size,
                    groupValue: selectedSize,
                    onChanged: (value) {
                      setState(() {
                        selectedSize = value!;
                        price = sizePrices[value]!;
                      });
                    },
                  );
                }).toList(),
              ],
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              final cart = Provider.of<CartProvider>(context, listen: false);
              cart.addItem(name, price, selectedSize);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$name ($selectedSize) добавлен в корзину')),
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5D4037)),
            child: const Text('Добавить', style: TextStyle(color: Colors.white)),
          ),
        ],
      );
    },
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Наше меню')),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  color: Color(0xFF8D6E63),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.coffee, color: Colors.white),
              ),
              title: Text(names[index]),
              subtitle: Text('${descriptions[index]} • ${prices[index]} ₽'),
              trailing: ElevatedButton(
                onPressed: () {
  _showSizeDialog(context, names[index], prices[index]);
},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5D4037),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                ),
                child: const Text('В корзину', style: TextStyle(fontSize: 12)),
              ),
            ),
          );
        },
      ),
    );
  }
}