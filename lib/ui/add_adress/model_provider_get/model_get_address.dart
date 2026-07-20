class GetAddressResponse {
  final int status;
  final List<AddressData> data;

  GetAddressResponse({required this.status, required this.data});

  factory GetAddressResponse.fromJson(Map<String, dynamic> json) {
    return GetAddressResponse(
      status: json['status'],
      data: (json['data'] as List).map((e) => AddressData.fromJson(e)).toList(),
    );
  }
}

class AddressData {
  final int id;
  final String type;
  final String name;
  final String area;
  final String streetName;
  final String buildingNo;
  final String apartmentNo;
  final String phone;
  final bool isDefault;

  AddressData({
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

  factory AddressData.fromJson(Map<String, dynamic> json) {
    return AddressData(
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
}
