class BannerResponse {
  int? status;
  List<BannerModel>? data;

  BannerResponse({this.status, this.data});

  BannerResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];

    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data!.add(BannerModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> dataMap = {};

    dataMap['status'] = status;

    if (data != null) {
      dataMap['data'] = data!.map((e) => e.toJson()).toList();
    }

    return dataMap;
  }
}

class BannerModel {
  int? id;
  String? image;
  String? link;

  BannerModel({this.id, this.image, this.link});

  BannerModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    link = json['link'];
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'image': image, 'link': link};
  }
}
