class Product {
  final String id;
  final String name;
  final double price;
  final int moq;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.moq,
  });

  factory Product.fromMap(String id, Map<String, dynamic> data) {
    return Product(
      id: id,
      name: data['name'],
      price: data['price'].toDouble(),
      moq: data['moq'],
    );
  }
}