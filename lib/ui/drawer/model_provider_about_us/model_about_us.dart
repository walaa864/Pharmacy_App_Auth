class AboutUsResponse {
  final int status;
  final String data;

  AboutUsResponse({required this.status, required this.data});

  factory AboutUsResponse.fromJson(Map<String, dynamic> json) {
    return AboutUsResponse(status: json['status'], data: json['data']);
  }
}
