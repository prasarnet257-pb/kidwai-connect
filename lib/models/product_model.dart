class ProductModel {
  final String id;
  final String shopId;
  final String name;
  final String category; // Fruit, Vegetable, Grocery, Medicine, etc.
  final double price;
  final String unit; // per kg, per packet, per piece, etc.
  final String imageUrl;
  final bool isAvailable;
  final String lastUpdated;

  ProductModel({
    required this.id,
    required this.shopId,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    this.imageUrl = '',
    this.isAvailable = true,
    required this.lastUpdated,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map, String id) {
    return ProductModel(
      id: id,
      shopId: map['shopId'] ?? '',
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      unit: map['unit'] ?? 'unit',
      imageUrl: map['imageUrl'] ?? '',
      isAvailable: map['isAvailable'] ?? true,
      lastUpdated: map['lastUpdated'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'shopId': shopId,
      'name': name,
      'category': category,
      'price': price,
      'unit': unit,
      'imageUrl': imageUrl,
      'isAvailable': isAvailable,
      'lastUpdated': lastUpdated,
    };
  }
}
