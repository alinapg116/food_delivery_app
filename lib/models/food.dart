class Food {
  final String name;
  final String description;
  final String imagePath;
  final int price;
  final FoodCategory category;
  final List<Addon> availableAddons;

  Food({
    required this.name, 
    required this.description, 
    required this.imagePath, 
    required this.price, 
    required this.category,
    required this.availableAddons});
}

enum FoodCategory { burgers, salads, sides, desserts, drinks }

class Addon {
  final String name;
  final int price;

  Addon({required this.name, required this.price});
}
