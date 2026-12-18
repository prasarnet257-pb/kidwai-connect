class ShopModel {
  final String id;
  final String name;
  final String category; // Grocery, Fruits, Vegetables, Dairy, Medical, etc.
  final String shopkeeperName;
  final String locationOrTower;
  final String phoneNumber;
  final String whatsAppNumber;
  final String photoUrl;
  final String openingHours;
  final bool isDeliveryAvailable;
  final String description;
  final String ownerUid; // For shopkeeper login access

  ShopModel({
    required this.id,
    required this.name,
    required this.category,
    required this.shopkeeperName,
    required this.locationOrTower,
    required this.phoneNumber,
    required this.whatsAppNumber,
    this.photoUrl = '',
    this.openingHours = '09:00 AM - 09:00 PM',
    this.isDeliveryAvailable = true,
    this.description = '',
    this.ownerUid = '',
  });

  factory ShopModel.fromMap(Map<String, dynamic> map, String id) {
    return ShopModel(
      id: id,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      shopkeeperName: map['shopkeeperName'] ?? '',
      locationOrTower: map['locationOrTower'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      whatsAppNumber: map['whatsAppNumber'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      openingHours: map['openingHours'] ?? '09:00 AM - 09:00 PM',
      isDeliveryAvailable: map['isDeliveryAvailable'] ?? true,
      description: map['description'] ?? '',
      ownerUid: map['ownerUid'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'shopkeeperName': shopkeeperName,
      'locationOrTower': locationOrTower,
      'phoneNumber': phoneNumber,
      'whatsAppNumber': whatsAppNumber,
      'photoUrl': photoUrl,
      'openingHours': openingHours,
      'isDeliveryAvailable': isDeliveryAvailable,
      'description': description,
      'ownerUid': ownerUid,
    };
  }
}
