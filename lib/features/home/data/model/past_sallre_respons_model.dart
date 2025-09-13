class BestSellerResponseModel {
  final List<BestSellerProduct>? bestSellerProducts;
  final bool? status;

  BestSellerResponseModel({this.bestSellerProducts, this.status});

  factory BestSellerResponseModel.fromJson(Map<String, dynamic> json) {
    return BestSellerResponseModel(
      bestSellerProducts: json['best_seller_products'] != null
          ? (json['best_seller_products'] as List)
          .map((v) => BestSellerProduct.fromJson(v))
          .toList()
          : null,
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'best_seller_products':
      bestSellerProducts?.map((v) => v.toJson()).toList(),
      'status': status,
    };
  }
}

class BestSellerProduct {
  final int? bestSeller;
  final Category? category;
  final String? description;
  final int? id;
  final String? imagePath;
  final bool? isFavorite;
  final String? name;
  final double? price;
  final double? rating;

  BestSellerProduct({
    this.bestSeller,
    this.category,
    this.description,
    this.id,
    this.imagePath,
    this.isFavorite,
    this.name,
    this.price,
    this.rating,
  });

  factory BestSellerProduct.fromJson(Map<String, dynamic> json) {
    return BestSellerProduct(
      bestSeller: json['best_seller'],
      category: json['category'] != null
          ? Category.fromJson(json['category'])
          : null,
      description: json['description'],
      id: json['id'],
      imagePath: json['image_path'],
      isFavorite: json['is_favorite'],
      name: json['name'],
      price: (json['price'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'best_seller': bestSeller,
      'category': category?.toJson(),
      'description': description,
      'id': id,
      'image_path': imagePath,
      'is_favorite': isFavorite,
      'name': name,
      'price': price,
      'rating': rating,
    };
  }
}

class Category {
  final String? description;
  final int? id;
  final String? imagePath;
  final String? title;

  Category({this.description, this.id, this.imagePath, this.title});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      description: json['description'],
      id: json['id'],
      imagePath: json['image_path'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'description': description,
      'id': id,
      'image_path': imagePath,
      'title': title,
    };
  }
}
