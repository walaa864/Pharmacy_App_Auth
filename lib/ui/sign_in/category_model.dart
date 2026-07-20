class CategoriesResponse {
  int? status;
  int? totalCount;
  List<CategoryModel>? data;

  CategoriesResponse({this.status, this.totalCount, this.data});

  CategoriesResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalCount = json['total_count'];
    data = json['data'] != null
        ? List<CategoryModel>.from(
            json['data'].map((x) => CategoryModel.fromJson(x)),
          )
        : [];
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'total_count': totalCount,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class CategoryModel {
  int? id;
  String? name;
  String? image;

  CategoryModel({this.id, this.name, this.image});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'image': image};
  }
}
