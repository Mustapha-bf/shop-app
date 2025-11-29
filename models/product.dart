class Product {
  final String name;
  final String price;
  final String description;
  final String path;
  bool fav;
  Product({
    required this.name,
    required this.price,
    required this.path,
    required this.description,
    this.fav = false,
  });
}