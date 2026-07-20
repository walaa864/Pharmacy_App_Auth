// class GetCartResponse {
//   final int status;
//   final GetCartData data;

//   GetCartResponse({required this.status, required this.data});

//   factory GetCartResponse.fromJson(Map<String, dynamic> json) {
//     return GetCartResponse(
//       status: json['status'],
//       data: GetCartData.fromJson(json['data']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {'status': status, 'data': data.toJson()};
//   }
// }

// class GetCartData {
//   final List<GetCartItem> items;
//   final GetCartSummary summary;
//   final GetCartPoints points;

//   GetCartData({
//     required this.items,
//     required this.summary,
//     required this.points,
//   });

//   factory GetCartData.fromJson(Map<String, dynamic> json) {
//     return GetCartData(
//       items: (json['items'] as List)
//           .map((e) => GetCartItem.fromJson(e))
//           .toList(),
//       summary: GetCartSummary.fromJson(json['summary']),
//       points: GetCartPoints.fromJson(json['points']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'items': items.map((e) => e.toJson()).toList(),
//       'summary': summary.toJson(),
//       'points': points.toJson(),
//     };
//   }
// }

// class GetCartItem {
//   final int productId;
//   final String name;
//   final String image;
//   final int quantity;
//   final double unitPrice;
//   final double lineTotal;

//   GetCartItem({
//     required this.productId,
//     required this.name,
//     required this.image,
//     required this.quantity,
//     required this.unitPrice,
//     required this.lineTotal,
//   });

//   factory GetCartItem.fromJson(Map<String, dynamic> json) {
//     return GetCartItem(
//       productId: json['product_id'],
//       name: json['name'],
//       image: json['image'],
//       quantity: json['quantity'],
//       unitPrice: (json['unit_price'] as num).toDouble(),
//       lineTotal: (json['line_total'] as num).toDouble(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'product_id': productId,
//       'name': name,
//       'image': image,
//       'quantity': quantity,
//       'unit_price': unitPrice,
//       'line_total': lineTotal,
//     };
//   }
// }

// class GetCartSummary {
//   final double subtotal;
//   final double delivery;
//   final double total;

//   GetCartSummary({
//     required this.subtotal,
//     required this.delivery,
//     required this.total,
//   });

//   factory GetCartSummary.fromJson(Map<String, dynamic> json) {
//     return GetCartSummary(
//       subtotal: (json['subtotal'] as num).toDouble(),
//       delivery: (json['delivery'] as num).toDouble(),
//       total: (json['total'] as num).toDouble(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {'subtotal': subtotal, 'delivery': delivery, 'total': total};
//   }
// }

// class GetCartPoints {
//   final int total;
//   final double price;
//   final String expire;

//   GetCartPoints({
//     required this.total,
//     required this.price,
//     required this.expire,
//   });

//   factory GetCartPoints.fromJson(Map<String, dynamic> json) {
//     return GetCartPoints(
//       total: json['total'],
//       price: (json['price'] as num).toDouble(),
//       expire: json['expire'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {'total': total, 'price': price, 'expire': expire};
//   }
// }
class GetCartResponse {
  final int status;
  final GetCartData data;

  GetCartResponse({required this.status, required this.data});

  factory GetCartResponse.fromJson(Map<String, dynamic> json) {
    return GetCartResponse(
      status: json['status'] ?? 0,
      data: GetCartData.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class GetCartData {
  final List<GetCartItem> items;
  final GetCartSummary summary;
  final GetCartPoints points;

  GetCartData({
    required this.items,
    required this.summary,
    required this.points,
  });

  factory GetCartData.fromJson(Map<String, dynamic> json) {
    return GetCartData(
      items: (json['items'] ?? [])
          .map<GetCartItem>((e) => GetCartItem.fromJson(e))
          .toList(),

      summary: GetCartSummary.fromJson(json['summary'] ?? {}),

      points: GetCartPoints.fromJson(json['points'] ?? {}),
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

class GetCartItem {
  final int productId;
  final String name;
  final String image;
  int quantity;
  final double unitPrice;
  final double lineTotal;

  GetCartItem({
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.unitPrice,
    required this.lineTotal,
  });

  factory GetCartItem.fromJson(Map<String, dynamic> json) {
    return GetCartItem(
      productId: json['product_id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      quantity: json['quantity'] ?? 0,
      unitPrice: (json['unit_price'] ?? 0).toDouble(),
      lineTotal: (json['line_total'] ?? 0).toDouble(),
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

class GetCartSummary {
  final double subtotal;
  final double delivery;
  final double total;

  GetCartSummary({
    required this.subtotal,
    required this.delivery,
    required this.total,
  });

  factory GetCartSummary.fromJson(Map<String, dynamic> json) {
    return GetCartSummary(
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      delivery: (json['delivery'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'subtotal': subtotal, 'delivery': delivery, 'total': total};
  }
}

class GetCartPoints {
  final int total;
  final double price;

  // موجود في الـ response القديم
  final String? expire;

  // موجود في الـ response الجديد
  final int? systemPoint;
  final double? pointPrice;
  final int? validDays;
  final int? redeemedPoints;
  final double? redeemedCashValue;
  final bool? autoApplyPoints;

  GetCartPoints({
    required this.total,
    required this.price,
    this.expire,
    this.systemPoint,
    this.pointPrice,
    this.validDays,
    this.redeemedPoints,
    this.redeemedCashValue,
    this.autoApplyPoints,
  });

  factory GetCartPoints.fromJson(Map<String, dynamic> json) {
    return GetCartPoints(
      total: json['total'] ?? 0,

      price: (json['price'] ?? 0).toDouble(),

      expire: json['expire'],

      systemPoint: json['system_point'],

      pointPrice: json['point_price'] != null
          ? (json['point_price']).toDouble()
          : null,

      validDays: json['valid_days'],

      redeemedPoints: json['redeemed_points'],

      redeemedCashValue: json['redeemed_cash_value'] != null
          ? (json['redeemed_cash_value']).toDouble()
          : null,

      autoApplyPoints: json['auto_apply_points'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'price': price,
      'expire': expire,
      'system_point': systemPoint,
      'point_price': pointPrice,
      'valid_days': validDays,
      'redeemed_points': redeemedPoints,
      'redeemed_cash_value': redeemedCashValue,
      'auto_apply_points': autoApplyPoints,
    };
  }
}
