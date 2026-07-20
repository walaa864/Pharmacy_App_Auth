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

class CartItem {
  final int productId;
  final String name;
  final String image;
  final String unitType;
  final String unitLabel;
  final int stripsPerBox;
  final int quantity;
  final int unitPrice;
  final int lineTotal;

  CartItem({
    required this.productId,
    required this.name,
    required this.image,
    required this.unitType,
    required this.unitLabel,
    required this.stripsPerBox,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['product_id'],
      name: json['name'],
      image: json['image'],
      unitType: json['unit_type'],
      unitLabel: json['unit_label'],
      stripsPerBox: json['strips_per_box'],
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
      'unit_type': unitType,
      'unit_label': unitLabel,
      'strips_per_box': stripsPerBox,
      'quantity': quantity,
      'unit_price': unitPrice,
      'line_total': lineTotal,
    };
  }
}

class Summary {
  final int subtotal;
  final int delivery;
  final int pointsDiscount;
  final int totalBeforePoints;
  final int total;

  Summary({
    required this.subtotal,
    required this.delivery,
    required this.pointsDiscount,
    required this.totalBeforePoints,
    required this.total,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      subtotal: json['subtotal'],
      delivery: json['delivery'],
      pointsDiscount: json['points_discount'],
      totalBeforePoints: json['total_before_points'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subtotal': subtotal,
      'delivery': delivery,
      'points_discount': pointsDiscount,
      'total_before_points': totalBeforePoints,
      'total': total,
    };
  }
}

class Points {
  final int total;
  final double price;
  final int systemPoint;
  final int pointPrice;
  final int validDays;
  final int redeemedPoints;
  final int redeemedCashValue;
  final bool autoApplyPoints;

  Points({
    required this.total,
    required this.price,
    required this.systemPoint,
    required this.pointPrice,
    required this.validDays,
    required this.redeemedPoints,
    required this.redeemedCashValue,
    required this.autoApplyPoints,
  });

  factory Points.fromJson(Map<String, dynamic> json) {
    return Points(
      total: json['total'],
      price: (json['price'] as num).toDouble(),
      systemPoint: json['system_point'],
      pointPrice: json['point_price'],
      validDays: json['valid_days'],
      redeemedPoints: json['redeemed_points'],
      redeemedCashValue: json['redeemed_cash_value'],
      autoApplyPoints: json['auto_apply_points'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'price': price,
      'system_point': systemPoint,
      'point_price': pointPrice,
      'valid_days': validDays,
      'redeemed_points': redeemedPoints,
      'redeemed_cash_value': redeemedCashValue,
      'auto_apply_points': autoApplyPoints,
    };
  }
}
