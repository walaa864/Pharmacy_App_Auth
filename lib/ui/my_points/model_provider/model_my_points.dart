class ApiResponse {
  final int status;
  final Data data;

  ApiResponse({required this.status, required this.data});

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      status: json['status'] ?? 0,
      data: Data.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class Data {
  final int total;
  final int price;
  final DateTime? expire;

  Data({required this.total, required this.price, this.expire});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      total: json['total'] ?? 0,
      price: json['price'] ?? 0,
      expire: json['expire'] != null ? DateTime.parse(json['expire']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'price': price,
      'expire': expire?.toIso8601String().split('T').first,
    };
  }
}
