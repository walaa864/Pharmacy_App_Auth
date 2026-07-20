class ModelGetOrdrs {
  final int status;
  final OrderData data;

  ModelGetOrdrs({required this.status, required this.data});

  factory ModelGetOrdrs.fromJson(Map<String, dynamic> json) {
    return ModelGetOrdrs(
      status: json['status'],
      data: OrderData.fromJson(json['data']),
    );
  }
}

class OrderData {
  final int id;
  final String status;
  final int subtotal;
  final int deliveryFee;
  final int total;
  final List<OrderItem> items;

  OrderData({
    required this.id,
    required this.status,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.items,
  });

  factory OrderData.fromJson(Map<String, dynamic> json) {
    return OrderData(
      id: json['id'],
      status: json['status'],
      subtotal: json['subtotal'],
      deliveryFee: json['delivery_fee'],
      total: json['total'],
      items: (json['items'] as List).map((e) => OrderItem.fromJson(e)).toList(),
    );
  }
}

class OrderItem {
  final String productId;
  final String name;
  final String image;
  final int quantity;
  final int unitPrice;
  final int lineTotal;

  OrderItem({
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['product_id'],
      name: json['name'],
      image: json['image'],
      quantity: json['quantity'],
      unitPrice: json['unit_price'],
      lineTotal: json['line_total'],
    );
  }
}
