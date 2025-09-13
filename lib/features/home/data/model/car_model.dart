class CartItem {
  final int productId;
  final String name;
  final double price;
  final String image;
  int quantity;
  final String? address;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    this.quantity = 1,
    this.address,
  });

  // تحويل من JSON
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['productId'] ?? 0,
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      quantity: json['quantity'] ?? 1,
      address: json['address'],
    );
  }

  // تحويل إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'price': price,
      'image': image,
      'quantity': quantity,
      'address': address,
    };
  }

  // copyWith لتعديل أي حقل بسهولة
  CartItem copyWith({
    int? productId,
    String? name,
    double? price,
    String? image,
    int? quantity,
    String? address,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      address: address ?? this.address,
    );
  }
}
