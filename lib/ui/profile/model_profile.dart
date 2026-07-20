class ProfileResponse {
  int? status;
  UserModel? data;

  ProfileResponse({this.status, this.data});

  ProfileResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? UserModel.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data?.toJson()};
  }
}

class UserModel {
  int? id;
  String? name;
  String? phone;
  String? email;
  String? apiToken;

  UserModel({this.id, this.name, this.phone, this.email, this.apiToken});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    apiToken = json['api_token'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'api_token': apiToken,
    };
  }
}
