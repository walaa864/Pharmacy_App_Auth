class ContactUsResponse {
  final int status;
  final String? message;
  final List<String>? errors;

  ContactUsResponse({required this.status, this.message, this.errors});

  factory ContactUsResponse.fromJson(Map<String, dynamic> json) {
    return ContactUsResponse(
      status: json["status"],
      message: json["message"],
      errors: json["errors"] == null ? null : List<String>.from(json["errors"]),
    );
  }
}
