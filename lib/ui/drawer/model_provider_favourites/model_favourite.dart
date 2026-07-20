class FavouriteResponse {
  final int status;
  final FavouriteData data;

  FavouriteResponse({required this.status, required this.data});

  factory FavouriteResponse.fromJson(Map<String, dynamic> json) {
    return FavouriteResponse(
      status: json['status'],
      data: FavouriteData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class FavouriteData {
  final bool isFavourite;

  FavouriteData({required this.isFavourite});

  factory FavouriteData.fromJson(Map<String, dynamic> json) {
    return FavouriteData(isFavourite: json['is_favourite']);
  }

  Map<String, dynamic> toJson() {
    return {'is_favourite': isFavourite};
  }
}
