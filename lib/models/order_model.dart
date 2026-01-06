class OrderModel {
  final String id;
  final String userId;
  final double totalPrice;
  final List items;
  final String status;
  final DateTime? createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.totalPrice,
    required this.items,
    required this.status,
    this.createdAt,
  });

  factory OrderModel.fromMap(String id, Map<String, dynamic> map) {
    return OrderModel(
      id: id,
      userId: map['userId'],
      totalPrice: map['totalPrice'].toDouble(),
      items: map['items'],
      status: map['status'],
      createdAt: map['createdAt']?.toDate(),
    );
  }
}
