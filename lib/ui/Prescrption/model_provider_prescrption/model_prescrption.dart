class UploadResponse {
  final int status;
  final String message;

  UploadResponse({required this.status, required this.message});

  factory UploadResponse.fromJson(Map<String, dynamic> json) {
    return UploadResponse(status: json['status'], message: json['message']);
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'message': message};
  }
}
