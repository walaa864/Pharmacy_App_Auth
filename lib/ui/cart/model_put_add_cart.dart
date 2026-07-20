class ShoppingCartResponse {
  final int status;
  final ShoppingCartData data;

  ShoppingCartResponse({required this.status, required this.data});

  factory ShoppingCartResponse.fromJson(Map<String, dynamic> json) {
    return ShoppingCartResponse(
      status: json['status'],
      data: ShoppingCartData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class ShoppingCartData {
  final List<ShoppingCartItem> items;
  final CartSummary summary;
  final CartPoints points;

  ShoppingCartData({
    required this.items,
    required this.summary,
    required this.points,
  });

  factory ShoppingCartData.fromJson(Map<String, dynamic> json) {
    return ShoppingCartData(
      items: (json['items'] as List)
          .map((e) => ShoppingCartItem.fromJson(e))
          .toList(),
      summary: CartSummary.fromJson(json['summary']),
      points: CartPoints.fromJson(json['points']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((e) => e.toJson()).toList(),
      'summary': summary.toJson(),
      'points': points.toJson(),
    };
  }
}

class ShoppingCartItem {
  final int productId;
  final String name;
  final String image;
  int quantity;
  final int unitPrice;
  final int lineTotal;

  ShoppingCartItem({
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  factory ShoppingCartItem.fromJson(Map<String, dynamic> json) {
    return ShoppingCartItem(
      productId: json['product_id'],
      name: json['name'],
      image: json['image'],
      quantity: json['quantity'],
      unitPrice: json['unit_price'],
      lineTotal: json['line_total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'name': name,
      'image': image,
      'quantity': quantity,
      'unit_price': unitPrice,
      'line_total': lineTotal,
    };
  }
}

class CartSummary {
  final int subtotal;
  final int delivery;
  final int total;

  CartSummary({
    required this.subtotal,
    required this.delivery,
    required this.total,
  });

  factory CartSummary.fromJson(Map<String, dynamic> json) {
    return CartSummary(
      subtotal: json['subtotal'],
      delivery: json['delivery'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'subtotal': subtotal, 'delivery': delivery, 'total': total};
  }
}

class CartPoints {
  final int total;
  final int price;
  final String expire;

  CartPoints({required this.total, required this.price, required this.expire});

  factory CartPoints.fromJson(Map<String, dynamic> json) {
    return CartPoints(
      total: json['total'],
      price: json['price'],
      expire: json['expire'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'total': total, 'price': price, 'expire': expire};
  }
}
