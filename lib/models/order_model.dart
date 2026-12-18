class OrderItemModel {
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final String unit;

  OrderItemModel({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.unit,
  });

  factory OrderItemModel.fromMap(Map<String, dynamic> map) {
    return OrderItemModel(
      productId: map['productId'] ?? '',
      productName: map['productName'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      quantity: map['quantity'] ?? 1,
      unit: map['unit'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'unit': unit,
    };
  }

  double get totalPrice => price * quantity;
}

class OrderModel {
  final String id;
  final String residentUid;
  final String residentName;
  final String residentPhone;
  final String towerNumber;
  final String flatNumber;
  final String shopId;
  final String shopName;
  final List<OrderItemModel> items;
  final double totalAmount;
  final String deliveryInstructions;
  final String orderStatus; // New Order, Accepted, Preparing, Out for Delivery, Delivered, Cancelled
  final String orderDate;

  OrderModel({
    required this.id,
    required this.residentUid,
    required this.residentName,
    required this.residentPhone,
    required this.towerNumber,
    required this.flatNumber,
    required this.shopId,
    required this.shopName,
    required this.items,
    required this.totalAmount,
    this.deliveryInstructions = '',
    required this.orderStatus,
    required this.orderDate,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map, String id) {
    var rawItems = map['items'] as List<dynamic>? ?? [];
    List<OrderItemModel> parsedItems =
        rawItems.map((item) => OrderItemModel.fromMap(item)).toList();

    return OrderModel(
      id: id,
      residentUid: map['residentUid'] ?? '',
      residentName: map['residentName'] ?? '',
      residentPhone: map['residentPhone'] ?? '',
      towerNumber: map['towerNumber'] ?? '',
      flatNumber: map['flatNumber'] ?? '',
      shopId: map['shopId'] ?? '',
      shopName: map['shopName'] ?? '',
      items: parsedItems,
      totalAmount: (map['totalAmount'] ?? 0.0).toDouble(),
      deliveryInstructions: map['deliveryInstructions'] ?? '',
      orderStatus: map['orderStatus'] ?? 'New Order',
      orderDate: map['orderDate'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'residentUid': residentUid,
      'residentName': residentName,
      'residentPhone': residentPhone,
      'towerNumber': towerNumber,
      'flatNumber': flatNumber,
      'shopId': shopId,
      'shopName': shopName,
      'items': items.map((e) => e.toMap()).toList(),
      'totalAmount': totalAmount,
      'deliveryInstructions': deliveryInstructions,
      'orderStatus': orderStatus,
      'orderDate': orderDate,
    };
  }
}
