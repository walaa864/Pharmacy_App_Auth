class ProductDetailsResponse {
  final int status;
  final ProductDetails data;

  ProductDetailsResponse({required this.status, required this.data});

  factory ProductDetailsResponse.fromJson(Map<String, dynamic> json) {
    return ProductDetailsResponse(
      status: json['status'],
      data: ProductDetails.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'status': status, 'data': data.toJson()};
  }
}

class ProductDetails {
  final int id;
  final String name;
  final String image;
  final String price;
  final String? offerPrice;
  final String description;
  final Category category;
  final List<SimilarProduct> similar;

  ProductDetails({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.offerPrice,
    required this.description,
    required this.category,
    required this.similar,
  });

  factory ProductDetails.fromJson(Map<String, dynamic> json) {
    return ProductDetails(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: json['price'],
      offerPrice: json['offer_price'],
      description: json['description'],
      category: Category.fromJson(json['category']),
      similar: (json['similar'] as List)
          .map((e) => SimilarProduct.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
      'offer_price': offerPrice,
      'description': description,
      'category': category.toJson(),
      'similar': similar.map((e) => e.toJson()).toList(),
    };
  }
}

class SimilarProduct {
  final int id;
  final String name;
  final String image;
  final String price;
  final String? offerPrice;
  final String description;
  final Category category;

  SimilarProduct({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.offerPrice,
    required this.description,
    required this.category,
  });

  factory SimilarProduct.fromJson(Map<String, dynamic> json) {
    return SimilarProduct(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      price: json['price'],
      offerPrice: json['offer_price'],
      description: json['description'],
      category: Category.fromJson(json['category']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'price': price,
      'offer_price': offerPrice,
      'description': description,
      'category': category.toJson(),
    };
  }
}

class Category {
  final int id;
  final String name;

  Category({required this.id, required this.name});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
