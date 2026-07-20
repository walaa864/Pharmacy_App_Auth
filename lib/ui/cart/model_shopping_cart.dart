class CartResponse {
  final int status;
  final CartData data;

  CartResponse({required this.status, required this.data});

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    return CartResponse(
      status: json['status'],
      data: CartData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class CartData {
  final List<CartItem> items;
  final Summary summary;
  final Points points;

  CartData({required this.items, required this.summary, required this.points});

  factory CartData.fromJson(Map<String, dynamic> json) {
    return CartData(
      items: (json['items'] as List).map((e) => CartItem.fromJson(e)).toList(),
      summary: Summary.fromJson(json['summary']),
      points: Points.fromJson(json['points']),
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

/// Update this model according to your API when items are available.
class CartItem {
  CartItem();

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem();
  }

  Map<String, dynamic> toJson() => {};
}

class Summary {
  final double subtotal;
  final double delivery;
  final double total;

  Summary({
    required this.subtotal,
    required this.delivery,
    required this.total,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      subtotal: (json['subtotal'] as num).toDouble(),
      delivery: (json['delivery'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'subtotal': subtotal, 'delivery': delivery, 'total': total};
  }
}

class Points {
  final int total;
  final double price;
  final String? expire;

  Points({required this.total, required this.price, this.expire});

  factory Points.fromJson(Map<String, dynamic> json) {
    return Points(
      total: json['total'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
      expire: json['expire'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'total': total, 'price': price, 'expire': expire};
  }
}
