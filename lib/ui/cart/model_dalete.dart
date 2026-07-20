class DeleteCartResponse {
  final int status;
  final DeleteCartData data;

  DeleteCartResponse({required this.status, required this.data});

  factory DeleteCartResponse.fromJson(Map<String, dynamic> json) {
    return DeleteCartResponse(
      status: json['status'],
      data: DeleteCartData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class DeleteCartData {
  final List<dynamic> items;
  final Summary summary;
  final Points points;

  DeleteCartData({
    required this.items,
    required this.summary,
    required this.points,
  });

  factory DeleteCartData.fromJson(Map<String, dynamic> json) {
    return DeleteCartData(
      items: List<dynamic>.from(json['items']),
      summary: Summary.fromJson(json['summary']),
      points: Points.fromJson(json['points']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items,
      'summary': summary.toJson(),
      'points': points.toJson(),
    };
  }
}

class Summary {
  final int subtotal;
  final int delivery;
  final int total;

  Summary({
    required this.subtotal,
    required this.delivery,
    required this.total,
  });

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      subtotal: json['subtotal'],
      delivery: json['delivery'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'subtotal': subtotal, 'delivery': delivery, 'total': total};
  }
}

class Points {
  final int total;
  final int price;
  final String expire;

  Points({required this.total, required this.price, required this.expire});

  factory Points.fromJson(Map<String, dynamic> json) {
    return Points(
      total: json['total'],
      price: json['price'],
      expire: json['expire'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'total': total, 'price': price, 'expire': expire};
  }
}
