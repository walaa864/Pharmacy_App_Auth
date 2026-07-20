class OrderResponse {
  final int status;
  final String message;

  OrderResponse({required this.status, required this.message});

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(status: json['status'], message: json['message']);
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'message': message};
  }
}
