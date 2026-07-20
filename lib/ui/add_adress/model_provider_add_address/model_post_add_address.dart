class AddressResponse {
  final int status;
  final Address data;

  AddressResponse({required this.status, required this.data});

  factory AddressResponse.fromJson(Map<String, dynamic> json) {
    return AddressResponse(
      status: json['status'],
      data: Address.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class Address {
  final int id;
  final String type;
  final String name;
  final String area;
  final String streetName;
  final String buildingNo;
  final String apartmentNo;
  final String phone;
  final bool isDefault;

  Address({
    required this.id,
    required this.type,
    required this.name,
    required this.area,
    required this.streetName,
    required this.buildingNo,
    required this.apartmentNo,
    required this.phone,
    required this.isDefault,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      type: json['type'],
      name: json['name'],
      area: json['area'],
      streetName: json['street_name'],
      buildingNo: json['building_no'],
      apartmentNo: json['apartment_no'],
      phone: json['phone'],
      isDefault: json['is_default'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'area': area,
      'street_name': streetName,
      'building_no': buildingNo,
      'apartment_no': apartmentNo,
      'phone': phone,
      'is_default': isDefault,
    };
  }
}
