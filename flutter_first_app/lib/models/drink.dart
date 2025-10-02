class Drink {
  final String name;
  final int price;
  final String description;
  final String size;

  Drink({
    required this.name,
    required this.price,
    required this.description,
    this.size = 'M',
  });
}